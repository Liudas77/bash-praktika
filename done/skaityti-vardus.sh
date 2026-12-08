#!/usr/bin/env bash

if [[ ! -f "vardai.txt" ]]; then
	echo "Klaida: failas neegzistuoja" >&2
	exit 1
fi

while read -r line; do
	echo "Perskaityta: $line" >&1

done
