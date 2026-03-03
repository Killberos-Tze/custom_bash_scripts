#!/bin/bash

#trap ctrl_c INT

#ctrl_c () {
#    echo " "
#    echo "Ctrl + C happened"
#    exit 0
#}


#while true
#do
#  :
#done

dirs=("afm_profile" "UV_Vis_RT" "DataLogger" "NewSurfaceApps" "Teaching_lab/IV_measurement" "TMM_package" "WebCam")

submodules=("submodules")

for project in ${dirs[@]}
do
#echo $project
	for module in ${submodules[@]}
	do
		if [ -d "/home/tze/Documents/Programming/python/$project/$module" ];then
			cd /home/tze/Documents/Programming/python/$project/$module
			git pull origin main
		fi
	done
done
cd
