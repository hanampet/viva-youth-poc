#!/bin/bash
cd "$(dirname "$0")"
setsid nohup npm run dev > /dev/null 2>&1 < /dev/null &
echo $! > .pid
echo "Started (PID: $!)"
