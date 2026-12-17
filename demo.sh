#!/bin/sh
# Re-runnable demo spine: policy lint -> sandbox -> triage -> audit lines.
set -e
cd "$(dirname "$0")"
openshell policy lint policy.yaml
openshell sandbox delete north-pole-triage >/dev/null 2>&1 || true
openshell sandbox create --name north-pole-triage --from north-pole-triage:v2 --policy ./policy.yaml -- sh /sandbox/run-triage.sh
mkdir -p artifacts
openshell sandbox download north-pole-triage /sandbox/workspace/triage-report.md artifacts/ >/dev/null
openshell logs north-pole-triage --since 30m --source sandbox > artifacts/openshell-sandbox.log
grep -E "NET:|policy" artifacts/openshell-sandbox.log | cut -c1-170
