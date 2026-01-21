#!/bin/bash

for i in *
	do

	# Get dimensions
	IFS=',' read iw ih <<< $(ffprobe -v error -select_streams v:0 \
	-show_entries stream=width,height -of csv=p=0 "$i")
	
	echo $ih
	echo $iw
	# Check if portrait
	if (( $ih < $iw )); then
		echo 'Portrait'
		ffmpeg -i "$i" -vf "transpose=1,scale=128:160" -pix_fmt yuv420p "_${i%.*}.jpg"
	else
		echo 'landscape'
		ffmpeg -i "$i" -vf "scale=128:160" -pix_fmt yuv420p "_${i%.*}.jpg"
	fi

done
