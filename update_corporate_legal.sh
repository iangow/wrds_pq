#!/usr/bin/env bash
set -eu

# Legal Case And Legal Parties
# Preserve the gaps in the source category numbers.
category_types=()
for number in {1..26} {28..44} {48..64} {66..103} {105..109}; do
    category_types+=(--col-type "is_category_type_$number=boolean")
done
db2pq update "$@" audit.feed13_legal_case_feed \
    --col-type legal_case_key=int32 --col-type der_legal_case_fkey=int32 \
    --col-type cross_claim=boolean --col-type counter_claim=boolean \
    --col-type lit_legal_case_outcome_fkey=int32 "${category_types[@]}" \
    --col-type law_court_key=int32 --col-type court_type_code=int32 \
    --col-type judge_key=int32 --col-type magistrate=boolean --col-type gender=int32
db2pq update "$@" audit.feed14_company_legal_party_feed \
    --drop '^(match|prior|closest)' --col-type legal_party_key=int32 \
    --col-type auditor_key=int32 --col-type gov_key=int32 --col-type law_firm_key=int32 \
    --col-type legal_case_key=int32 --col-type is_creditor=boolean \
    --col-type is_debtor=boolean --col-type is_non_party_par=boolean \
    --col-type is_nom_defendant=boolean --col-type is_pcaob_reg=boolean \
    --col-type is_active=boolean --col-type cross_claim=boolean \
    --col-type counter_claim=boolean --col-type law_court_fkey=int32 \
    --col-type judge_fkey=int32 --col-type deriv_lega_case_fkey=int32 \
    --col-type eventdate_aud_fkey=int32 --col-type defendant=boolean \
    --col-type plaintiff=boolean --col-type is_lead=boolean \
    --col-type been_terminated=boolean --col-type consol=boolean \
    --col-type rel_non_party=boolean --col-type rel_defendant=boolean \
    --col-type third_party=boolean

# Mergers and Acquisitions
db2pq update "$@" audit.feed18_merger_acquisition \
    --drop '^(match|prior|closest)' --col-type ma_party_key=int32 \
    --col-type party_co_fkey=int32 --col-type party_aud_fkey=int32 \
    --col-type trans_val_est=boolean --col-type is_canceled=boolean \
    --col-type deal_confirmed=boolean --col-type m_a_key=int32 \
    --col-type ma_transaction_type_fkey=int32 --col-type eventdate_aud_fkey=int32

# IPO
db2pq update "$@" audit.feed19_ipo \
    --drop '^(match|prior|closest)' --col-type ipo_info_key=int32 \
    --col-type auditor_fkey_at_ipo=int32 --col-type eventdate_aud_fkey=int32

# Bankruptcy Notification
db2pq update "$@" audit.feed21_bankruptcy_notification \
    --drop '^(match|prior|closest)' --col-type bank_key=int32 \
    --col-type bankruptcy_type=int32 --col-type law_court_fkey=int32 \
    --col-type file_accepted=timestamp --col-type eventdate_aud_fkey=int32

# Comment Letters
db2pq update "$@" audit.feed25_comment_letters \
    --drop '^closest' \
    --col-type cl_con_id=int32

# Comment Letter Conversations
db2pq update "$@" audit.feed26_comment_letter_conversati \
    --drop '^closest' --col-type cl_con_id=int32 --col-type con_time_span=int32

# Shareholder Activism
db2pq update "$@" audit.feed31_shareholder_activism \
    --drop '^(match|prior|closest)' --col-type active_share_key=int32 \
    --col-type active_share_rep_fkey=int32 --col-type iss_file_accepted=timestamp \
    --col-type rep_file_acc=timestamp --col-type dispute_management=boolean \
    --col-type eventdate_aud_fkey=int32

# Form D
db2pq update "$@" audit.feed37_form_d \
    --col-type form_d_key=int32 --col-type authorized_representative=boolean \
    --col-type is_business_com_tra=boolean --col-type file_accepted=timestamp \
    --col-type is_primary=boolean

# Form D Most Recent Report
db2pq update "$@" audit.feed38_form_d_most_recent_offeri \
    --col-type form_d_key=int32 --col-type file_accepted=timestamp \
    --col-type primary_issuer_company_fkey=int32 \
    --col-type has_non_accredited_investors=boolean \
    --col-type authorized_representative=boolean --col-type gross_proceeds_use_est=boolean \
    --col-type is_business_com_tra=boolean --col-type total_offering_is_indefinite=boolean \
    --col-type is_primary=boolean

# Comment Threading
db2pq update "$@" audit.feed40_comment_letter_threads \
    --drop '^(match|prior|closest)' --col-type comment_response_key=int32 \
    --col-type ques_cl_comment_fkey=int32 --col-type eventdate_aud_fkey=int32

# Transfer Agents
db2pq update "$@" audit.feed41_transfer_agents \
    --drop '^(match|prior|closest)' --col-type transfer_agent_company_fkey=int32 \
    --col-type company_to_transfer_agent_key=int32 --col-type filed_for_company_fkey=int32 \
    --col-type mr_transfer_agent_file_date=date --col-type mr_transfer_age_reg_fil_dat=date \
    --col-type shareholder_company_fkey=int32 --col-type shareholder_info_key=int32 \
    --col-type mr_transfer_age_der_fil_dat=date --col-type shareholder_class_fkey=int32 \
    --col-type transfer_agent_ult_par_com_fke=int32 --col-type shareholder_market_fkey=int32 \
    --col-type eventdate_aud_fkey=int32
