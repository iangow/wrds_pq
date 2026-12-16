#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"

./update_acc_oversight.sh "$@"
./update_audit_compliance.sh "$@"
./update_ciq.sh "$@"
./update_comp.sh "$@"
./update_corporate_legal.sh "$@"
./update_crsp.sh "$@"
./update_ibes.sh "$@"
# ./update_rpa.sh "$@"  # RavenPack access is unavailable.
./update_tfn.sh "$@"
