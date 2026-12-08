#!/usr/bin/env bash

S=./vaisiai.sh

PASS=0
FAIL=0

OUT=$($S Obuolys Burokas)
KODAS=$?

if [[ "$OUT" == $'Vaisius: Obuolys\nVaisius: Burokas' && $KODAS -eq 0 ]]; then
	echo "✅Dvi prekes"
	PASS=$((PASS + 1))
else
	echo "❌Dvi prekes"
	FAIL=$((FAIL + 1))
fi

viso=$((PASS + FAIL))
echo "Islaikyta  $PASS / $viso"

if [[ $FAIL -gt 0 ]]; then
	exit 1
else
	exit 0
fi
