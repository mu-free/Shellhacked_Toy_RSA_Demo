*** Software dependencies:

These shell scripts use the bash, octave, and calc,
assuming they are installed in 
/bin/bash, /usr/bin/octave, and /usr/bin/calc.

Replacing bash with sh or zsh should work fine, if you have one of those shells.

To install octave and calc in any Debian distribution (Ubuntu, Mint), 
provided you are connected to the internet and have a repository assigned,
the following commands should suffice:
 sudo apt install calc  
and 
 sudo apt install octave


*** Summary of usage: 

A user can 
` Generate a public key for a toy RSA encryption with an interactive dialogue, 
` Use a public key (m,r) to encrypt the contents of a text file,
` Crack a given public key (m,r) to recover the prime factors of the modulus m and then the decryption exponent s,
` Use a cracked (or otherwise known) private key (m,s) to decrypt a given ciphertext file

We're using a system where each individual character is encrypted, using its ASCII code as a numerical representation
for applying the encryption exponent and modulus.  In the future, it might be nice to change this to byte blocks or
some more fundamental way of parsing the message (closer to how it's done in reality?).

This all works fine for primes on the order of 10^3 or so, but we don't know how large of primes p,q for the modulus m=p*q it would work for.
For large enough exponents r or s, calc will crash out (somewhere between 10^4 and 10^5 this seems to start happening).


*** Scripts:

Python3 -  makepubkey.py (adapted from Cedric Antariajaka, UP Computer Science and Math, 2021)
Shell Octave scripts - rsacrack.sh
Shell Calc script - rsaexp.sh 
Bash scripts - toascii.sh, totext.sh, encrypt.sh, decrypt.sh, break.sh 

*** Action of scripts:

` The Python-interpretable function makepubkey.py helps a user do just what the name says.
It can be executed by issuing the command
 python3 makepubkey.py
It calls up an interactive dialoge at the shell prompt to choose two primes p,q
and then an encryption exponent 'r' relatively prime to lcm(p-1,q-1).
Without going through the number theory to determine the prime factorization
of lcm(p-1,q-1), it is usually fairly easy to find a suitable choice of r by
trial and error, trying prime or nearly prime numbers.
Note that if r is very small, the decryption exponent s tends to be big,
so to have the best chance of being able to encrypt and decrypt freely
within your system try to choose r roughly on the scale of p,q themselves.
After p,q, and r are suitably chosen, the function ends and writes 
the following one-line results to publickey.txt: 
m r

` The script toascii.sh waits to read in a string, 
and then writes the ascii codes for the characters in the string 
to a desired filename, given as the command input.  (If no file name is input, asciitext.txt will be used.)  
It can take direct command line input 
 echo My Message! | ./toascii.sh outfilename
or have the contents of a text file piped in:
 cat file.txt | ./toascii.sh outfilename
It can be used independently, but its primary purpose is to be called on by encrypt.sh 
to turn the given plaintext message into ascii codes before encrypting.

` The script totext.sh mirrors the action of toascii.sh, but in reverse.
It waits to read an input string of integers in the range of ASCII codes,
separated by spaces, and then converts them all to ordinary characters and saves the result 
in decipheredtext.txt or a desired filename provided as the command input.
Although the internal details of parsing the message are different,
(picking out numbers a little tricker than individual characters)
the function is called in a way that is consistent with toascii.sh:
 echo 100 101 102 | ./totext.sh outfilename
or
 cat asciifilename | ./totext.sh outfilename
It can be called on independently, but its primary purpose is to be called on by decrypt.sh
to convert a decrypted message from ascii codes back into plain text characters.

` The script encrypt.sh looks for "plaintext.txt" and "publickey.txt" 
(or the input filenames containing those items).  
Provided it finds them, it uses toascii.sh to convert the contents of "plaintext.txt" 
character-wise to their ASCII codes (temporarily saved under the default name asciitext.txt),
and then assembles the public key (m r) and the ASCII text into the file data.txt to feed to rsaexp.sh.  
Finally, the output of rsaexp.sh is saved in "ciphertext.txt", or a supplied output filename.
The general call looks like this:
 ./encrypt.sh plaintextfile pubkeyfile ciphertextoutputfile
The inputs must be in that order, but any tail of them can be left off and the default names will be used.
The asciitext.txt and data.txt working files are deleted at the end, 
so only the final ciphertext file is left as output.

` The script decrypt.sh looks for "ciphertext.txt" and "privatekey.txt"
(or the input filenames containing those items).
Provided it finds them, it assembles the private key (m s) 
and the cipher text numeric values into data.txt to feed to rsaexp.sh.  
In this situation, the output of rsaexp.sh represents the ASCII codes of the deciphered message characters, 
and they are saved in decipheredascii.txt temporarily
to be converted by totext.sh back into ordinary deciphered text.
The final output / deciphered message is saved in "text.txt", or a supplied output filename.
The general call looks like this:
 ./decrypt.sh ciphertextfile privatekeyfile decipheredtextoutputfile
The inputs must be in that order, but any tail of them can be left off and the default names will be used.
The internal working files decipheredascii.txt and data.txt are deleted at the end,
so only the final recovered plaintext file is left as output.

` The script rsaexp.sh calls the arbitrary precision calculator package calc 
and takes a sequence of values as an input, which should be in the format 
m e a b c . . .
where m is the modulus and e is the exponent to apply to each character of the message a b c . . ..
The input may be given directly as command line input arguments:
 ./rsaexp.sh m e a b c ... 
or piped from a file "data.txt":
 ./rsaexp.sh $(<data.txt)).
It will return outputs a^e mod m , b^e mod m , c^e mod m . . .
which are printed to the terminal but may be echo'd and redirected to a file.
Note that rsaexp.sh can be used to encrypt or decrypt messages, depending on whether
the exponent e is taken to be 'r' or 's' in our RSA notation.
Although this script can be used independently to encrypt or decrypt short messages input directly at the 
terminal command prompt, it primary purpose is to be called on by encrypt.sh, decrypt.sh, and break.sh.

` The script rsacrack.sh calls Octave and needs an input filename whose file contains a single line
with the modulus m, a space, and the encryption exponent r for an RSA public key encryption system.
It "cracks" the public encryption key in two steps:
1.factor m into p*q by dumb brute force and then 
2.find an inverse s for r mod lcm(p-1,q-1) with an implementation of the Euclidean algorithm for obtaining greatest common divisors.
After finishing these computations, the script will write out two files:
--a one line file (2nd input name or default "privatekey.txt") containing the modulus m, a space, and the solved-for decryption exponent s
--a full-report file (3rd input name or "fullkey.txt") which shows four lines summarizing the cracking of the key:
   0,m  (the modulus from the public key)
   p,q (the two calculated prime factors of the modulus)
   r,s (the public encryption exponent r we started with and the solved-for private decryption exponent s)
   Tf,Ti (the time for factoring m and the time for finding s, the multiplicative inverse of r modulo l)
A general call to this script looks like this:
 ./rsacrack.sh pubkeyfile privkeyfile fullreportfile
Note that the pubkeyfile is the input, and the file must be present in the same directory.
The other two filenames will be written to the working directory after the public key is cracked.

` The script break.sh is for demonstration purposes: in a nutshell it simply combines the cracking 
and the decrpytion steps and displays the results in a stylized manner in the terminal.
The call is 
 ./break.sh ciphertextfile pubkeyfile
(or the defaults "ciphertext.txt" and "publickey.txt" are assumed if no filenames are input.)
First, rsacrack.sh is invoked to find s and output "privatekey.txt", and then
"privatekey.txt" and ciphertextfile are assembled to create the input file "data.txt" for rsaexp.sh.
The results of rsaexp.sh are then mapped from ascii codes back to text by totext.sh, just as in decrypt.sh.


*** Names of default text files:
NOTE - both asciitext.txt and decipheredascii.txt are automatically removed after their use by encrypt.sh, decrpyt.sh, and rsadc.sh.
If you want to see the ASCII codes used in the encryption or decryption process, you can run toascii.sh and/or totext.sh independently.

publickey.txt - Generated by makepubkey.py, after a command line dialogue where you provide two prime numbers "p" and "q"
		and a number "l" that is relatively prime to the least common multiple of p-1 and q-1
		The file just contains two numbers, the modulus "m"=p*q that is used for modding the exponentiated
		values during encryption and decryption, and the encryption exponent "r".
		It is looked for as an input for encrypt.sh and rsacrack.sh

plaintext.txt - Should be created or edited by the user to contain a message she wants to encrypt.
		Used by toascii.sh to create asciitext.txt.

asciitext.txt - the output of toascii.sh, used as input for rsaexp.sh when called by encrypt.sh, and deleted
		after completion of encrypt.sh and the creation of ciphertext.sh

ciphertext.txt - space separated integers "mod m", this constitutes the encrypted form of plaintext.txt.
		It is the output of rsaexp.sh encrypt.sh. It is searched for as part of the inputs for rsadc.sh.

fullkey.txt -	This is output by the octave script rsacrack.sh to summarize its computations.
		0,m  (m = the modulus from the public key)
		p,q (the two calculated prime factors of the modulus)
		r,s (the public encryption exponent r and the calculated decryption exponent s)
		time for factoring m, time for finding s

privatekey.txt - Should just contain one line: m s, representing a modulus and a private/decryption exponent.
		This is output by rsacrack.sh, and used by rsadc.sh, but also deleted after use by rsadc.sh.

data.txt  - 	Should contain one line: m e a b c . ., where m is a modulus, e an encryption exponent, and a b c . . 
		a sequence of numbers representing a message in ASCII or simply in numerical ciphertext

decipheredascii.txt - output of rsadc.sh, used as automatic input for totext.sh (consider changing that)

decipheredtext.txt - As it sounds, this is produced by running decipheredascii.txt through totext.sh


-srm 11/7/2023,10/21/2024,5/6/2026
 
**Latest ChangeLog - Everything is finally set up to allow user-specified filenames at every step!  
                     The inner workings, depending heavily and repetitively on the basic recipe:
                     if [ -n "$1 ]; then
			use $1 as the filename; else
			use "daultname.txt"
                     fi
		     may not be the most elegant, but it does allow all the components
		     to interact in a flexible way.  

                     Note-this package is partly intended to provide examples illustrating 
                          the slightly different input/output protocols for:
			 	ordinary shell scripts
               		 	headless Octave in a shell script
			 	headless Calc in a shell script
