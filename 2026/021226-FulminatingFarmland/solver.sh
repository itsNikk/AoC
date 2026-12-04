#!/bin/bash
clear

wps=(R O Y G B V)

currentPos=${wps[0]}

delay=2

function computeDistance() {
    local dist=0
    local currentPos=$1
    local dest=$2
    echo "$currentPos -> $dest"

    for wp in ${wps[@]}; do
        if [[  ]]
    done
}



echo "Robot starting state..."
echo ${wps[@]} - $currentPos
echo

while read -r -N 1 char ;do
    echo -ne "\rNext Move -> $char ---- Updating costs\n"
    echo $(computeDistance $currentPos $char)
    sleep $delay
done < input.txt
