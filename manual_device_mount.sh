#!/bin/bash
#if no input arguments
if [ "$#" -eq 0 ]; then
    exit 1
fi

SAU="$(whoami)"
devsd=()
drivename=()

for var in "$@"
do
    read -ra my_array <<< $(lsblk -fs | grep "$var")
    devsd+=(${my_array[0]})
    drivename+=(${my_array[3]})
done

if [ ${#devsd[@]} -eq 0 ]; then
   echo "Please mount "$var" first!"
   echo ""
   exit 1
else
  for i in "${!devsd[@]}"
  do
    sudo mkdir -p "/media/"$SAU"/"${drivename[${i}]}
    sudo mount "/dev/"${devsd[${i}]} "/media/"$SAU"/"${drivename[${i}]}
    echo ${drivename[${i}]}" is mounted."
  done
fi
