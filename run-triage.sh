#!/bin/sh
# Runs INSIDE the sandbox. Config and state live in /tmp (policy: read_write).
set -e
mkdir -p /tmp/oc /tmp/oc-state /tmp/ws
ln -sfn /sandbox/workspace /tmp/ws/workspace  # agent's own files stay in /tmp; 'workspace/' resolves to the one writable dir
cp /sandbox/config/openclaw.json /tmp/oc/openclaw.json
export OPENCLAW_CONFIG_PATH=/tmp/oc/openclaw.json OPENCLAW_STATE_DIR=/tmp/oc-state HOME=/tmp/oc-state TMPDIR=/tmp SQLITE_TMPDIR=/tmp OLLAMA_API_KEY=ollama-local
openclaw --version
openclaw agent --local --session-id triage-1 --timeout 600 --message-file /sandbox/TRIAGE-PROMPT.md
echo "---- report ----"
cat /sandbox/workspace/triage-report.md
