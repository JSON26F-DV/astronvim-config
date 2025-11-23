#!/bin/bash

while true; do
    inotifywait -e modify /etc/keyd/default.conf
    keyd reload
done
