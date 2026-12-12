#!/usr/bin/python3 -q

# Cedric's RSA script
import math

def prime(num):
	if num < 2:
		return False
	for ii in range(2,int(math.sqrt(num))+1):
		if num % ii == 0:
			return False
	return True

def getp():
	p=int(input("Enter a prime: "))
	while True:
		if prime(int(p)):
			print("Thanks!")
			return (int(p))
		else:
			print("That is not a prime number.\n")
			p=input("Enter a prime: ")

def getr(l):
	r=int(input("Enter an encryption exponent: "))
	while True:
		if math.gcd(r,l)==1:
			print("Thanks!")
			return (int(r))
		else:
			print("That number is not relatively prime to",l)
			r=int(input("Enter an encryption exponent: "))


### MAIN SCRIPT
q=getp()
p=getp()
m=p*q
print("m=",m)
D=math.gcd(p-1,q-1)
l=int((p-1)*(q-1)/D)
print("l=",l)
r=getr(l)
print("r=",r,"will work")

with open('publickey.txt', 'w') as file:
    file.write("%s %s\n" %(m,r))
