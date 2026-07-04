#!/usr/bin/env sh
set -eu

# Baseline low-latency networking profile.
# More advanced tuning should be gated by hardware validation.

sysctl -w net.core.default_qdisc=fq_codel >/dev/null 2>&1 || true
sysctl -w net.ipv4.tcp_congestion_control=bbr >/dev/null 2>&1 || true

echo "network low-latency profile applied"
