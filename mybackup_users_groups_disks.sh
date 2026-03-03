#!/bin/bash
. $(dirname $0)/server/settings.sh
sudo awk '/(server|backup)/' /etc/fstab > /home/$USER/$gitdir/backup/fstab.bak;
for f in /etc/{passwd,group}; do sudo awk -F: '$3>="1001" && $1!="nogroup" && $1!="nobody"' $f |sort -nt: -k3 > $gitdir/backup/${f#/etc/}.bak; done
#ID_min=1001
#ID_max=2001
#for f in /etc/{passwd,group}; do awk -F: -vMIN=$ID_min -vMAX=$ID_max '$3>=MIN && $3<=MAX && $1!="nogroup" && $1!="nobody"' $f |sort -nt: -k3 > /home/$USER/$gitdir/backup/${f#/etc/}.bak; done
while read line; do sudo grep -w "^${line%%:*}" /etc/shadow; done <$gitdir/backup/passwd.bak >$gitdir/backup/shadow.bak
while read line; do sudo grep -w "^${line%%:*}" /etc/gshadow; done <$gitdir/backup/group.bak >$gitdir/backup/gshadow.bak
