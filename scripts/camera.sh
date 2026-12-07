#!/usr/bin/env bash

set -x

# v4l2-ctl -d /dev/video0 -c auto_exposure=1
# v4l2-ctl -d /dev/video0 -c exposure_time_absolute=100

mpv --profile=low-latency --untimed av://v4l2:/dev/video0 &>/dev/null &
