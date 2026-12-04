#!/bin/bash

product=1

while read freq id; do
product=$((product * id))
done < <(sort -n input.txt | uniq -c | sort -k1,1nr | head -3)

echo $product
