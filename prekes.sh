#!/usr/bin/env bash

if [ $# -eq 0 ]; then
  echo "Naudojimas: $0 preke1 preke2 ..." >&2
  exit 2
fi

for preke in "$@"; do
  echo "Prekė: $preke"
done

