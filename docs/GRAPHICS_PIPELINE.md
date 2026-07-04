# Graphics Pipeline

## Initial Strategy

Primary path uses gamescope for compatibility and frame pacing, with direct KMS evaluation as an optimization path.

## Pipeline

1. Detect preferred output and mode.
2. Apply refresh rate, HDR, and VRR policy where supported.
3. Start gamescope with low-overhead options.
4. Launch Moonlight inside managed session.

## Why This Start Point

- Good compatibility on Intel and AMD iGPU platforms.
- Easier handling of resolution switching and fullscreen policy.
- Allows later migration to direct KMS path if measurements justify it.

## Measurement Focus

- Time from init completion to first rendered Moonlight frame.
- Frame-time variance and dropped frame rate.
- Input round-trip stability under sustained load.
