#!/usr/bin/env bash
# Refresh the 22 working copies used to prepare the books.
set -eu

db2pq update "$@" crsp.ccmxpf_lnkhist --col-type lpermno=int32 --col-type lpermco=int32
db2pq update "$@" crsp.stocknames crsp.dsi crsp.comphist crsp.dsedelist crsp.dseexchdates \
    crsp.dsedist crsp.msi crsp.mse crsp.msf crsp.erdport1 crsp.dsf
db2pq update "$@" ff.factors_daily
db2pq update "$@" comp.company comp.funda comp.funda_fncd comp.fundq comp.r_auditors \
    comp.idx_daily comp.aco_pnfnda
db2pq update "$@" compseg.seg_customer compseg.names_seg
