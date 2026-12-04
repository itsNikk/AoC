#!/bin/bash

wps=(R O Y G B V)

currentPos=${wps[0]}

echo "Robot starting state..."
echo ${wps[@]} - $currentPos

while read -r -N 1 char ;do
    echo -ne "/r$char"
    sleep 1
done < input.txt
