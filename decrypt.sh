#!/bin/bash
## FILENAME: decrypt.sh
## w/inputs use example: ./decrypt.sh ciphertextfile privkeyfile recoveredplaintextfile
## w/o inputs the assumed filenames are ciphertext.txt privatekey.txt text.txt
##     (Note- the default output name text.txt comes from the default in totext.sh)
if [ -n "$2" ]; then
cat $2 > data.txt; else
cat privatekey.txt > data.txt;
fi
if [ -n "$2" ]; then
cat $1 >> data.txt; else
cat ciphertext.txt >> data.txt;
fi
echo $(./rsaexp.sh $(< data.txt))>>decipheredascii.txt;
if [ -n "$3" ]; then
cat decipheredascii.txt | ./totext.sh $3; else
cat decipheredascii.txt | ./totext.sh
fi
rm data.txt
rm decipheredascii.txt
