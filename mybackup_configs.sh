#!/bin/bash
. $(dirname $0)/server/settings.sh

if [ -d "/etc/apache2/conf-available" ] ; then
	cp /etc/apache2/conf-available/*.conf $gitdir/etc/apache2/conf-available/
fi

if [ -d "/etc/netplan" ] ; then
	cp /etc/netplan/*.yaml $gitdir/etc/netplan/
fi

if [ -d "/etc/ssh/sshd_config.d" ] ; then
	cp /etc/ssh/sshd_config.d/*.conf $gitdir/etc/ssh/sshd_config.d/
fi
