#!/bin/bash
cd "$(dirname "$0")"
killed=0
if [ -f .pid ]; then
  pid=$(cat .pid)
  pgid=$(ps -o pgid= -p "$pid" 2>/dev/null | tr -d ' ')
  if [ -n "$pgid" ]; then
    kill -TERM -"$pgid" 2>/dev/null && killed=1
  fi
  rm -f .pid
fi

# Sweep any leftover vite/esbuild processes from this project directory
pkill -f "$(pwd)/node_modules/.bin/vite" 2>/dev/null && killed=1
pkill -f "$(pwd)/node_modules/@esbuild" 2>/dev/null && killed=1

if [ "$killed" = "1" ]; then
  echo "Stopped"
else
  echo "Not running"
fi
