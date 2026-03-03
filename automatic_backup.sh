#!/bin/bash
#sudo crontab -e
#0 21 1-31/2 * * /home/tzeserver/.local/bin/automatic_backup.sh
#0 1 * * * /sbin/shutdown now

. $(dirname $0)/server/settings.sh

rsync -aAXu --delete "/home/server/" "/home/backup/"
if [ ! -f /var/log/"$server"_server_backup.log ]; then
    touch /var/log/"$server"_server_backup.log
fi
echo "AUTOMATIC backup conducted on $(date)" >> /var/log/"$server"_server_backup.log #append
