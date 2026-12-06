# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Durable startup boundaries, also flushed to the captured serial console."""
from contextlib import contextmanager, nullcontext
from datetime import datetime, timezone
import json
import os
from pathlib import Path
import time


def write_json(path,document):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    with path.open('w') as stream:
        stream.write(json.dumps(document,indent=2)+'\n');stream.flush();os.fsync(stream.fileno())
    for directory in (path.parent,path.parent.parent):
        descriptor=os.open(directory,os.O_RDONLY|os.O_DIRECTORY)
        try:os.fsync(descriptor)
        finally:os.close(descriptor)


def step(trace, name, **details):
    return trace.step(name, **details) if trace is not None else nullcontext()


class StartupTrace:
    def __init__(self, path):
        self.path = Path(path)

    def emit(self, step, phase, **details):
        event = dict(utc=datetime.now(timezone.utc).isoformat(), monotonic_ns=time.monotonic_ns(),
                     pid=os.getpid(), step=step, phase=phase, **details)
        line = json.dumps(event, sort_keys=True)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        with self.path.open('a') as stream:
            stream.write(line+'\n'); stream.flush(); os.fsync(stream.fileno())
        for directory in (self.path.parent, self.path.parent.parent):
            descriptor = os.open(directory, os.O_RDONLY | os.O_DIRECTORY)
            try: os.fsync(descriptor)
            finally: os.close(descriptor)
        print('ORU-STARTUP '+line, flush=True)

    @contextmanager
    def step(self, name, **details):
        self.emit(name, 'before', **details)
        try:
            yield
        except BaseException as error:
            self.emit(name, 'failed', error_type=type(error).__name__, error=str(error), **details)
            raise
        else:
            self.emit(name, 'after', **details)
