# Shellhacked_Toy_RSA_Demo
These little scripts provide a command line suite for generating a toy public/private key pair, encrypting/decrypting text files with it, and (inefficiently) brute-force cracking a (toy) public key.  

The interactive Python function **makepubkey.py** was adapted from a version provided to me by Cedric  Andriantarijaka.
In Cedric's words - this whole thing could've been done in Python!  Indeed Python can has arbitrary precision arithmetic.
However, one main goal of this project was to practice/demonstrate using shell script to lace together results and
steps using different types of dedicated computational software.  The other main goal was to facilitate demonstrating
this application of underlying number theory that I used to cover in my discrete math class.

This project grew out of the fact that my primary comfort-zone of Octave couldn't handle the exponentiation and mod'ing
without any roundoff for even quite modest sized primes used to generate an RSA key pair.  

The little utility *calc* found at least in the Mint and Trisquel repositories served nicely to handle those large 
exponents (for modestly large toy-sized primes used to generate the key).   

For a detailed description of the role and use of each individual script see the README.txt.  

Note that the encryption is performed by exponentiating and mod'ing individual characters, 
as numerically represented by their ASCII values.  I'm sure this is rather different from
how it's practically applied.
