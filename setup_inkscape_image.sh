#!/bin/bash

#for inkscape appimage
#sudo apt install libxapp-gtk3-module
#this doesn't work but keep it here for now

if [ "$#" -lt 1 ]; then
    echo "You need to provide the full path to the Appimage!"
    exit 1
fi

ABSOLUTE_PATH="$(cd "$(dirname "$1")" && pwd)"
File_name="${1#$ABSOLUTE_PATH/}" 
cd $ABSOLUTE_PATH
./$File_name --appimage-extract


text="[Desktop Entry]
Version=1.0
Type=Application
Name=Inkscape
Comment=
Exec=$HOME/.local/bin/myinkscape.sh
Icon=$HOME/Apps/squashfs-root/org.inkscape.Inkscape.png
Path=
Terminal=false
StartupNotify=false"

shtext='#!/bin/bash

'$HOME'/Apps/squashfs-root/AppRun $@
'
if [[ ! -f $HOME/Desktop/inkscape.desktop	]] ; then
	touch $HOME/Desktop/inkscape.desktop
	bash -c "echo '$text' >> $HOME/Desktop/inkscape.desktop"
	chmod +x $HOME/Desktop/inkscape.desktop
fi

if [[ ! -f $HOME/.local/bin/myinkscape.sh ]] ; then
	touch $HOME/.local/bin/myinkscape.sh
	bash -c "echo '$shtext' >> $HOME/.local/bin/myinkscape.sh"
	chmod +x $HOME/.local/bin/myinkscape.sh
fi
