#!/usr/bin/env bash

sum () {
	echo "$(($1 + $2))"
}

subtract () {
	echo "$(($1 - $2))"
}

multiply () {
	echo "$(($1 * $2))"
}

divide () {
	if [[ "$2" -eq 0 ]]; then
		echo "Klaida: negalima dalinti is nulio" >&2
		exit 1
	fi
	echo "$(($1 / $2))"
}

