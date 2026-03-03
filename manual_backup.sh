#!/bin/bash

. $(dirname $0)/server/settings.sh

SAU="$(whoami)"

declare -A myArray
myArray[myexit]='Exit script'
myArray[backup]='Backup to the internal drive'
myArray[restore]='Restore from the internal drive'
myArray[external_backup]='Backup to the external drive'
myArray[external_restore]='Restore from the external drive'
#making an index list
declare -a myIndex
myIndex=('myexit' 'backup' 'restore')
myIndex+=('external_backup')
myIndex+=('external_restore')

re='^[0-9]+$'


while true
do
  echo "Pick action to exectue:"
  for (( index = 1; index <${#myIndex[@]}; index++ ))
  do
    echo "(${index}) ${myArray[${myIndex[${index}]}]}"
  done
  echo "(0) ${myArray[${myIndex[0]}]}"

  read choice
  if  [[ ! $choice =~ $re ]] || [ $choice -lt 0 ] || [ $choice -gt ${#myIndex[@]} ] ; then
    break
  fi

  if [ ${myIndex[${choice}]} = "myexit" ];then
    break
  fi

  if [ ${myIndex[${choice}]} = "backup" ];then
    if [ -f "/var/log/${server}_server_backup.log" ];then
        echo $(grep 'MANUAL\|AUTOMATIC' /var/log/${server}_server_backup.log | tail -1)
    else
        echo "This is the first backup of the data!"
    fi
    echo "Do you want to proceed? (y/n)"
    read answer
	if [ $answer = "y" ];then
        if [ ! -f "/var/log/${server}_server_backup.log" ];then
            sudo touch /var/log/${server}_server_backup.log
        fi
	    sudo rsync -aAXvu --delete /home/server/ /home/backup/
	    if [ "$?" -eq "0" ]; then
            sudo bash -c "echo 'MANUAL backup conducted on $(date)' >> /var/log/${server}_server_backup.log"
            echo ''
            echo 'Backup succesfully completed!'
        fi
    else
        echo ''
        echo 'Aborted!'
    fi
    echo ''
  fi

  if [ ${myIndex[${choice}]} = "external_backup" ];then
    if [ -f "/var/log/${server}_server_backup.log" ];then
        echo $(grep 'EXTERNAL' /var/log/${server}_server_backup.log | tail -1)
    else
        echo "This is the first backup of the data!"
    fi
    echo "Do you want to proceed? (y/n)"
    read answer
    if [ $answer = "y" ];then
        bash $(dirname $0)/manual_device_mount.sh "$dev"
        if [  "$?" -ne "0"  ];then
            continue
        fi
	    sudo rsync -aAXvu --delete /home/server/ /media/$SAU/$dev/
	    if [ "$?" -eq "0" ]; then
            if [ ! -f "/var/log/${server}_server_backup.log" ];then
                sudo touch /var/log/${server}_server_backup.log
            fi
            sudo bash -c "echo 'EXTERNAL backup conducted on $(date)' >> /var/log/${server}_server_backup.log"
            echo ''
            echo 'Backup succesfully completed!'
        fi
        bash $(dirname $0)/manual_device_umount.sh "$dev"
    else
        echo ''
        echo 'Aborted!'
    fi
    echo ''
  fi

  if [ ${myIndex[${choice}]} = "restore" ];then
    if [ -f "/var/log/${server}_server_backup.log" ];then
        echo $(grep 'MANUAL\|AUTOMATIC' /var/log/${server}_server_backup.log | tail -1)
    else
        echo "There is no log entry about previous backups!"
    fi
    echo "Do you want to proceed? (y/n)"
    read answer
    if [ $answer = "y" ];then
      sudo rsync -aAXvu /home/backup/ /home/server/
      if [ "$?" -eq "0" ]; then
        if [ ! -f "/var/log/${server}_server_backup.log" ];then
            sudo touch /var/log/${server}_server_backup.log
        fi
        sudo bash -c "echo 'Server INTERNALLY restored on $(date)' >> /var/log/${server}_server_backup.log"
        echo ''
        echo 'Server succesfully restored!'
      fi
    else
      echo ''
      echo 'Aborted!'
    fi
    echo ''
  fi

  if [ ${myIndex[${choice}]} = "external_restore" ];then
    if [ -f "/var/log/${server}_server_backup.log" ];then
        echo $(grep 'EXTERNAL' /var/log/${server}_server_backup.log | tail -1)
    else
        echo "There is no log entry about previous backups!"
    fi
    echo "Do you want to proceed? (y/n)"
    read answer
    if [ $answer = "y" ];then
        bash $(dirname $0)/manual_device_mount.sh "$dev"
        if [  "$?" -ne "0"  ];then
            continue
        fi
        sudo rsync -aAXvu /media/$SAU/$dev/ /home/server/
        if [ "$?" -eq "0" ]; then
            if [ ! -f "/var/log/${server}_server_backup.log" ];then
                sudo touch /var/log/${server}_server_backup.log
            fi
            sudo bash -c "echo 'Server EXTERNALLY restored on $(date)' >> /var/log/${server}_server_backup.log"
            echo ''
            echo 'Server succesfully restored!'
        fi
        bash $(dirname $0)/manual_device_umount.sh "$dev"
    else
        echo ''
        echo 'Aborted!'
    fi
    echo ''
  fi

done
