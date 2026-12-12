#!/bin/bash
## FILENAME: toascii.sh
## Use example: cat textfile | ./toascii.sh outputfilename
read input_string
declare -a ascii_string
for ((ii=0; ii<${#input_string}; ii++)); do
	character="${input_string:ii:1}"
	asciival=$(printf %d "'$character")
	ascii_string+=($asciival)
done
if [ -n "$1" ]; then
echo ${ascii_string[@]} > $1; else
echo ${ascii_string[@]} > asciitext.txt;
fi
