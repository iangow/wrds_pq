#!/usr/bin/env bash
set -eu

# Keep CUSIP and SIC as text to preserve leading zeros.
db2pq update "$@" optionm_all.securd \
    --col-type secid=int32 --col-type index_flag=boolean \
    --col-type exchange_d=int32 --col-type industry_group=int32

# Daily volume can exceed the signed 32-bit limit.
db2pq update "$@" optionm_all.secprd \
    --col-type secid=int32 --col-type volume=int64 --col-type shrout=int32

# WRDS currently publishes one standard option price table per year through 2025.
for year in {1996..2025}; do
    db2pq update "$@" "optionm_all.stdopd${year}" \
        --col-type secid=int32 --col-type days=int32
done
