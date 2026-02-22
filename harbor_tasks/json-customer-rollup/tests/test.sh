#!/bin/bash
set -euo pipefail

echo "TEST_START"

# Install pytest at runtime (kept out of the image per guidelines)
python3 -m pip install --no-cache-dir --break-system-packages pytest==8.3.3

# Run pytest
set +e
pytest /tests/test_outputs.py -rA
status=$?
set -e

echo "TEST_DONE" "$status"

mkdir -p /logs/verifier
if [ $status -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
fi

# Always exit successfully so Harbor records the reward (even when the agent does nothing)
exit 0
