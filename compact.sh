#!/bin/sh
# Convert finished WAVs to FLAC; skip anything modified in the last 60 min (job may be running)
find /data/songs -name '*.wav' -mmin +60 | while read -r w; do
  f="${w%.wav}.flac"
  ffmpeg -nostdin -y -hide_banner -loglevel error -i "$w" -c:a flac "$f" && [ -s "$f" ] && rm "$w" && echo "ok $w"
done
