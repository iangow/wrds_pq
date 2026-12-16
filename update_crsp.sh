#!/usr/bin/env bash
set -eu

# Update Treasury yield table crsp.tfz_ft
# From WRDS:
# The error is correct, the table "tfz_ft," does not exist. Behind the scenes this web
# query form is joining two tables on the fly. The tables this query is joining are
# "crsp.tfz_idx" and either "crsp.tfz_dly_ft" or "crsp.tfz_mth_ft" (depending on if
# you want daily or monthly data) by the variable "kytreasnox."
# Here are some links to the information about these tables:
# https://wrds-web.wharton.upenn.edu/wrds/tools/variable.cfm?library_id=137&file_id=77140
# https://wrds-web.wharton.upenn.edu/wrds/tools/variable.cfm?library_id=137&file_id=77137
# https://wrds-web.wharton.upenn.edu/wrds/tools/variable.cfm?library_id=137&file_id=77147
db2pq update "$@" crsp.tfz_idx crsp.tfz_dly_ft crsp.mse

# Update monthly data
db2pq update "$@" crsp.msf crsp.msi crsp.msedelist
db2pq update "$@" crsp.ermport1 --col-type capn=int32

# Update daily data
db2pq update "$@" crsp.dsf crsp.dsi crsp.dsedelist
db2pq update "$@" crsp.erdport1 --col-type capn=int32
db2pq update "$@" crsp.ccmxpf_linktable \
    --col-type lpermno=int32 --col-type lpermco=int32 --col-type usedflag=int32
db2pq update "$@" crsp.ccmxpf_lnkhist --col-type lpermno=int32 --col-type lpermco=int32
db2pq update "$@" crsp.dsedist crsp.dse crsp.stocknames crsp.dseexchdates

# Update other data sets
db2pq update "$@" crsp.msp500list crsp.ccmxpf_lnkused crsp.dsp500 crsp.dsp500p crsp.msp500
db2pq update "$@" crsp.msp500p crsp.mcti

# db2pq update "$@" crsp.mcti_corr
db2pq update "$@" crsp.msedist crsp.mseshares crsp.comphist
