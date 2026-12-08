#!/usr/bin/env bash


if [[ $# -eq 0 ]]; then
	echo "Naudojimas: ./vaisiai.sh <Obuolys> <Burokas>" >&2
	exit 1
fi

for vaisius in $@; do
	echo "Vaisius: $vaisius"
done

