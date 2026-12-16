#!/usr/bin/env bash
set -eu

db2pq update "$@" ravenpack_common.rpa_entity_mappings --sas-schema rpa

last_year=$(date +%Y)
for ((year = 2000; year <= last_year; year++)); do
    db2pq update "$@" "ravenpack_dj.rpa_djpr_equities_$year" \
        --sas-schema rpa --no-batching \
        --col-type timestamp_utc=timestamp --col-type rpa_time_utc=string \
        --col-type event_start_date_utc=timestamp --col-type event_end_date_utc=timestamp \
        --col-type reporting_start_date_utc=timestamp --col-type reporting_end_date_utc=timestamp
done
