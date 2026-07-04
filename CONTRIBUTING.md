# Contributing to MoonlightOS

## Principles

- Optimize for latency, boot speed, and reliability first.
- Avoid optional complexity in default runtime.
- Prefer measurable improvements over theoretical changes.

## Development Workflow

1. Open an issue describing the problem and expected impact.
2. Submit small, focused pull requests.
3. Include measurement notes for performance changes.
4. Include tests or validation scripts where practical.

## Pull Request Checklist

- [ ] Change is aligned with core design goals.
- [ ] Documentation updated in `docs/`.
- [ ] Boot impact considered and measured where relevant.
- [ ] CI passes.

## Code Style

- Shell scripts: `set -euo pipefail` and clear error messages.
- Keep modules cohesive and avoid hidden side effects.
- Name scripts by responsibility, not implementation detail.
