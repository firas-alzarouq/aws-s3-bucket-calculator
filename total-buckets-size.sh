#!/bin/bash
s3-bucket-size(){
for bucket in $(cat s3-buckets.txt);do 
aws s3 ls s3://$bucket --recursive --summarize|grep -A3 "Total Size"|cut -d ":" -f2 |numfmt --to=iec >> bucket-size-1by1.txt;

done 
}

if [ -f s3-buckets.txt ];then
     s3-bucket-size
else 
    aws s3 ls |cut -d " " -f3 > s3-buckets.txt
    s3-bucket-size
fi

sed -i 's/^[ \t]*//' bucket-size-1by1.txt > bucket-size-1by1-no-spaces.txt

awk '{
  v=$1+0
  u=substr($1,length($1),1)
  if (u=="K") v/=1024*1024
  else if (u=="M") v/=1024
  else if (u=="T") v*=1024
  s+=v
} END {printf "%.2f GB\n", s}' bucket-size-1by1-no-spaces.txt  


