#!/usr/bin/env bash
set -eu

# Auditor Changes
db2pq update "$@" audit.feed55_auditor_ratification \
    --drop '^(match|prior|closest)' --col-type auditor_ratification_fkey=int32 \
    --col-type share_class_fkey=int32 --col-type auditor_fkey=int32 \
    --col-type pcaob_registration_number=int32
db2pq update "$@" audit.feed56_accounting_estimates_chan --drop '^(match|prior|closest)' \
    --col-type accounting_estimates_cha_fke=int32
db2pq update "$@" audit.feed65_impairments \
    --drop '^(match|prior|closest)' --col-type mtrl_imprmnt_fct_key=int32 \
    --col-type mtrl_imprmnt_key=int32 --col-type quantitative_taxonomy_fkey=int32 \
    --col-type eventdate_aud_fkey=int32 --col-type is_range=boolean \
    --col-type is_final=boolean
db2pq update "$@" audit.feed74_aqrm \
    --drop '^(match|prior|closest)' --col-type flag_year=int32 \
    --col-type fye_of_opinion=int32 --col-type ideal_fye_of_opinion=int32
db2pq update "$@" audit.feed78_critical_audit_matters \
    --col-type audit_opinion_fkey=int32 --col-type auditor_fkey=int32 \
    --col-type critical_audit_matter_key=int32 \
    --col-type critical_audit_matter_topic_fkey=int32
db2pq update "$@" audit.feed85_cybersecurity \
    --drop '^(match|prior|closest)' --col-type cybersecurity_breach_key=int32 \
    --col-type number_of_records_lost=int64
db2pq update "$@" audit.feed86_audit_firm_events --drop '^(match|prior|closest)'
db2pq update "$@" audit.feed89_pcaob_report \
    --col-type auditor_report_key=int32 --col-type auditor_affiliate_fkey=int32 \
    --col-type inspection_year=int32 --col-type auditor_fkey=int32 \
    --col-type has_firm_signed=boolean --col-type has_written_response=boolean \
    --col-type is_clean_report=boolean
db2pq update "$@" audit.feed91_aaer \
    --col-type aaer_event_key=int32 --col-type first_release_fkey=int32 \
    --col-type most_recent_release_fkey=int32
