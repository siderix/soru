// SPDX-License-Identifier: GPL-2.0-only
// Copyright (c) 2026 SORU Contributors @ UCSD
// One optical packet owner; Xilinx DMAengine owns AXI DMA registers and BDs.
#include <linux/dmaengine.h>
#include <linux/i2c.h>
#include <linux/delay.h>
#include <linux/etherdevice.h>
#include <linux/ethtool.h>
#include <linux/module.h>
#include <linux/io.h>
#include <linux/if_vlan.h>
#include <linux/interrupt.h>
#include <linux/net_tstamp.h>
#include <linux/ptp_classify.h>
#include <linux/ptp_clock_kernel.h>
#include <linux/workqueue.h>
#include <linux/of.h>
#include <linux/of_net.h>
#include <linux/platform_device.h>
#include <linux/version.h>
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 12, 0)
#include <linux/unaligned.h>
#else
#include <asm/unaligned.h>
#endif
#include <linux/uaccess.h>
#include <linux/sockios.h>
#include "oran_record.h"
#include "oru_dco.h"

// The board deployment supplies the frequency reference mode and actuator.
// Default "clockmatrix" requires the ZCU208 ClockMatrix I2C DCO.
// "gpsdo_gm" (RFSoC 4x2) runs with the radio clock hardware-locked to an
// external 10 MHz GPSDO on LMK CLKin0; adjfine is a safe 0-ppb no-op while
// settime64, adjtime, J7 1PPS EXTTS and RX/TX HW timestamps remain active.
static char *sync_mode = "clockmatrix";
static int clockmatrix_bus = -1, clockmatrix_address, clockmatrix_dpll = -1;
static unsigned int clockmatrix_max_adj;
static bool clockmatrix_allow_evk_fw;
static struct i2c_client *clockmatrix_client;
module_param(sync_mode, charp, 0444);
module_param(clockmatrix_bus, int, 0444);
module_param(clockmatrix_address, int, 0444);
module_param(clockmatrix_dpll, int, 0444);
module_param(clockmatrix_max_adj, uint, 0444);
module_param(clockmatrix_allow_evk_fw, bool, 0444);
MODULE_PARM_DESC(sync_mode, "Frequency reference mode: clockmatrix (default) or gpsdo_gm");
MODULE_PARM_DESC(clockmatrix_bus, "Board-profile ClockMatrix I2C bus (required in clockmatrix mode)");
MODULE_PARM_DESC(clockmatrix_address, "Board-profile ClockMatrix 7-bit address (required in clockmatrix mode)");
MODULE_PARM_DESC(clockmatrix_dpll, "Board-profile DCO channel 0..7 (required in clockmatrix mode)");
MODULE_PARM_DESC(clockmatrix_max_adj, "Board-profile VCXO-safe adjustment bound in ppb, <=50000");
MODULE_PARM_DESC(clockmatrix_allow_evk_fw, "Allow 8A34001-EVK FW 4.8.7/5.x and non-DT I2C adapter fallback");

static bool oru_gpsdo_gm(void)
{
	return sync_mode && !strcmp(sync_mode, "gpsdo_gm");
}

// Capacity bound for optional management/C-plane burst buffering. The PL
// refuses whole PS records under host pressure (ps_rx_drops); U-plane bypasses it.
#define ORU_RX_SLOTS 64
// !HEURISTIC!: 100 ms diagnoses a stuck completion, not a latency target.
// Sample every 10 ms (rounded to kernel ticks), without provider register reads.
#define ORU_RX_COMPLETION_TIMEOUT_MS 100
#define ORU_RX_PROGRESS_POLL_MS 10
// Keep one: Xilinx linux-xlnx xlnx_rebase_v5.15_LTS_2022.1,
// drivers/dma/xilinx/xilinx_dma.c:1413-1439 sets the completion threshold to
// desc_pendingcount; :1573-1591 completes the entire active batch. More slots
// can strand an isolated PTP/C-plane frame waiting for later traffic. Do not
// raise this default: the PL PS store buffers bursts; a prompt descriptor ring
// requires a separately reviewed DMA-provider ownership/completion change.
static unsigned int rx_slots = 1;
module_param(rx_slots, uint, 0444);
MODULE_PARM_DESC(rx_slots, "Posted RX descriptors, 1 for low-rate PTP (maximum 64)");
// Driver retention exceeds the configured 100 ms userspace wait.
// !HEURISTIC!: measured max delivery 3.02 ms over 13,999 timestamps, p11 run D 2026-11-08.
// Eight slots bound ownership; expiration still reports missing timestamps.
#define ORU_TX_TIMESTAMPS 8
#define ORU_TX_TIMEOUT_NS (200 * NSEC_PER_MSEC)
struct oru_net;
struct oru_rx {
	struct oru_net *owner;
	void *data;
	dma_addr_t dma;
	unsigned int bytes;
	bool done;
};
struct oru_tx {
	struct oru_net *owner;
	struct sk_buff *skb;
	dma_addr_t dma;
};
struct oru_timestamp {
	struct sk_buff *skb;
	u32 key;
	ktime_t started;
	ktime_t expires;
};
struct oru_net {
	struct net_device *netdev;
	struct dma_chan *rx, *tx;
	struct napi_struct napi;
	void __iomem *link;
	struct delayed_work link_work;
	struct oru_rx slots[ORU_RX_SLOTS];
	struct oru_tx packet;
	unsigned int cursor, record_bytes;
	atomic_t rx_completions;
	u32 rx_initial_frames, rx_observed_completions;
	unsigned long rx_pending_since;
	u64 rx_completion_stalls;
	bool rx_stalled, rx_waiting;
	bool running;
	spinlock_t state_lock;
	void __iomem *phc;
	struct ptp_clock *clock;
	struct ptp_clock_info clock_info;
	spinlock_t clock_lock;
	struct i2c_client *clockmatrix;
	bool clockmatrix_owned;
	struct mutex dco_lock;
	u16 dco_frequency;
	int phc_irq;
	bool extts_on;
	struct hwtstamp_config hwtstamp;
	struct delayed_work timestamp_work;
	struct oru_timestamp pending[ORU_TX_TIMESTAMPS];
	u64 tx_timestamp_timeouts, tx_timestamp_unavailable;
	u64 tx_timestamp_matched, tx_timestamp_max_latency_ns;
	u64 extts_overflows, txts_overflows;
};

static u64 oru_phc_words(u32 low, u32 high)
{
	return low | (u64)high << (sizeof(low) * BITS_PER_BYTE);
}

// Caller holds clock_lock; SEC_H is also the FIFO pop transaction.
static void oru_phc_read_time(struct oru_net *net, u32 ns, u32 low, u32 high,
			      struct timespec64 *ts)
{
	u32 seconds_low;

	ts->tv_nsec = readl(net->phc + ns);
	seconds_low = readl(net->phc + low);
	ts->tv_sec = oru_phc_words(seconds_low, readl(net->phc + high));
}

static void oru_phc_gettime(struct oru_net *net, struct timespec64 *ts,
			    struct ptp_system_timestamp *sts)
{
	ptp_read_system_prets(sts);
	readl(net->phc + ORAN_PHC_REG_TIME_FNS); // Snapshot the complete ToD.
	ptp_read_system_postts(sts);
	oru_phc_read_time(net, ORAN_PHC_REG_TIME_NS, ORAN_PHC_REG_TIME_SEC_L,
			  ORAN_PHC_REG_TIME_SEC_H, ts);
}

static int oru_phc_settime(struct oru_net *net, const struct timespec64 *ts)
{
	if (ts->tv_sec < 0 || upper_32_bits(ts->tv_sec) > U16_MAX ||
	    ts->tv_nsec < 0 || ts->tv_nsec >= NSEC_PER_SEC)
		return -ERANGE;
	writel(0, net->phc + ORAN_PHC_REG_SET_FNS);
	writel(ts->tv_nsec, net->phc + ORAN_PHC_REG_SET_NS);
	writel(lower_32_bits(ts->tv_sec), net->phc + ORAN_PHC_REG_SET_SEC_L);
	writel(upper_32_bits(ts->tv_sec), net->phc + ORAN_PHC_REG_SET_SEC_H); // Commit.
	return 0;
}

static int oru_gettimex64(struct ptp_clock_info *info, struct timespec64 *ts,
			 struct ptp_system_timestamp *sts)
{
	struct oru_net *net = container_of(info, struct oru_net, clock_info);
	unsigned long flags;

	spin_lock_irqsave(&net->clock_lock, flags);
	oru_phc_gettime(net, ts, sts);
	spin_unlock_irqrestore(&net->clock_lock, flags);
	return 0;
}

static int oru_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
{
	struct oru_net *net = container_of(info, struct oru_net, clock_info);
	unsigned long flags;
	int error;

	spin_lock_irqsave(&net->clock_lock, flags);
	error = oru_phc_settime(net, ts);
	spin_unlock_irqrestore(&net->clock_lock, flags);
	return error;
}

// Preserve one-byte addressing: page transaction STOP precedes data access.
// Hold the adapter lock across both transfers; never force an owned address.
static int oru_cm_access(struct oru_net *net, u16 address, u8 *data, u16 count, bool read)
{
	struct i2c_adapter *adapter = net->clockmatrix->adapter;
	u8 page[] = {0xfc, 0, address >> 8, 0x10, 0x20};
	u8 payload[9] = {address & 255};
	struct i2c_msg messages[2] = {
		{.addr = net->clockmatrix->addr, .len = 1, .buf = payload},
		{.addr = net->clockmatrix->addr, .flags = I2C_M_RD, .len = count, .buf = data},
	};
	struct i2c_msg select = {.addr = net->clockmatrix->addr, .len = sizeof(page), .buf = page};
	int error;

	if (!count || count > sizeof(payload) - 1 || (address & 255) + count > 256)
		return -EINVAL;
	if (!read) {
		memcpy(payload + 1, data, count);
		messages[0].len = count + 1;
	}
	i2c_lock_bus(adapter, I2C_LOCK_SEGMENT);
	error = __i2c_transfer(adapter, &select, 1);
	if (error == 1) {
		int expected = read ? 2 : 1;

		error = __i2c_transfer(adapter, messages, expected);
		if (error >= 0)
			error = error == expected ? 0 : -EIO;
	} else if (error >= 0) {
		error = -EIO;
	}
	i2c_unlock_bus(adapter, I2C_LOCK_SEGMENT);
	if (!error && !read)
		usleep_range(200, 300); // FW4.8.7 trigger-write minimum.
	return error;
}

static void oru_dco_release(struct oru_net *net)
{
	if (net->clockmatrix_owned && net->clockmatrix)
		i2c_unregister_device(net->clockmatrix);
	net->clockmatrix = NULL;
	net->clockmatrix_owned = false;
}

static bool oru_cm_fw_supported(const u8 data[3])
{
	if (!memcmp(data, "\x09\x08\x07", 3))
		return true;
	// Renesas 8A34001 MAJ_REL (0xc024) stores major version in bits [7:1].
	return clockmatrix_allow_evk_fw && ((data[0] >> 1) == 5);
}

static int oru_dco_bind(struct oru_net *net, struct device *dev)
{
	static const u16 modes[] = {0xc3e7, 0xc437, 0xc46f, 0xc4b7, 0xc4ef, 0xc537, 0xc56f, 0xc5b7};
	u8 data[3];
	int error;

	if (!clockmatrix_max_adj || clockmatrix_max_adj > 50000 ||
	    clockmatrix_dpll < 0 || clockmatrix_dpll >= ARRAY_SIZE(modes))
		return -EINVAL;
	net->clockmatrix = clockmatrix_client;
	net->clockmatrix_owned = false;
	if (!net->clockmatrix) {
		struct i2c_adapter *adapter;
		struct i2c_board_info info = {};
		struct i2c_client *client;

		if (clockmatrix_bus < 0 || clockmatrix_address <= 0 || clockmatrix_address > 0x7f)
			return -EINVAL;
		adapter = i2c_get_adapter(clockmatrix_bus);
		if (!adapter)
			return dev_err_probe(dev, -EPROBE_DEFER,
					     "ClockMatrix I2C adapter %d absent\n", clockmatrix_bus);
		if (!i2c_check_functionality(adapter, I2C_FUNC_I2C)) {
			i2c_put_adapter(adapter);
			return -EOPNOTSUPP;
		}
		strscpy(info.type, "8a34001-dco", sizeof(info.type));
		info.addr = clockmatrix_address;
		client = i2c_new_client_device(adapter, &info);
		i2c_put_adapter(adapter);
		if (IS_ERR(client))
			return dev_err_probe(dev, PTR_ERR(client),
					     "ClockMatrix I2C client %d-0x%02x unavailable\n",
					     clockmatrix_bus, clockmatrix_address);
		net->clockmatrix = client;
		net->clockmatrix_owned = true;
	}
	// Bind normally via device link; never force an already-owned address.
	if (!device_link_add(dev, &net->clockmatrix->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
		error = -ENOMEM;
		goto release;
	}
	if (!i2c_check_functionality(net->clockmatrix->adapter, I2C_FUNC_I2C)) {
		error = -EOPNOTSUPP;
		goto release;
	}
	error = oru_cm_access(net, 0xc024, data, 3, true);
	if (error || !oru_cm_fw_supported(data)) {
		error = error ?: -ENODEV;
		goto release;
	}
	error = oru_cm_access(net, 0xc032, data, 2, true);
	if (error || data[0] != 1 || data[1] != 0x40) {
		error = error ?: -ENODEV;
		goto release;
	}
	if (!clockmatrix_allow_evk_fw) {
		error = oru_cm_access(net, 0x81fa, data, 1, true);
		if (error || data[0] != 5) {
			error = error ?: -ENODEV;
			goto release;
		}
	}
	error = oru_cm_access(net, 0xc05d, data, 1, true);
	if (error || data[0]) {
		error = error ?: -EIO;
		goto release;
	}
	error = oru_cm_access(net, modes[clockmatrix_dpll], data, 1, true);
	if (error || (data[0] & 0x3f) != 0x10) {
		error = error ?: -EINVAL;
		goto release;
	}
	net->dco_frequency = 0xc838 + 8 * clockmatrix_dpll;
	return 0;
release:
	oru_dco_release(net);
	return error;
}

static int oru_adjfine(struct ptp_clock_info *info, long scaled_ppm)
{
	struct oru_net *net = container_of(info, struct oru_net, clock_info);
	u64 magnitude = scaled_ppm < 0 ? -(u64)scaled_ppm : (u64)scaled_ppm;
	s64 word;
	u8 data[6], actual[6];
	int i, error;

	if (magnitude > ((u64)info->max_adj << 16) / 1000)
		return -ERANGE;
	if (!net->clockmatrix) {
		// GPSDO-GM mode: 245.76 MHz radio clock is hardware-locked to 10 MHz GPSDO.
		// Keep PHC PERIOD at nominal 0 ppb; adjfine is a safe no-op.
		return 0;
	}
	word = oru_dco_word(scaled_ppm);
	mutex_lock(&net->dco_lock); // I2C sleeps; never hold clock_lock here.
	error = oru_cm_access(net, net->dco_frequency, data, sizeof(data), true);
	if (error)
		goto out;
	for (i = 0; i < 5; i++)
		data[i] = (u64)word >> (8 * i);
	// Versioned PG table295 owns42 bits; the upper six remain unchanged.
	data[5] = (data[5] & 0xfc) | (((u64)word >> 40) & 3);
	error = oru_cm_access(net, net->dco_frequency, data, sizeof(data), false);
	if (!error)
		error = oru_cm_access(net, net->dco_frequency, actual, sizeof(actual), true);
	if (!error && memcmp(actual, data, sizeof(data)))
		error = -EIO;
out:
	mutex_unlock(&net->dco_lock);
	// PERIOD stays at its reset nominal value; DCO is the ONLY rate actuator.
	return error;
}

static int oru_adjtime(struct ptp_clock_info *info, s64 delta)
{
	struct oru_net *net = container_of(info, struct oru_net, clock_info);
	struct timespec64 ts;
	unsigned long flags;
	u64 period;
	s64 step = 0;
	int error = 0;

	if (!delta)
		return 0;
	spin_lock_irqsave(&net->clock_lock, flags);
	if (readl(net->phc + ORAN_PHC_REG_ADJ_ACTIVE) & ORAN_PHC_ADJ_ACTIVE_MASK) {
		error = -EBUSY;
		goto out;
	}
	period = oru_phc_words(readl(net->phc + ORAN_PHC_REG_PERIOD_FNS),
			       readl(net->phc + ORAN_PHC_REG_PERIOD_NS));
	// Signed NS and unsigned FNS form one signed fixed-point ADJ operand.
	// Spread the delta over the count field, keeping negative slews forward.
	if (delta >= S32_MIN && delta <= S32_MAX)
		step = div_s64(delta * (s64)(U32_MAX + 1ULL), U16_MAX);
	if (delta >= S32_MIN && delta <= S32_MAX &&
	    (step >= 0 || (u64)-step < period)) {
		writel(lower_32_bits(step), net->phc + ORAN_PHC_REG_ADJ_FNS);
		writel(upper_32_bits(step), net->phc + ORAN_PHC_REG_ADJ_NS);
		writel(U16_MAX, net->phc + ORAN_PHC_REG_ADJ_COUNT); // Commit.
	} else {
		oru_phc_gettime(net, &ts, NULL);
		ts = timespec64_add(ts, ns_to_timespec64(delta));
		error = oru_phc_settime(net, &ts);
	}
out:
	spin_unlock_irqrestore(&net->clock_lock, flags);
	// SET and ADJ flag a step; the S-plane owns stepping before radio arm.
	return error;
}

// Caller holds clock_lock. Expiration is checked on IRQ as well as by work,
// so scheduler granularity cannot deliver a timestamp after its deadline.
static bool oru_timestamp_reap(struct oru_net *net, bool flush)
{
	ktime_t now = ktime_get();
	bool pending = false;
	unsigned int index;

	for (index = 0; index < ORU_TX_TIMESTAMPS; index++) {
		struct oru_timestamp *entry = &net->pending[index];

		if (!entry->skb)
			continue;
		if (flush || ktime_compare(now, entry->expires) >= 0) {
			if (!flush)
				net->tx_timestamp_timeouts++;
			dev_kfree_skb_any(entry->skb);
			entry->skb = NULL;
		} else {
			pending = true;
		}
	}
	return pending;
}

static void oru_timestamp_work(struct work_struct *work)
{
	struct oru_net *net = container_of(to_delayed_work(work), struct oru_net, timestamp_work);
	unsigned long flags;

	spin_lock_irqsave(&net->clock_lock, flags);
	if (oru_timestamp_reap(net, false))
		schedule_delayed_work(&net->timestamp_work, nsecs_to_jiffies(ORU_TX_TIMEOUT_NS));
	spin_unlock_irqrestore(&net->clock_lock, flags);
}

static void oru_timestamp_track(struct oru_net *net, struct sk_buff *skb)
{
	struct oru_timestamp *available = NULL;
	struct ptp_header *header;
	unsigned int type, index;
	unsigned long flags;
	u32 key;

	if (!(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP) ||
	    (skb_shinfo(skb)->tx_flags & SKBTX_IN_PROGRESS))
		return;
	skb_reset_mac_header(skb);
	type = ptp_classify_raw(skb);
	if ((type & ~PTP_CLASS_VLAN) != PTP_CLASS_V2_L2)
		return;
	header = ptp_parse_header(skb, type);
	if (!header)
		return;
	key = ((u32)ptp_get_msgtype(header, type) << ORAN_PHC_TXTS_ID_MSGTYPE_LSB) |
	      ((u32)header->domain_number << ORAN_PHC_TXTS_ID_DOMAIN_LSB) |
	      ((u32)be16_to_cpu(header->sequence_id) << ORAN_PHC_TXTS_ID_SEQID_LSB);
	spin_lock_irqsave(&net->clock_lock, flags);
	if (net->hwtstamp.tx_type != HWTSTAMP_TX_ON)
		goto out;
	oru_timestamp_reap(net, false);
	for (index = 0; index < ORU_TX_TIMESTAMPS; index++) {
		struct oru_timestamp *entry = &net->pending[index];

		if (entry->skb && entry->key == key)
			goto unavailable;
		if (!entry->skb)
			available = entry;
	}
	if (!available)
		goto unavailable;
	skb_shinfo(skb)->tx_flags |= SKBTX_IN_PROGRESS;
	available->skb = skb_get(skb);
	available->key = key;
	available->started = ktime_get();
	available->expires = ktime_add_ns(available->started, ORU_TX_TIMEOUT_NS);
	schedule_delayed_work(&net->timestamp_work, nsecs_to_jiffies(ORU_TX_TIMEOUT_NS));
	goto out;
unavailable:
	net->tx_timestamp_unavailable++;
out:
	spin_unlock_irqrestore(&net->clock_lock, flags);
}

// Caller holds clock_lock. IRQ_STATUS is a FIFO level, so W1C follows drain.
static void oru_phc_drain(struct oru_net *net)
{
	struct timespec64 ts;
	u32 status, overflow = 0;
	unsigned int index;

	for (;;) {
		status = readl(net->phc + ORAN_PHC_REG_EXTTS_STATUS);
		overflow |= status & ORAN_PHC_EXTTS_OVERFLOW_MASK;
		if (!(status & ORAN_PHC_EXTTS_COUNT_MASK))
			break;
		readl(net->phc + ORAN_PHC_REG_EXTTS_FNS);
		oru_phc_read_time(net, ORAN_PHC_REG_EXTTS_NS, ORAN_PHC_REG_EXTTS_SEC_L,
				  ORAN_PHC_REG_EXTTS_SEC_H, &ts);
		if (net->extts_on) {
			struct ptp_clock_event event = {
				.type = PTP_CLOCK_EXTTS, .index = 0,
				.timestamp = (u64)ts.tv_sec * NSEC_PER_SEC + ts.tv_nsec,
			};
			// J7's fixed two-clock capture latency belongs to user correction.
			ptp_clock_event(net->clock, &event);
		}
	}
	if (overflow) {
		net->extts_overflows++;
		dev_warn_ratelimited(net->netdev->dev.parent, "PHC EXTTS FIFO overflow\n");
	}
	overflow = 0;
	for (;;) {
		u32 key;
		struct skb_shared_hwtstamps stamp = {};

		status = readl(net->phc + ORAN_PHC_REG_TXTS_STATUS);
		overflow |= status & ORAN_PHC_TXTS_OVERFLOW_MASK;
		if (!(status & ORAN_PHC_TXTS_COUNT_MASK))
			break;
		key = readl(net->phc + ORAN_PHC_REG_TXTS_ID) &
			(ORAN_PHC_TXTS_ID_MSGTYPE_MASK | ORAN_PHC_TXTS_ID_DOMAIN_MASK |
			 ORAN_PHC_TXTS_ID_SEQID_MASK);
		readl(net->phc + ORAN_PHC_REG_TXTS_FNS);
		oru_phc_read_time(net, ORAN_PHC_REG_TXTS_NS, ORAN_PHC_REG_TXTS_SEC_L,
				  ORAN_PHC_REG_TXTS_SEC_H, &ts);
		stamp.hwtstamp = ktime_set(ts.tv_sec, ts.tv_nsec);
		oru_timestamp_reap(net, false);
		for (index = 0; index < ORU_TX_TIMESTAMPS; index++) {
			struct oru_timestamp *entry = &net->pending[index];

			if (entry->skb && entry->key == key) {
				u64 latency = ktime_to_ns(ktime_sub(ktime_get(), entry->started));

				net->tx_timestamp_matched++;
				if (latency > net->tx_timestamp_max_latency_ns)
					net->tx_timestamp_max_latency_ns = latency;
				skb_tstamp_tx(entry->skb, &stamp);
				dev_kfree_skb_any(entry->skb);
				entry->skb = NULL;
				break;
			}
		}
	}
	if (overflow) {
		net->txts_overflows++;
		dev_warn_ratelimited(net->netdev->dev.parent, "PHC TXTS FIFO overflow\n");
	}
	writel(ORAN_PHC_IRQ_EXTTS_MASK | ORAN_PHC_IRQ_TXTS_MASK,
	       net->phc + ORAN_PHC_REG_IRQ_STATUS);
}

static irqreturn_t oru_phc_interrupt(int irq, void *argument)
{
	struct oru_net *net = argument;
	unsigned long flags;
	irqreturn_t result = IRQ_NONE;

	spin_lock_irqsave(&net->clock_lock, flags);
	if (readl(net->phc + ORAN_PHC_REG_IRQ_STATUS) &
	    (ORAN_PHC_IRQ_EXTTS_MASK | ORAN_PHC_IRQ_TXTS_MASK)) {
		oru_phc_drain(net);
		result = IRQ_HANDLED;
	}
	spin_unlock_irqrestore(&net->clock_lock, flags);
	return result;
}

static int oru_phc_enable(struct ptp_clock_info *info, struct ptp_clock_request *request, int on)
{
	struct oru_net *net = container_of(info, struct oru_net, clock_info);
	unsigned long flags;

	if (request->type != PTP_CLK_REQ_EXTTS || request->extts.index ||
	    request->extts.flags & ~(PTP_ENABLE_FEATURE | PTP_RISING_EDGE | PTP_STRICT_FLAGS) ||
	    (on && !(request->extts.flags & PTP_RISING_EDGE)))
		return -EOPNOTSUPP;
	spin_lock_irqsave(&net->clock_lock, flags);
	// Discard captures accumulated while disabled before accepting new ones.
	oru_phc_drain(net);
	net->extts_on = on;
	writel(ORAN_PHC_IRQ_TXTS_MASK | (on ? ORAN_PHC_IRQ_EXTTS_MASK : 0),
	       net->phc + ORAN_PHC_REG_IRQ_ENABLE);
	spin_unlock_irqrestore(&net->clock_lock, flags);
	return 0;
}

static void oru_phc_unregister(struct oru_net *net)
{
	// Quiesce events, then wait for clock callbacks before freeing the IRQ.
	disable_irq(net->phc_irq);
	ptp_clock_unregister(net->clock);
	writel(0, net->phc + ORAN_PHC_REG_IRQ_ENABLE);
	free_irq(net->phc_irq, net);
}

// Link polling and asynchronous DMA failure publish one coherent host state.
static void oru_fault(struct oru_net *net)
{
	unsigned long flags;

	spin_lock_irqsave(&net->state_lock, flags);
	WRITE_ONCE(net->running, false);
	netif_carrier_off(net->netdev);
	netif_stop_queue(net->netdev);
	spin_unlock_irqrestore(&net->state_lock, flags);
}

static void oru_link_poll(struct work_struct *work)
{
	struct oru_net *net = container_of(to_delayed_work(work), struct oru_net, link_work);
	unsigned long flags;

	spin_lock_irqsave(&net->state_lock, flags);
	if (net->running) {
		u32 completed = (u32)atomic_read(&net->rx_completions);
		u32 delivered = readl(net->link + 0x30) - net->rx_initial_frames;

		// ps_rx_frames increments on the final beat transferred toward S2MM.
		// A positive modular difference proves delivered records still lack a
		// callback. It does not expose records waiting inside the PL PS store.
		if (!net->rx_waiting || (s32)(delivered - completed) <= 0 ||
		    completed != net->rx_observed_completions) {
			net->rx_pending_since = jiffies;
			net->rx_stalled = false;
		} else if (!net->rx_stalled && time_after_eq(jiffies, net->rx_pending_since +
				msecs_to_jiffies(ORU_RX_COMPLETION_TIMEOUT_MS))) {
			WRITE_ONCE(net->rx_completion_stalls, net->rx_completion_stalls + 1);
			net->rx_stalled = true;
		}
		net->rx_waiting = (s32)(delivered - completed) > 0;
		net->rx_observed_completions = completed;
		// radio_eth_csr word0 is MAC link state, not radio/PTP validity.
		if (readl(net->link) & 1)
			netif_carrier_on(net->netdev);
		else
			netif_carrier_off(net->netdev);
	}
	spin_unlock_irqrestore(&net->state_lock, flags);
	if (READ_ONCE(net->running))
		schedule_delayed_work(&net->link_work, msecs_to_jiffies(ORU_RX_PROGRESS_POLL_MS));
}

static void oru_rx_done(void *argument, const struct dmaengine_result *result)
{
	struct oru_rx *slot = argument;
	struct oru_net *net = slot->owner;

	slot->bytes = result && result->result == DMA_TRANS_NOERROR &&
		result->residue <= net->record_bytes ? net->record_bytes - result->residue : 0;
	atomic_inc(&net->rx_completions);
	smp_store_release(&slot->done, true);
	if (READ_ONCE(net->running))
		napi_schedule(&net->napi);
}

static int oru_post_rx(struct oru_rx *slot)
{
	struct oru_net *net = slot->owner;
	struct dma_async_tx_descriptor *descriptor;

	descriptor = dmaengine_prep_slave_single(net->rx, slot->dma, net->record_bytes,
		DMA_DEV_TO_MEM, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
	if (!descriptor)
		return -EIO;
	descriptor->callback_result = oru_rx_done;
	descriptor->callback_param = slot;
	WRITE_ONCE(slot->done, false);
	return dma_submit_error(dmaengine_submit(descriptor));
}

static int oru_poll(struct napi_struct *napi, int budget)
{
	struct oru_net *net = container_of(napi, struct oru_net, napi);
	struct net_device *dev = net->netdev;
	int work = 0;

	while (work < budget && READ_ONCE(net->running)) {
		struct oru_rx *slot = &net->slots[net->cursor];
		struct sk_buff *skb;
		u32 bytes;

		if (!smp_load_acquire(&slot->done))
			break;
		if (!slot->bytes) {
			dev->stats.rx_errors++;
			oru_fault(net);
			break;
		}
		bytes = oran_record_octets(slot->data, slot->bytes,
			dev->max_mtu + ETH_HLEN + VLAN_HLEN);
		if (bytes < ETH_HLEN)
			goto malformed;
		skb = napi_alloc_skb(napi, bytes);
		if (!skb) {
			dev->stats.rx_dropped++;
			goto replenish;
		}
		skb->tstamp = ktime_get_real(); // NAPI delivery stamp if no valid PHC stamp.
		skb_put_data(skb, slot->data + ORAN_RX_RECORD_BYTES, bytes);
		skb->protocol = eth_type_trans(skb, dev);
		if (READ_ONCE(net->hwtstamp.rx_filter) != HWTSTAMP_FILTER_NONE &&
		    (get_unaligned_le32(slot->data) & ORAN_RX_TIMESTAMP_VALID)) {
			unsigned long long seconds;
			unsigned int ns;
			unsigned short fns;

			oran_record_timestamp(slot->data, &seconds, &ns, &fns);
			skb_hwtstamps(skb)->hwtstamp = ktime_set(seconds, ns);
		}
		dev->stats.rx_packets++;
		dev->stats.rx_bytes += bytes;
		napi_gro_receive(napi, skb);
		goto replenish;
malformed:
		dev->stats.rx_errors++;
replenish:
		work++;
		net->cursor = (net->cursor + 1) % rx_slots;
		if (oru_post_rx(slot)) {
			dev->stats.rx_errors++;
			// Explicit fault; interface stop/start owns DMA recovery.
			oru_fault(net);
			break;
		}
	}
	dma_async_issue_pending(net->rx);
	if (work < budget && napi_complete_done(napi, work)) {
		// A completion racing napi_complete must not leave a posted ring idle.
		if (READ_ONCE(net->running) && smp_load_acquire(&net->slots[net->cursor].done))
			napi_schedule(napi);
	}
	return work;
}

static void oru_tx_done(void *argument, const struct dmaengine_result *result)
{
	struct oru_tx *packet = argument;
	struct oru_net *net = packet->owner;
	struct net_device *dev = net->netdev;
	struct sk_buff *skb = packet->skb;

	dma_unmap_single(net->tx->device->dev, packet->dma, skb->len, DMA_TO_DEVICE);
	if (result && result->result == DMA_TRANS_NOERROR && !result->residue) {
		dev->stats.tx_packets++;
		dev->stats.tx_bytes += skb->len;
	} else {
		dev->stats.tx_errors++;
		oru_fault(net);
	}
	dev_consume_skb_any(skb);
	WRITE_ONCE(packet->skb, NULL);
	if (READ_ONCE(net->running))
		netif_wake_queue(dev);
}

static netdev_tx_t oru_xmit(struct sk_buff *skb, struct net_device *dev)
{
	struct oru_net *net = netdev_priv(dev);
	struct oru_tx *packet = &net->packet;
	struct dma_async_tx_descriptor *descriptor;

	// !HEURISTIC!: one outstanding PS packet bounds management TX memory.
	// Throughput under C-plane/PTP load needs board qualification.
	// Stop before submission: a fast completion can then safely reopen it.
	netif_stop_queue(dev);
	if (!READ_ONCE(net->running))
		goto discard;
	if (skb_linearize(skb))
		goto discard;
	packet->dma = dma_map_single(net->tx->device->dev, skb->data, skb->len, DMA_TO_DEVICE);
	if (dma_mapping_error(net->tx->device->dev, packet->dma))
		goto discard;
	descriptor = dmaengine_prep_slave_single(net->tx, packet->dma, skb->len,
		DMA_MEM_TO_DEV, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
	if (!descriptor)
		goto unmap;
	packet->skb = skb;
	descriptor->callback_result = oru_tx_done;
	descriptor->callback_param = packet;
	if (dma_submit_error(dmaengine_submit(descriptor))) {
		packet->skb = NULL;
		goto unmap;
	}
	oru_timestamp_track(net, skb);
	skb_tx_timestamp(skb);
	dma_async_issue_pending(net->tx);
	return NETDEV_TX_OK;
unmap:
	dma_unmap_single(net->tx->device->dev, packet->dma, skb->len, DMA_TO_DEVICE);
discard:
	dev->stats.tx_dropped++;
	dev_kfree_skb_any(skb);
	if (READ_ONCE(net->running))
		netif_wake_queue(dev);
	return NETDEV_TX_OK;
}

static void oru_release_buffers(struct oru_net *net)
{
	unsigned int index;

	for (index = 0; index < ORU_RX_SLOTS; index++) {
		struct oru_rx *slot = &net->slots[index];
		if (slot->data)
			dma_free_coherent(net->rx->device->dev, net->record_bytes, slot->data, slot->dma);
		slot->data = NULL;
	}
	if (net->packet.skb) {
		struct sk_buff *skb = net->packet.skb;
		dma_unmap_single(net->tx->device->dev, net->packet.dma, skb->len, DMA_TO_DEVICE);
		dev_kfree_skb_any(skb);
		net->packet.skb = NULL;
	}
}

static int oru_stop(struct net_device *dev)
{
	struct oru_net *net = netdev_priv(dev);
	unsigned long flags;

	oru_fault(net);
	netif_tx_disable(dev);
	cancel_delayed_work_sync(&net->link_work);
	netif_carrier_off(dev);
	napi_disable(&net->napi);
	dmaengine_terminate_sync(net->rx);
	dmaengine_terminate_sync(net->tx);
	oru_release_buffers(net);
	cancel_delayed_work_sync(&net->timestamp_work);
	spin_lock_irqsave(&net->clock_lock, flags);
	oru_timestamp_reap(net, true);
	spin_unlock_irqrestore(&net->clock_lock, flags);
	return 0;
}

static int oru_open(struct net_device *dev)
{
	struct oru_net *net = netdev_priv(dev);
	unsigned int index;
	unsigned long flags;
	int error = -ENOMEM;

	if (!rx_slots || rx_slots > ORU_RX_SLOTS)
		return -EINVAL;
	net->cursor = 0;
	atomic_set(&net->rx_completions, 0);
	net->rx_initial_frames = readl(net->link + 0x30);
	net->rx_observed_completions = 0;
	net->rx_pending_since = jiffies;
	net->rx_stalled = net->rx_waiting = false;
	napi_enable(&net->napi);
	WRITE_ONCE(net->running, true);
	for (index = 0; index < rx_slots; index++) {
		struct oru_rx *slot = &net->slots[index];
		slot->owner = net;
		slot->data = dma_alloc_coherent(net->rx->device->dev, net->record_bytes, &slot->dma, GFP_KERNEL);
		if (!slot->data) {
			error = -ENOMEM;
			goto failed;
		}
		error = oru_post_rx(slot);
		if (error)
			goto failed;
	}
	dma_async_issue_pending(net->rx);
	spin_lock_irqsave(&net->state_lock, flags);
	if (net->running)
		netif_start_queue(dev);
	else
		error = -EIO;
	spin_unlock_irqrestore(&net->state_lock, flags);
	if (error)
		goto failed;
	schedule_delayed_work(&net->link_work, 0);
	return 0;
failed:
	oru_stop(dev);
	return error;
}

static int oru_timestamp_get(struct net_device *dev, struct hwtstamp_config *config)
{
	struct oru_net *net = netdev_priv(dev);
	unsigned long flags;

	spin_lock_irqsave(&net->clock_lock, flags);
	*config = net->hwtstamp;
	spin_unlock_irqrestore(&net->clock_lock, flags);
	return 0;
}

static int oru_timestamp_set(struct net_device *dev, struct hwtstamp_config *config)
{
	struct oru_net *net = netdev_priv(dev);
	unsigned long flags;

	if (config->flags)
		return -EINVAL;
	if (config->tx_type != HWTSTAMP_TX_OFF && config->tx_type != HWTSTAMP_TX_ON)
		return -ERANGE;
	if (config->rx_filter != HWTSTAMP_FILTER_NONE)
		config->rx_filter = HWTSTAMP_FILTER_ALL;
	spin_lock_irqsave(&net->clock_lock, flags);
	net->hwtstamp.tx_type = config->tx_type;
	WRITE_ONCE(net->hwtstamp.rx_filter, config->rx_filter);
	spin_unlock_irqrestore(&net->clock_lock, flags);
	return 0;
}

// Keep one timestamp policy/cache across the pre-6.6 ioctl and modern APIs.
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
static int oru_timestamp_ioctl(struct net_device *dev, struct ifreq *request, int command)
{
	struct hwtstamp_config config;
	int error;

	if (command == SIOCSHWTSTAMP) {
		if (copy_from_user(&config, request->ifr_data, sizeof(config)))
			return -EFAULT;
		error = oru_timestamp_set(dev, &config);
	} else if (command == SIOCGHWTSTAMP) {
		error = oru_timestamp_get(dev, &config);
	} else {
		return -EOPNOTSUPP;
	}
	if (error)
		return error;
	return copy_to_user(request->ifr_data, &config, sizeof(config)) ? -EFAULT : 0;
}
#else
static int oru_hwtstamp_get(struct net_device *dev, struct kernel_hwtstamp_config *config)
{
	struct hwtstamp_config legacy;
	int error = oru_timestamp_get(dev, &legacy);

	if (!error)
		hwtstamp_config_to_kernel(config, &legacy);
	return error;
}

static int oru_hwtstamp_set(struct net_device *dev, struct kernel_hwtstamp_config *config,
			    struct netlink_ext_ack *extack)
{
	struct hwtstamp_config legacy;
	int error;

	hwtstamp_config_from_kernel(&legacy, config);
	error = oru_timestamp_set(dev, &legacy);
	if (!error)
		hwtstamp_config_to_kernel(config, &legacy);
	return error;
}
#endif

#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 11, 0)
static int oru_get_ts_info(struct net_device *dev, struct ethtool_ts_info *info)
#else
static int oru_get_ts_info(struct net_device *dev, struct kernel_ethtool_ts_info *info)
#endif
{
	struct oru_net *net = netdev_priv(dev);

	ethtool_op_get_ts_info(dev, info);
	info->so_timestamping |= SOF_TIMESTAMPING_TX_HARDWARE |
		SOF_TIMESTAMPING_RX_HARDWARE | SOF_TIMESTAMPING_RAW_HARDWARE;
	info->phc_index = ptp_clock_index(net->clock);
	info->tx_types = BIT(HWTSTAMP_TX_OFF) | BIT(HWTSTAMP_TX_ON);
	info->rx_filters = BIT(HWTSTAMP_FILTER_NONE) | BIT(HWTSTAMP_FILTER_ALL);
	return 0;
}

static const char oru_stat_names[][ETH_GSTRING_LEN] = {
	"tx_timestamp_timeouts", "tx_timestamp_unavailable", "extts_overflows", "txts_overflows",
	"tx_timestamp_matched", "tx_timestamp_max_latency_ns",
	// radio_eth_frame through radio_eth_csr words 1 and 2: frames delivered to the
	// fabric, and frames the wire delivered that the fabric did not get (refused
	// for lack of a whole-frame credit, or discarded for FCS/filter). Cumulative
	// 32-bit counts since the fabric reset; readers take differences.
	"fabric_rx_frames", "fabric_rx_drops",
	// The processor-bound stage in front of S2MM through words 12 and 13: frames
	// it delivered toward this driver, and frames it refused for lack of a
	// whole-frame credit (no posted descriptor for long enough) or cut.
	"ps_rx_frames", "ps_rx_drops",
	"rx_completion_stalls", "rx_completion_timeout_ms",
};

static int oru_get_sset_count(struct net_device *dev, int set)
{
	return set == ETH_SS_STATS ? ARRAY_SIZE(oru_stat_names) : -EOPNOTSUPP;
}

static void oru_get_strings(struct net_device *dev, u32 set, u8 *data)
{
	if (set == ETH_SS_STATS)
		memcpy(data, oru_stat_names, sizeof(oru_stat_names));
}

static void oru_get_stats(struct net_device *dev, struct ethtool_stats *stats, u64 *data)
{
	struct oru_net *net = netdev_priv(dev);
	unsigned long flags;

	spin_lock_irqsave(&net->clock_lock, flags);
	data[0] = net->tx_timestamp_timeouts;
	data[1] = net->tx_timestamp_unavailable;
	data[2] = net->extts_overflows;
	data[3] = net->txts_overflows;
	data[4] = net->tx_timestamp_matched;
	data[5] = net->tx_timestamp_max_latency_ns;
	spin_unlock_irqrestore(&net->clock_lock, flags);
	data[6] = readl(net->link + 4);
	data[7] = readl(net->link + 8);
	data[8] = readl(net->link + 0x30);
	data[9] = readl(net->link + 0x34);
	data[10] = READ_ONCE(net->rx_completion_stalls);
	data[11] = ORU_RX_COMPLETION_TIMEOUT_MS;
}

static const struct net_device_ops oru_ops = {
	.ndo_open = oru_open,
	.ndo_stop = oru_stop,
	.ndo_start_xmit = oru_xmit,
	.ndo_set_mac_address = eth_mac_addr,
	.ndo_validate_addr = eth_validate_addr,
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
	.ndo_eth_ioctl = oru_timestamp_ioctl,
#else
	.ndo_hwtstamp_get = oru_hwtstamp_get,
	.ndo_hwtstamp_set = oru_hwtstamp_set,
#endif
};
static const struct ethtool_ops oru_ethtool_ops = {
	.get_ts_info = oru_get_ts_info,
	.get_sset_count = oru_get_sset_count,
	.get_strings = oru_get_strings,
	.get_ethtool_stats = oru_get_stats,
};

static int oru_probe(struct platform_device *platform)
{
	struct net_device *dev;
	struct oru_net *net;
	u32 mtu;
	u8 address[ETH_ALEN];
	const char *name;
	unsigned long flags;
	int error;

	dev = alloc_etherdev(sizeof(*net));
	if (!dev)
		return -ENOMEM;
	SET_NETDEV_DEV(dev, &platform->dev);
	net = netdev_priv(dev);
	net->netdev = dev;
	net->packet.owner = net;
	spin_lock_init(&net->state_lock);
	spin_lock_init(&net->clock_lock);
	mutex_init(&net->dco_lock);
	INIT_DELAYED_WORK(&net->timestamp_work, oru_timestamp_work);
	net->link = devm_platform_ioremap_resource_byname(platform, "eth");
	if (IS_ERR(net->link)) {
		error = PTR_ERR(net->link);
		goto free;
	}
	// deploy/oru_board.py loads the radio clock before oru_network.start/probe.
	net->phc = devm_platform_ioremap_resource_byname(platform, "phc");
	if (IS_ERR(net->phc)) {
		error = PTR_ERR(net->phc);
		goto free;
	}
	if (readl(net->phc + ORAN_PHC_REG_ID) != ORAN_PHC_ID) {
		error = -ENODEV;
		goto free;
	}
	if (oru_gpsdo_gm()) {
		if (clockmatrix_bus >= 0 || clockmatrix_dpll >= 0) {
			error = -EINVAL;
			goto free;
		}
		net->clockmatrix = NULL;
	} else if (sync_mode && !strcmp(sync_mode, "clockmatrix")) {
		error = oru_dco_bind(net, &platform->dev);
		if (error)
			goto free;
	} else {
		error = -EINVAL;
		goto free;
	}
	net->phc_irq = platform_get_irq_byname(platform, "phc");
	if (net->phc_irq < 0) {
		error = net->phc_irq;
		goto release_dco;
	}
	writel(0, net->phc + ORAN_PHC_REG_IRQ_ENABLE);
	INIT_DELAYED_WORK(&net->link_work, oru_link_poll);
	net->rx = dma_request_chan(&platform->dev, "rx");
	if (IS_ERR(net->rx)) {
		error = PTR_ERR(net->rx);
		goto release_dco;
	}
	net->tx = dma_request_chan(&platform->dev, "tx");
	if (IS_ERR(net->tx)) {
		error = PTR_ERR(net->tx);
		goto release_rx;
	}
	error = of_property_read_string(platform->dev.of_node, "siderix,interface-name", &name);
	if (error || strscpy(dev->name, name, IFNAMSIZ) < 0) {
		error = -EINVAL;
		goto release_tx;
	}
	error = of_property_read_u32(platform->dev.of_node, "max-frame-mtu", &mtu);
	if (error || mtu < ETH_MIN_MTU || mtu > ORAN_RX_LENGTH_MASK - ETH_HLEN - VLAN_HLEN) {
		error = -EINVAL;
		goto release_tx;
	}
	dev->min_mtu = ETH_MIN_MTU;
	dev->max_mtu = mtu;
	dev->mtu = min_t(u32, mtu, ETH_DATA_LEN);
	net->record_bytes = ALIGN(ORAN_RX_RECORD_BYTES + mtu + ETH_HLEN + VLAN_HLEN, 64);
	error = of_get_mac_address(platform->dev.of_node, address);
	if (error)
		goto release_tx;
	eth_hw_addr_set(dev, address);
	dev->netdev_ops = &oru_ops;
	dev->ethtool_ops = &oru_ethtool_ops;
	net->clock_info = (struct ptp_clock_info) {
		.owner = THIS_MODULE, .name = "Siderix optical PHC",
		// Keep max_adj > 0 in gpsdo_gm mode so linuxptp ptp4l accepts the PHC;
		// oru_adjfine acts as a safe 0-ppb no-op while GPSDO locks the 245.76 MHz clock.
		.max_adj = net->clockmatrix ? clockmatrix_max_adj : (clockmatrix_max_adj ?: 1000),
		.n_ext_ts = 1, .n_per_out = 0, .pps = 0,
		.gettimex64 = oru_gettimex64, .settime64 = oru_settime64,
		.adjfine = oru_adjfine, .adjtime = oru_adjtime, .enable = oru_phc_enable,
	};
	net->clock = ptp_clock_register(&net->clock_info, &platform->dev);
	if (IS_ERR_OR_NULL(net->clock)) {
		error = net->clock ? PTR_ERR(net->clock) : -EOPNOTSUPP;
		goto release_tx;
	}
	error = request_irq(net->phc_irq, oru_phc_interrupt, 0, "siderix-oru-phc", net);
	if (error)
		goto unregister_clock;
	spin_lock_irqsave(&net->clock_lock, flags);
	writel(ORAN_PHC_IRQ_TXTS_MASK | (net->extts_on ? ORAN_PHC_IRQ_EXTTS_MASK : 0),
	       net->phc + ORAN_PHC_REG_IRQ_ENABLE);
	spin_unlock_irqrestore(&net->clock_lock, flags);
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 1, 0)
	netif_napi_add(dev, &net->napi, oru_poll, NAPI_POLL_WEIGHT);
#else
	netif_napi_add_weight(dev, &net->napi, oru_poll, NAPI_POLL_WEIGHT);
#endif
	netif_carrier_off(dev);
	error = register_netdev(dev);
	if (error) {
		netif_napi_del(&net->napi);
		oru_phc_unregister(net);
		goto release_tx;
	}
	platform_set_drvdata(platform, dev);
	return 0;
unregister_clock:
	ptp_clock_unregister(net->clock);
	writel(0, net->phc + ORAN_PHC_REG_IRQ_ENABLE);
release_tx:
	dma_release_channel(net->tx);
release_rx:
	dma_release_channel(net->rx);
release_dco:
	oru_dco_release(net);
free:
	free_netdev(dev);
	return dev_err_probe(&platform->dev, error, "optical DMAengine netdev probe failed\n");
}

#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 11, 0)
static int oru_remove(struct platform_device *platform)
#else
static void oru_remove(struct platform_device *platform)
#endif
{
	struct net_device *dev = platform_get_drvdata(platform);
	struct oru_net *net = netdev_priv(dev);

	unregister_netdev(dev);
	oru_phc_unregister(net);
	netif_napi_del(&net->napi);
	dma_release_channel(net->tx);
	dma_release_channel(net->rx);
	oru_dco_release(net);
	free_netdev(dev);
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 11, 0)
	return 0;
#endif
}
static const struct of_device_id oru_match[] = {
	{ .compatible = "siderix,oru-ethernet-1.0" }, {}
};
MODULE_DEVICE_TABLE(of, oru_match);
static struct platform_driver oru_driver = {
	.probe = oru_probe,
	.remove = oru_remove,
	.driver = { .name = "siderix_oru_net", .of_match_table = oru_match },
};
// One registered I2C provider for the board's existing DT node; it creates
// no PHC and writes no clock configuration. Only the netdev adjfine actuates.
static int oru_cm_probe(struct i2c_client *client)
{
	if (client->adapter->nr != clockmatrix_bus || client->addr != clockmatrix_address)
		return -ENODEV;
	clockmatrix_client = client;
	return 0;
}

#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 1, 0)
static int oru_cm_remove(struct i2c_client *client)
#else
static void oru_cm_remove(struct i2c_client *client)
#endif
{
	clockmatrix_client = NULL;
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 1, 0)
	return 0;
#endif
}
static const struct of_device_id oru_cm_match[] = {
	{.compatible = "idt,8a34001"}, {}
};
MODULE_DEVICE_TABLE(of, oru_cm_match);
static struct i2c_driver oru_cm_driver = {
	.driver = {.name = "siderix_oru_dco", .of_match_table = oru_cm_match},
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 3, 0)
	.probe_new = oru_cm_probe,
#else
	.probe = oru_cm_probe,
#endif
	.remove = oru_cm_remove,
};

static int __init oru_init(void)
{
	int error = 0;

	if (!oru_gpsdo_gm()) {
		error = i2c_add_driver(&oru_cm_driver);
		if (error)
			return error;
	}
	error = platform_driver_register(&oru_driver);
	if (error && !oru_gpsdo_gm())
		i2c_del_driver(&oru_cm_driver);
	return error;
}
static void __exit oru_exit(void)
{
	platform_driver_unregister(&oru_driver);
	if (!oru_gpsdo_gm())
		i2c_del_driver(&oru_cm_driver);
}
module_init(oru_init);
module_exit(oru_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Siderix optical packet netdev with PHC and hardware timestamps");
