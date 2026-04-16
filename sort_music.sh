#! /usr/bin/bash
#READ METADATA OF THE MUSIC FILE
#ORGANIZE IT IN A FELLOW PATH BASED ON THE METADATA

#REQUIRES MEDIAINFO IN ORDER TO WORK PROPERLY
#Uses the inform flag in order to grab specific metadata
#It will usually be using the general category

TITLE=`mediainfo --Inform="General;%Title%" $@`
ALBUM=`mediainfo --Inform="General;%Artist%" $@`
ARTIST=`mediainfo --Inform="General;%Album%" $@`
MUSICPATH=~/"Music/Music Library"
if mv $@ "$MUSICPATH"; then
	echo Moved $@ to "$MUSICPATH"
else
	echo Error occured
fi


