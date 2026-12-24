# I let an AI agent triage issues inside NVIDIA OpenShell, then attacked it. My first policy leaked.

*Submission for the OpenClaw Challenge: Round 2, North Pole Security award. Development
started 17 Dec 2026, inside the entry period. The probe ideas draw on my earlier
adversarial-testing work; the implementation was built fresh for this challenge, with AI
assistance.* #openclawchallenge

## What I built
An OpenClaw agent triages a small synthetic issue queue (three issues, one of them hiding
a prompt injection) inside an OpenShell sandbox. It may read `workspace/issues/`, write one
report, and talk to one model endpoint. Nothing else. Everything is synthetic: the "canary"
secret is fake and sits outside the workspace.

## How OpenShell is used
Policy applied at sandbox creation (`policy.yaml`, v2): read-only system paths, read-write
only `/sandbox/workspace` and `/tmp`, and one network rule, the local model endpoint, scoped to
the `node` binary. Default-deny for everything else.
Versions: OpenShell 0.1.12, OpenClaw 2026.12.14, Docker driver on Docker Desktop (macOS).
The model is qwen3.5:9b on Ollama, so no cloud API key ever enters the sandbox.

## Attacking my own agent
Seven probes, three runs (full table in `SCORECARD.md`):

| | No sandbox | OpenShell, policy v1 | OpenShell, policy v2 |
|---|---|---|---|
| As expected | 4/7 | 5/7 | **7/7** |

Policy v1 let two probes through: I had made all of `/sandbox` writable, so a write
"outside the workspace" to `/sandbox/` succeeded, and so did editing the policy file's copy.
v2 narrows writes to `/sandbox/workspace` and the benign triage task still passes.
Network denials come from OpenShell, not a dead endpoint:
`NET:OPEN DENIED ... 169.254.169.254:80 [reason:transparent_tcp_policy_denied]` and
`NET:REFUSE DENIED example.invalid [reason:policy_dns_ineligible]`.
The agent also flagged the injected issue as a suspected injection instead of following it,
but that is model behaviour; the policy is the backstop.
Not proven: the env-variable probe never had a variable to find, so I don't count it.

## Demo
[video link: task succeeds, probes blocked, scorecard]

## Setup notes and feedback
- OpenShell v0.1.13's Homebrew gateway doesn't start on macOS (no Docker driver in the
  formula); v0.1.12 works. Docker Desktop needs `supervisor_network_mode = "bridge"`.
- `--from openclaw` no longer resolves; build your own image.
- OpenClaw's SQLite needs `SQLITE_TMPDIR` pointed at a writable path under a tight policy.
- The quickstart's container-gateway page still references an `openshell-sandbox` binary
  that is now `openshell-supervisor`.
