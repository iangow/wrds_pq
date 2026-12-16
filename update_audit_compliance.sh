#!/usr/bin/env bash
set -eu

# Auditors
db2pq update "$@" audit.feed01_auditors \
    --col-type auditor_key=int32 --col-type pcaob_reg_num=int32 \
    --col-type pcaob_app_num=int32 --col-type aud_loc_key=int32 \
    --col-type auditor_pcaob_reg=boolean

# Auditor Changes
db2pq update "$@" audit.feed02_auditor_changes \
    --drop '^(match|prior|closest|dismiss_name|engaged_auditor_name|eventdate_aud_name)' \
    --col-type auditor_change_key=int32 --col-type dismiss_key=int32 \
    --col-type file_accepted=timestamp --col-type engaged_auditor_key=int32 \
    --col-type dismissed_gc=boolean --col-type dismissed_disagree=boolean \
    --col-type auditor_resigned=boolean --col-type dismiss_pcaob_reg=boolean \
    --col-type merger=boolean --col-type is_benefit_plan=boolean \
    --col-type aud_letter_disagree=boolean --col-type aud_letter_no_comm=boolean \
    --col-type aud_letter_agree=boolean --col-type aud_co_disagree=boolean \
    --col-type engaged_auditor_pcaob=boolean

# Audit Fees
db2pq update "$@" audit.feed03_audit_fees \
    --drop '^(match|prior|closest)' --col-type eventdate_aud_fkey=int32 \
    --col-type file_accepted=timestamp --col-type auditor_fkey=int32 \
    --col-type audit_gig_key=int32 --col-type fiscal_year=int32 \
    --col-type restatement=boolean --col-type fees_pcaob_reg=boolean

# Audit Fees with Restatements
db2pq update "$@" audit.feed04_audit_fees_restated \
    --drop '^(match|prior|closest)' --col-type eventdate_aud_fkey=int32 \
    --col-type file_accepted=timestamp --col-type auditor_fkey=int32 \
    --col-type audit_gig_key=int32 --col-type fiscal_year=int32 \
    --col-type restatement=boolean --col-type fees_pcaob_reg=boolean
db2pq update "$@" audit.feed06_benefit_plan_opinions \
    --drop '^(match|closest|prior)' --col-type benefit_plan_key=int32 \
    --col-type auditor_key=int32 --col-type is_nth_opinion=int32 \
    --col-type op_aud_pcoab=boolean --col-type going_concern=boolean \
    --col-type eventdate_aud_fkey=int32 --col-type fiscal_year_end_op=int32
db2pq update "$@" audit.feed07_current_auditor --col-type auditor_key=int32
db2pq update "$@" audit.feed08_auditor_during --col-type auditor_fkey=int32

# SOX 302 Disclosure Controls
db2pq update "$@" audit.feed10_sox_302_disclosure_contro \
    --drop '^(prior|match|closest)' --col-type ic_dc_key=int32 --col-type is_effective=int32 \
    --col-type material_weakness=boolean --col-type sig_deficiency=boolean \
    --col-type noteff_acc_rule=int32 --col-type noteff_fin_fraud=int32 \
    --col-type notefferrors=int32 --col-type noteff_other=int32 \
    --col-type eventdate_aud_fkey=int32

# SOX 404 Internal Controls
db2pq update "$@" audit.feed11_sox_404_internal_controls \
    --drop '^(prior|match|closest)' --col-type ic_op_fkey=int32 --col-type auditor_fkey=int32 \
    --col-type eventdate_aud_fkey=int32

# Accelerated Filer
db2pq update "$@" audit.feed16_accelerated_filer \
    --drop '^(match|closest|prior)' --col-type accel_filer_key=int32 \
    --col-type hst_season_issuer=int32 --col-type hst_is_shell_co=int32 \
    --col-type hst_is_accel_filer=int32 --col-type hst_is_large_accel=int32 \
    --col-type hst_is_voluntary_filer=int32 --col-type hst_is_small_report=int32 \
    --col-type did_not_disc=boolean --col-type file_accepted=timestamp \
    --col-type eventdate_aud_fkey=int32

# Director and officer changes
db2pq update "$@" audit.feed17_director_and_officer_chan \
    --drop '^(match|closest|prior)' --col-type do_off_pers_key=int32 \
    --col-type do_change_key=int32 --col-type eventdate_aud_fkey=int32 \
    --col-type file_accepted=timestamp --col-type interim=boolean \
    --col-type do_off_remains=boolean --col-type retain_other_pos=boolean \
    --col-type eff_date_unspec=boolean --col-type eff_date_next_meet=boolean \
    --col-type is_c_level=boolean --col-type is_bdmem_pers=boolean \
    --col-type is_legal=boolean --col-type is_scitech_pers=boolean \
    --col-type is_admin_pers=boolean --col-type is_fin_pers=boolean \
    --col-type is_op_pers=boolean --col-type is_cont=boolean --col-type is_chair=boolean \
    --col-type is_chair_other=boolean --col-type is_secretary=boolean \
    --col-type is_coo=boolean --col-type is_president=boolean --col-type is_ceo=boolean \
    --col-type is_cfo=boolean --col-type is_exec_vp=boolean

# Non-timely Filer Information And Analysis
db2pq update "$@" audit.feed20_nt \
    --drop '^(match|closest|prior)' --col-type nt_notify_key=int32 \
    --col-type ac_file_accepted=timestamp --col-type eventdate_aud_fkey=int32 \
    --col-type aud_at_file_date=int32 --col-type part2_c_check=boolean \
    --col-type part2_b_check=boolean --col-type part2_a_check=boolean \
    --col-type part4_3_check=boolean --col-type file_accepted=timestamp \
    --col-type ten_k_trans_report=boolean
db2pq update "$@" audit.feed34_revised_audit_opinions \
    --drop '^(match|closest|prior)' --col-type audit_op_key=int32 \
    --col-type eventdate_aud_fkey=int32 --col-type integrated_audit=boolean \
    --col-type auditor_fkey=int32 --col-type auditor_affil_fkey=int32 \
    --col-type is_nth_add_op=int32 --col-type going_concern=boolean \
    --col-type op_aud_pcaob=boolean --col-type file_accepted=timestamp \
    --col-type fiscal_year_of_op=int32

# Non-timely Filer Information And Analysis
db2pq update "$@" audit.feed39_financial_restatements --drop '^(match|closest|prior)'
