#!/usr/bin/env bash
# Re-run the BIDS conversion of mendeley_377b4ff8p6 from sourcedata/mendeley_377b4ff8p6/ (converter commit 4efc8a880f).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/mendeley_377b4ff8p6/ instead of the campaign path
# (/voyager/ceph/groups/sdp190/bpinto/fnirs500-20261103/data/mendeley/377b4ff8p6). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id mendeley_377b4ff8p6 --source "$ROOT/sourcedata/mendeley_377b4ff8p6" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/mendeley_377b4ff8p6.json" --commit 4efc8a880f
