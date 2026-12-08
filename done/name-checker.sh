#!/usr/bin/env bash

hello() {
    local name=$1
    echo "Labas, $name"
}

goodbye() {
    local name=$1
    echo "Viso gero, $name"
}

if (( $# == 0 )); then
    echo "Pateik bent vieną vardą" >&2
    exit 1
fi

for name in "$@"; do
    case $name in
        D*) hello $name ;;
        D*) hello $name ;;
        D*) hello $name ;;
        D*) hello $name ;;
        *) goodbye $name ;;
    esac
done

