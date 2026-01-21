#!/bin/bash

for i in *
	do

	# Get dimensions
	IFS=',' read iw ih <<< $(ffprobe -v error -select_streams v:0 \
	-show_entries stream=width,height -of csv=p=0 "$i")
	
	echo $ih
	echo $iw
	# Check if wider than 640 pixels
	if (( $iw > 640 )); then
		echo 'Portrait'
		ffmpeg -i "$i" -vf scale=640:-1 "small-${i%.*}.jpg" -n
	fi

done
