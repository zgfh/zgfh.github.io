#!/usr/bin/env python3
"""Summarize ESP32 car timing JSONL without uploading the input."""
import argparse
import json
import math
import statistics
import sys


def difference(row, end, start):
    end, start = row.get(end), row.get(start)
    return end - start if end is not None and start is not None else None


def total(*values):
    return sum(values) if all(value is not None for value in values) else None


def stages(row):
    phone = difference(row, "at", "phone_receive")
    relay = difference(row, "relay_send", "relay_receive")
    if row["event"] == "ir_confirmed":
        after_write = difference(row, "at", "ble_send")
        ir = row.get("ir_ms")
        queue = row.get("esp_queue_ms")
        remainder = after_write - ir if after_write is not None and ir is not None else None
        yield "Phone receive to BLE write", difference(row, "ble_send", "phone_receive")
        yield "IR frame", ir
        yield "ESP32 receive to IR", queue
        if queue is None:
            yield "BLE + queue", remainder
        elif remainder is not None:
            yield "BLE + phone reply handling", remainder - queue
    yield "Watch sample to HTTP", row.get("sample_ms")
    yield "Watch to relay (estimated)", row.get("upload_ms")
    yield "Relay processing and forwarding", relay
    yield "Relay to phone (estimated)", row.get("downlink_ms")
    yield "Phone receive to finish", phone
    yield "End-to-end (estimated)", total(row.get("sample_ms"), row.get("upload_ms"),
                                          relay, row.get("downlink_ms"), phone)
    yield "End-to-end uncertainty", total(row.get("watch_error_ms"), row.get("phone_error_ms"))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file", type=argparse.FileType("r", encoding="utf-8"))
    parser.add_argument("--epoch", type=int, help="limit the report to a single relay session")
    args = parser.parse_args()
    summaries = {"ir_confirmed": {}, "stop": {}}
    seen = set()
    invalid = 0
    for line in args.file:
        try:
            row = json.loads(line)
            event, epoch, seq, at = (row[key] for key in ("event", "epoch", "seq", "at"))
        except (json.JSONDecodeError, KeyError, TypeError):
            invalid += 1
            continue
        if event not in summaries or (args.epoch is not None and epoch != args.epoch):
            continue
        key = (event, epoch, seq, at)
        if key in seen:
            continue
        seen.add(key)
        for name, value in stages(row):
            if value is not None and math.isfinite(value):
                summaries[event].setdefault(name, []).append(value)
    if invalid:
        print(f"Skipped {invalid} malformed records", file=sys.stderr)
    if not seen:
        parser.exit(1, "No matching motion or stop records.\n")
    for event, metrics in summaries.items():
        if not metrics:
            continue
        print(f"\n{event}\n{'Metric':36} {'N':>5} {'Median ms':>10} {'P95 ms':>10}")
        for name, samples in metrics.items():
            samples.sort()
            p95 = samples[math.ceil(0.95 * len(samples)) - 1]
            print(f"{name:36} {len(samples):5d} {statistics.median(samples):10.1f} {p95:10.1f}")


if __name__ == "__main__":
    main()
