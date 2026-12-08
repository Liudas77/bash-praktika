#!/usr/bin/env bash

if (( $# == 0 )); then
	echo "naudojimas: argument-list.sh arguments"
	echo "pavyzdys: argument-list.sh a b \'c d'"
	exit 2
fi

process-indexed () {
	arguments=("$@")
	echo "found: ${#arguments[@]} arguments"
	IFS=,
	echo "${arguments[*]}"
}

process-indexed "$@"
