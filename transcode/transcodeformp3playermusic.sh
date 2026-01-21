#! /bin/bash

for i in *; do ffmpeg -i "$i" -vn "${i%.*}.ogg" -y; done
