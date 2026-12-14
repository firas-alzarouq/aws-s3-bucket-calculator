#!/bin/bash
s3-bucket-size(){
: > bucket-size-1by1.txt # clear old results on every run
for bucket in $(cat s3-buckets.txt);do 
aws s3 ls s3://$bucket --recursive --summarize|grep "Total Size"|cut -d ":" -f2 >> bucket-size-1by1.txt;

done 
}

if [ -f s3-buckets.txt ];then
     s3-bucket-size
else 
    aws s3 ls |cut -d " " -f3 > s3-buckets.txt
    s3-bucket-size
fi

sed -i 's/^[ \t]*//' bucket-size-1by1.txt

awk '{
  v=$1+0
  u=substr($1,length($1),1)
  if      (u=="K") v/=1024*1024
  else if (u=="M") v/=1024
  else if (u=="G") v=v
  else if (u=="T") v*=1024
  else if (u=="P") v*=1024*1024
  else             v/=1024*1024*1024   # no letter = plain bytes
  s+=v
} END {printf "%.2f GB\n", s}' bucket-size-1by1.txt
