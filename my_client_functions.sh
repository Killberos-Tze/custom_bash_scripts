#location of this file /home/$SAU/.local/bin/client

#mount functions conditional if settings aren't present
#file with username and password should be in .access/.ihtm or .access/.home
#https://unix.stackexchange.com/questions/413449/does-bash-provide-support-for-using-pointers
if [[ -f $(dirname "${BASH_SOURCE[0]}")/settings.sh ]];then
    . $(dirname "${BASH_SOURCE[0]}")/settings.sh
    mnt() {
    if [[ ! -d "/run/user/$UID/gvfs/sftp:host=${!1}" ]];then
     gio mount sftp://"${!1}" < $HOME/.access/."$1"
    fi
    }

    umnt() {
    if [[ -d "/run/user/$UID/gvfs/sftp:host=${!1}" ]];then
     gio mount -u sftp://"${!1}"
    fi
    }

    usermnt() {
    if [[ ! -d "/run/user/$UID/gvfs/sftp:host=${!1}" ]];then
     gio mount sftp://"${!1}"
    fi
    }
fi
