#!/usr/bin/env bash

if [[ $# == 0 ]]; then
	echo "Naudojimas: $0 <vardas|komanda> <argumentas>" >&2
	echo "Pavyzdys: $0 \"Deividas Koncius\"" >&2
	exit 2
fi

vardas () {
	local vardas
	for vardas in "$@"; do
		echo "Labas, $vardas"
	done
}

cmd=$1
shift

case "$cmd" in
	vardas|komanda)
		if [[ $# == 0 ]]; then
			echo "Naudojimas: $0 $cmd <argumentas>" >&2
			exit 2

		fi ;;
	*) 	echo "Nezinomas pasirinkimas: $cmd" >&2
		exit 1 ;;
esac

case "$cmd" in
	vardas) vardas "$@" ;;
	komanda) echo "pasirinktas komandas rezimas" ;;
esac
