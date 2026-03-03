#!/bin/bash
#if no input arguments
if [ "$#" -eq 0 ]; then
    exit 1
fi
SAU="$(whoami)"

for var in "$@"
do
   if grep -qs "/media/"$SAU"/"$var /proc/mounts;then
      sudo umount "/media/"$SAU"/"$var
      echo $var" is unmounted."
   fi
   if [ -d "/media/"$SAU"/"$var ];then
      sudo rmdir "/media/"$SAU"/"$var
   fi
done
