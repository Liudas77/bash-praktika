#!/usr/bin/env bash

#skriptas blogai paleistas

if [[ $# != 2 ]]; then
	echo "Naudojimas: ./dalyba.sh <skaicius> <skaicius>" >&1
	exit 2
fi

# Klaida, kai dalyba dalinta is nulio

if [[ $2 == 0 ]]; then
	echo "Negalime dalinti is nulio" 
	exit
fi

# Rezultato skaiciavimas kai nera klaidos

echo $(($1 / $2))
