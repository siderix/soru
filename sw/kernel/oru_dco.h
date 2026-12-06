/* SPDX-License-Identifier: GPL-2.0-only */
/* Copyright (c) 2026 SORU Contributors @ UCSD */
#ifndef ORU_DCO_H
#define ORU_DCO_H
/* FW4.8.7 PG table295: signed42-bit FFO in units2^-53. Linux ppm has16
 * fractional bits. Input is bounded to50ppm, so this product cannot overflow.
 * Round nearest with symmetric ties; do not use the approximate111 divisor.
 */
static inline long long oru_dco_word(long scaled_ppm)
{
	long long numerator = (long long)scaled_ppm * (1LL << 31);

	return (numerator + (numerator < 0 ? -7812 : 7812)) / 15625;
}
#endif
