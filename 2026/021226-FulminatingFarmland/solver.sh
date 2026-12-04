#!/bin/bash
clear

if [ -z $1 ]; then
    file="input.txt"
else
    file="$1"
fi

declare -A wps=(["r"]=0 ["o"]=1 ["y"]=2 ["g"]=3 ["b"]=4 ["v"]=5)

delay=0

previous="r"
current=$previous

totalDist=0

echo "<: ......ROBOT PROGRAM: $file...... :>"

echo "Robot starting state..."
echo  "$current - ${wps[$current]}"
echo 

function computeDistance(){
    local curr=$1
    local dest=$2
    local diff=$(("${wps[$dest]}" - "${wps[$curr]}" ))
    echo "$diff"
}

round=1
while read -r -N 1 char ;do

    if [[ $char == $'\n' ]];then
        continue
    fi

    echo  "ROUND $round: ---- $current - ${wps[$current]} ----"
    echo -ne "\rNext Move -> $char ---- Updating costs\n"
    stepDist=$(computeDistance $current $char)

    if [[ $stepDist -lt 0 ]]; then 
        ((stepDist+=6))
    fi
    if [[ stepDist -eq 0 ]]; then
        stepDist=6
    fi

    ((totalDist+=stepDist))
    echo "${wps[$current]} -> ${wps[$char]}: $stepDist"
    echo $totalDist
    #echo "$(computeDistance r g)"
    #echo "$(computeDistance g o)"
    #echo "$(computeDistance v r)"

    previous=$current
    current=$char
    ((round++))
    sleep $delay
done < $file
