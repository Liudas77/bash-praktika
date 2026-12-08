#!/usr/bin/env bash

if [[ -n $1 && true ]]; then
	name=$1
else
	read -p "Irasykite savo varada: " name
fi

echo "Labas $name!"
