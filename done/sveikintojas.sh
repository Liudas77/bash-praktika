#!/usr/bin/env bash

greet () {
	local name=$1
	echo "Labas, $name"
}
if [[ $# -eq 0 ]]; then
	read -p " Iveskite savo varda " name
	greet "$name"
else
	for name in $@; do
		echo "Labas, $name"
	done
fi
