#!/bin/bash
## FILENAME: break.sh
##  This is a demo script that will print out the results of cracking the public key and
##   applying the recovered private key to decrypt the provided ciphertext. Only the recovered
##   plaintext is saved.  To save the private key and rsacrack full report, use rsacrack.sh directly.
## Use example: ./break.sh ciphertextfile publickeyfile recoveredplaintextfile
## w/o inputs assumed filenames are ciphertext.txt publickey.txt text.txt
if [ -n "$2" ]; then
./rsacrack.sh $2; else
./rsacrack.sh;
fi
cat privatekey.txt > data.txt;
if [ -n "$1" ]; then
cat $1 >> data.txt; else
cat ciphertext.txt >> data.txt;
fi
echo $(./rsaexp.sh $(< data.txt))>>decipheredascii.txt;
if [ -n "$3" ]; then
cat decipheredascii.txt | ./totext.sh $3; else
cat decipheredascii.txt | ./totext.sh
fi
echo ""
echo "Receiving encrypted string:"
echo ""
if [ -n "$1" ]; then
cat $1; else
cat ciphertext.txt
fi
echo ""
if [ -n "$2" ]; then
echo -n "The given public key pair m=$(cut -d ' ' -f 1 $2) and r=$(cut -d ' ' -f 2 $2)"; else
echo -n "The given public key pair m=$(cut -d ' ' -f 1 publickey.txt) and r=$(cut -d ' ' -f 2 publickey.txt)"
fi
echo " has been successfully CRACKED!"
echo ""
echo -n "The prime factors are ($(head -2 fullkey.txt | tail -1)) "
echo "and the decryption exponent is s=$(head -3 fullkey.txt | tail -1 | cut -d ',' -f 2)."
echo ""
if [ -n "$3" ]; then
echo "The recovered plain text is:  $(cat $3)"; else
echo "The recovered plain text is:  $(cat text.txt)"
fi
echo ""

rm data.txt
rm privatekey.txt
rm fullkey.txt
rm decipheredascii.txt
