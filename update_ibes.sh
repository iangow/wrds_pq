#!/usr/bin/env bash
set -eu

db2pq update "$@" ibes.idsum
db2pq update "$@" ibes.statsum_epsus --col-type acttims_act=string --col-type anntims_act=string
db2pq update "$@" ibes.statsumu_epsus
db2pq update "$@" ibes.act_xepsus --col-type acttims=string --col-type anntims=string
db2pq update "$@" ibes.act_epsus --col-type acttims=string --col-type anntims=string
db2pq update "$@" ibes.actpsum_epsus
