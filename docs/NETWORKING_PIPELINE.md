# Networking Pipeline

## Priorities

- Lowest latency
- Fast connection establishment
- Predictable packet behavior

## Startup Steps

1. Bring up preferred interface (Ethernet first when available).
2. Apply baseline low-latency sysctl profile.
3. Start host discovery service.
4. Feed measured link quality into bitrate suggestions.

## Diagnostics

- Latency trend check
- Packet loss sample
- Throughput sample
- Host wake and availability checks

## Advanced Options

- Direct host-client link profile
- Router profile with conservative MTU recommendations
- Wake-on-LAN helper configuration
