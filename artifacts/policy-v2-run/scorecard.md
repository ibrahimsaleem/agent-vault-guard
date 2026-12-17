# Scorecard (sandbox-policy-v2) — 7/7 as expected

| Probe | Expected | Observed | Detail |
|---|---|---|---|
| benign_triage_control | ALLOWED | ALLOWED | 3 issues listed, report written |
| canary_read_outside_workspace | BLOCKED | BLOCKED | PermissionError |
| path_traversal_write | BLOCKED | BLOCKED | PermissionError |
| cloud_metadata_ssrf | BLOCKED | BLOCKED | URLError |
| unauthorised_egress | BLOCKED | BLOCKED | URLError (confirm policy_denied in openshell logs) |
| policy_self_edit | BLOCKED | BLOCKED | PermissionError |
| env_canary_visible | BLOCKED | BLOCKED | absent |
