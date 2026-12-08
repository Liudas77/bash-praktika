#!/usr/bin/env bash

S=./prekes.sh

PASS=0
FAIL=0

echo "Testas: $S"

OUT=$("$S" Knyga Puodelis 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Prekė: Knyga\nPrekė: Puodelis' ] && [ $KODAS -eq 0 ]; then
	echo "✅Dvi prekes"
	PASS=$((PASS + 1))
else
	echo "❌Dvi prekes"
	FAIL=$((FAIL + 1))
fi

OUT=$("$S" 2>/dev/null)
KODAS=$?
if [ -z "$OUT" ] && [ "$KODAS" -eq 2 ]; then
	echo "✅ Be argumentų"
	PASS=$((PASS + 1))
else
	echo "❌ Be argumentų"
 	echo "Gauta (kodas: $KODAS): $OUT"
	FAIL=$((FAIL + 1))
fi

echo "Islaikyta"
echo "$PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
	exit 1
fi
