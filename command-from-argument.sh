#!/usr/bin/env bash

for item in "$@"; do
	echo "Paleidziam komanda: $item"
	$item
done
