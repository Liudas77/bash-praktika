#!/usr/bin/env bash

read -p "Iveskite maksimalu skaiciu: " max

while [[ ! $max =~ ^[0-9] ]]; do
	echo "Ivedete ne skaiciu, bandykite dar karta"
	read -p "Iveskite maksimalu skaiciu: " max
done


for (( i = 0; i <= max; i ++ )); do
	echo "vardas yra $i"
done
