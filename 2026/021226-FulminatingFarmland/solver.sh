#!/bin/bash
clear

declare -A wps=(["r"]=0 ["o"]=1 ["y"]=2 ["g"]=3 ["b"]=4 ["v"]=5)

delay=1

previous="r"
current=$previous

echo "Robot starting state..."
echo  "$current - ${wps[$current]}"

function computeDistance(){
    local curr=$1
    local dest=$2
    local diff=$(("${wps[$dest]}" - "${wps[$curr]}" ))
    echo "$diff"
}


while read -r -N 1 char ;do
    echo -ne "\rNext Move -> $char ---- Updating costs\n"
    stepDist=$(computeDistance $current $char)

    if [[ $stepDist -lt 0 ]]; then 
        ((stepDist+=6))
    fi
    echo "${wps[$current]} -> ${wps[$char]}: $stepDist"
    #echo "$(computeDistance r g)"
    #echo "$(computeDistance g o)"
    #echo "$(computeDistance v r)"

    previous=$current
    current=$char

    sleep $delay
done < input.txt
