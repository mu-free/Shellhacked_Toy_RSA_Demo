#!/usr/bin/octave -qfW
## FILENAME: rsacrack.sh
## w/o inputs: looks for publickkey.txt containing m r, cracks it, and then
##       writes m s to privatekey.txt and a full debrief to fullkey.txt
## w/ inputs: ./rsacrack.sh pubkeyfilename privkeyfilename fullkeyfilename

numinputs=size(argv,1);
if numinputs>0
publickey=dlmread(argv{1},' ');
else
publickey=dlmread("publickey.txt",' ');
end

m=publickey(1);
r=publickey(2);

##Here we're going to just divide m by every integer from 2 through sqrt(m) to find a factor
##Obviously this only works if m can be held as a double without any truncation, and we'd need to adapt this step to calc for larger m
tic()
q=m./(2:floor(sqrt(m)));
pm=find(q==floor(q));
factors=[pm+1,q(pm)];
factortime=toc();

##Here we're going to use the Euclidean Algorithm to find s, the multiplicative inverse of r modulo l
##This will work because r was chosen to be relatively prime to l, meaning in other words gcd(r,l)=1,
## so the euclidean algorithm will terminate after a final nonzero remainder of 1, and the coefficients
## may be reconstituted to give 1 as a combination sr+tl=1, which means sr=1 mod l 
tic()
l=lcm(pm,factors(2)-1);

dvd=l;
dvs=r;
q=floor(dvd/dvs);
rm=mod(dvd,dvs);
told=0;
tcur=1;
sold=1;
scur=-q;

if rm==1
snew=scur;
else
while rm > 1
dvd=dvs;
dvs=rm;
q=floor(dvd/dvs);
rm=mod(dvd,dvs);
tnew=told-q*tcur;
told=tcur;
tcur=tnew;
snew=sold-q*scur;
sold=scur;
scur=snew;
end
end

if snew<0
s=l+snew;
else
s=snew;
end
sfindtime=toc();

if numinputs>1
dlmwrite(argv{2},[m,s],' ');
else
dlmwrite("privatekey.txt",[m,s],' ');
end

if numinputs>2
csvwrite(argv{3},[0,m;factors;r,s;factortime,sfindtime]);
else
csvwrite("fullkey.txt",[0,m;factors;r,s;factortime,sfindtime]);
end

