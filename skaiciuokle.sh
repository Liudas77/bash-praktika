#!/usr/bin/env bash


PS4=$'\033[36m[debug]\033[0m '

source lib/formules.sh || exit 1

if [[ "$#" != 3 ]]; then
	echo "Naudojimas ./skaiciukle.sh <sum|subtract|multiply|divide> <skaicius1> <skaicius 2> "
	exit 2
fi

veiksmas=$1
shift

case "$veiksmas" in
	sum) sum "$1" "$2" ;;
	subtract) subtract "$1" "$2" ;;
	multiply) multiply "$1" "$2" ;;
	divide) divide "$1" "$2" ;;
	*) echo "Naudojimas: ./skaickuokle.sh <sum|subtract|multiply|divide> <skaicius1> <skaicius2> "
		exit 2
		;;
esac
