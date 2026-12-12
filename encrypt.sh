#!/bin/bash
## FILENAME: encrypt.sh
## w/ inputs use example: ./encrypt.sh messagefile pubkeyfile ciphertextoutputfile
## w/o inputs the assumed filenames are plaintext.txt publickey.txt ciphertext.txt
if [ -n "$1" ]; then
cat $1 | ./toascii.sh; else
cat plaintext.txt | ./toascii.sh
fi
if [ -n "$2" ]; then
cat $2 > data.txt; else
cat publickey.txt > data.txt
fi
cat asciitext.txt >> data.txt
echo $(./rsaexp.sh $(<data.txt))>ciphertext.txt
if [ -n "$3" ]; then
mv ciphertext.txt $3
fi
rm data.txt
rm asciitext.txt
