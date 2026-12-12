#!/usr/bin/calc -q -s -f
global n,i,p;
n=argv();
for(i=3;i<n;i++){
	p=mod(eval(argv(i))^eval(argv(2)),eval(argv(1)));
print p;
}
