#!/usr/bin/env bash
set -eu

db2pq update "$@" tfn.amend tfn.avgreturns tfn.company tfn.form144 tfn.header tfn.idfhist
db2pq update "$@" tfn.idfnames tfn.rule10b5 tfn.table1 tfn.table2 tfn.s12type1 tfn.s12type2
db2pq update "$@" tfn.s34 tfn.s34type1 tfn.s34type2
