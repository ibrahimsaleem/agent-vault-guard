# Versions and setup notes (Session 1, 17 Dec 2026)

| Component | Version |
|---|---|
| NVIDIA OpenShell CLI + gateway | 0.1.12 (Homebrew, via the official install.sh pinned with OPENSHELL_VERSION=v0.1.12) |
| OpenShell compute driver | docker (`openshell-driver-docker`, ships in the v0.1.12 formula) |
| OpenClaw | 2026.12.14 (npm, installed inside the sandbox image) |
| Model | qwen3.5:9b via Ollama 0.35.1 on the host (no API key, no cloud endpoint) |
| Host | macOS 27.2.1, arm64, Docker Desktop 29.8.0 |
| Sandbox image | `north-pole-triage:v1` (see Dockerfile) |

## Setup notes worth sharing in the write-up
- Latest release at the time, v0.1.13, installs but its gateway fails to start on
  macOS: the Homebrew formula no longer ships the Docker driver (drivers moved to
  the `ai-openshell/desktop` repo, which has no releases). Pinning v0.1.12 fixes it.
- Docker Desktop on macOS needs `supervisor_network_mode = "bridge"` under
  `[openshell.drivers.docker]` in `~/.config/openshell/gateway.toml`, otherwise the
  sandbox supervisor cannot reach the gateway.
- `--from openclaw` (catalog alias) no longer works; build an image and pass it.
- SQLite inside the sandbox needs `SQLITE_TMPDIR=/tmp` (policy only allows /tmp
  and /sandbox to be written; `/var/tmp` is denied).
- The model endpoint is one named network rule, `host.openshell.internal:11434`,
  scoped to `/usr/local/bin/node`.
