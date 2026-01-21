#! /bin/bash

for i in *; do ffmpeg -i "$i" -vf scale=160:128 -ac 1 -ar 22050 -c:a adpcm_ima_amv -r 10 -f amv -block_size 2205 -async 1 -sample_fmt s16 "${i%.*}.amv" -y; done
