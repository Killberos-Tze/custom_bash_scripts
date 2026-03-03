#!/bin/bash
. $(dirname $0)/server/settings.sh
for f in $gitdir/backup/{passwd,group,shadow,gshadow,fstab}.bak; do
   var=$f
   var=${var#$gitdir/backup/}
   var=${var%.bak}
   sudo bash -c "cat $f >>/etc/$var";
done
