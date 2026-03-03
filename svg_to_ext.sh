#!/bin/bash

if [[ ! -f $HOME/.local/bin/myinkscape.sh ]] ; then
	echo "You need to conduct setup inkscape image first!"
	exit 1
fi

if [ "$#" -lt 1 ]; then
    echo "You need to provide the path to a folder!"
    exit 1
fi

FILES=${1%"/"}/*.svg

declare -a myarray
for file in $FILES
do
  if [[ $file != *"/*.svg" ]]; then
    myarray+=($file)
  fi
done

if [ ${#myarray[@]} -eq 0 ];then
  echo "Exiting. There are no svg flies in ${1} folder!"
  exit 1
fi


echo "Provide extension:"
read extension


for file in ${myarray[@]}
do
	var="-C --export-type=$extension --export-filename=${file%".svg"}.$extension $file"
  	myinkscape.sh $var
done
