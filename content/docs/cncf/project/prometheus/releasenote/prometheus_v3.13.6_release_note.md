来源: https://github.com/prometheus/prometheus/releases/tag/v3.13.6

# prometheus/prometheus v3.13.6 Release Notes

Published at: 2026-12-03T09:50:22Z

- [SECURITY] Build with Go 1.26.11 to fix a vulnerability in `net/http` (GO-2026-6859).
- [SECURITY] Bump golang.org/x/net to v0.62.0 to fix HTML parsing vulnerabilities (GO-2026-6860, GO-2026-6866).
- [SECURITY] Bump OpenTelemetry to v1.47.0 to fix an AttributeValueLengthLimit bypass and W3C baggage parsing memory amplification (GO-2026-6974, GO-2026-6975).
- [SECURITY] Bump github.com/klauspost/compress to v1.20.2 to fix a panic on two-block frames (GO-2026-6865).
- [SECURITY] Bump google.golang.org/grpc to v1.83.2 to fix a server panic on missing authority or Host headers (GO-2026-6443).
- [SECURITY] UI: Fix open redirect in the `/graph` compatibility redirect, where `..` segments in the query string were resolved into the redirect target. #20055
- [BUGFIX] PromQL: Fix regex matchers returning false-positive matches when a capturing group is directly adjacent to a literal, e.g. `.*\|(foo)\|.*`. #19516
- [BUGFIX] TSDB: Fix loss of out-of-order samples when a WAL checkpoint drops a series record that the out-of-order write-behind log still needs. #19737
- [BUGFIX] TSDB: Keep head chunk file numbering monotonic across truncation, so out-of-order samples are not lost after a restart on a low-volume server. #20149
- [BUGFIX] TSDB: Preserve mapped chunks when WAL replay merges multiple references for the same series, preventing missing out-of-order samples and duplicate in-order chunks after restart. #19805
- [BUGFIX] TSDB: Fix queries that seek within a head chunk returning samples committed after the query started. #19854
- [BUGFIX] Remote write: Fix a panic on config reload after an earlier reload failed. #20106
- [BUGFIX] HTTP: Avoid truncating compressed responses when handlers set Content-Length. #19661
