#!/usr/bin/env bash
set -eu

# db2pq update "$@" ciq.wrds_gvkey
# db2pq update "$@" ciq.wrds_cusip
# db2pq update "$@" ciq.wrds_cik
db2pq update "$@" ciq.ciqfininstance ciq.ciqfincollection ciq.ciqfinperiod ciq.ciqgvkeyiid
db2pq update "$@" ciq.ciqfininstancetocollection
