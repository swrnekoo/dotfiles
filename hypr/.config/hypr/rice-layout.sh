#!/usr/bin/env bash

pkill -f "rice-pipes|rice-fetch|rice-aqua|rice-matrix"
sleep 0.2

kitty --class rice-pipes  -o remember_window_size=no -e pipes.sh -c 2 -c 7 -c 6 &
sleep 0.15
kitty --class rice-fetch -o font_size=10  -o remember_window_size=no -o cursor=#000000 -e bash -c "fastfetch; tail -f /dev/null" &
sleep 0.15
kitty --class rice-aqua   -o remember_window_size=no -e asciiquarium &
sleep 0.15
kitty --class rice-matrix -o remember_window_size=no -e cmatrix -C cyan &
