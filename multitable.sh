#!/bin/bash
#weiyouzhen
#20236738

if [ "$#" -ne 2 ]; then
	echo "invaild input"
	exit 1
fi

rows="$1"
cols="$2"

if ! [[ "$rows" =~ ^-?[0-9]+$ && "$cols" =~ ^-?[0-9]+$ ]]; then
	echo "invalid input"
	exit 1
fi
if [ "$rows" -le 0 ] || [ "$cols" -le 0 ]; then
	echo "input must be greater than 0"
	exit 1
fi
for((i=1; i<=rows; i++)); do
	for(( j=1 ; j <=cols ; j++)); do
		result=$((i*j))
		printf "%d*%d=%-4d" "$i" "$j" "$result"
	done
	echo
done
