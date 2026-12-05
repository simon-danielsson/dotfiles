#!/usr/bin/env bash

div="" # │

datetime=$(date "+%F %H:%M")

disk=$(df -h / | awk 'NR==2 {print $4}')

cpu=$(top -bn2 -d 0.3 | awk '/Cpu\(s\)/ {usage=100-$8} END {printf "%3.0f%%", usage}')

ram=$(free | awk '/Mem:/ {printf "%3.0f%%", ($2-$7)/$2*100}')

echo " $cpu $div  $ram $div   $disk $div $datetime "
