#!/usr/bin/env bash

first_array=(vienas du "Nu laba diena")
second_array=${first_array[@]}

echo ${second_array[@]}

for item in "${second_array[@]}"; do
	echo "item is: $item"
done
