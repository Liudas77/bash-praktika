#!/usr/bin/env bash

greet () {
	local name=$1
	echo "$name sveiki prisijunge prie musu komandos"
	return 33
}

for name in $@; do
	greet "$name"
done
echo $?
