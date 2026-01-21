#! /bin/sh

for i in *; do ffmpeg -i "$i" -vn -r 11025 -ac 1 "${i%.*}.ogg" -y; done
