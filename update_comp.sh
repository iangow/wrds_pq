#!/usr/bin/env bash
set -eu

db2pq update "$@" comp.aco_pnfnda comp.adsprate
# Use the PostgreSQL source date and existing ExecuComp destination.
db2pq update "$@" comp_execucomp.anncomp comp.co_adesind comp.co_afnd2 comp.co_filedate
db2pq update "$@" comp.co_hgic comp.co_ifndq comp.company comp.funda comp.funda_fncd comp.fundq
db2pq update "$@" comp.fundq_fncd comp.g_company comp.g_exrt_dly comp.g_funda comp.g_idx_index
db2pq update "$@" comp.g_idx_mth comp.g_idxcst_his comp.g_names comp.g_names_ix
db2pq update "$@" comp.g_names_ix_cst comp.g_namesq comp.g_sec_divid comp.g_secd comp.g_secm
db2pq update "$@" comp.g_secnamesd comp.g_security comp.idx_ann comp.idx_daily comp.idx_index
db2pq update "$@" comp.idxcst_his comp.io_qbuysell comp.names comp.names_ix comp.r_auditors
db2pq update "$@" comp.r_datacode comp.r_ex_codes comp.r_fndfntcd comp.r_giccd comp.sec_divid
db2pq update "$@" comp.sec_history comp.security comp.secd comp.secm comp.seg_annfund
db2pq update "$@" comp.seg_customer comp.spind_mth comp.wrds_seg_customer comp.wrds_segmerged
db2pq update "$@" ciq.wrds_ciqsymbol
