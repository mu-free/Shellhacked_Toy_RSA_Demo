#!/bin/bash
## FILENAME: totext.sh
## Use example: cat asciitextfile | ./totext.sh outputfilename
declare -a plaintext
read input_string
echo $input_string > tmpasciitext.txt
length=$(wc -w tmpasciitext.txt | cut -d ' ' -f 1)
for (( ii=0; ii<$length; ii++ )); do
	asciichar=$(cut -d ' ' -f $((ii+1)) tmpasciitext.txt)
	plaintext+=$(printf "\x$(printf %x $asciichar)")
done
if [ -n "$1" ]; then
echo $plaintext > $1; else
echo $plaintext > text.txt;
fi
rm tmpasciitext.txt
