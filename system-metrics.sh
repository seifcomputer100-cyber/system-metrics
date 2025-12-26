#!/bin/bash

while true
do
  clear
  echo "========== System Metrics (Live) =========="
  date
  echo "-------------------------------------------"

  # CPU Usage
  echo "CPU Usage:"
  top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8 "%"}'
  echo

  # CPU Temperature
  echo "CPU Temperature:"
  TEMP=$(sensors 2>/dev/null | grep -i 'core\|cpu\|tctl\|temp' | head -n 1)
  if [ -n "$TEMP" ]; then
    echo "$TEMP"
  elif [ -f /sys/class/thermal/thermal_zone0/temp ]; then
    RAW_TEMP=$(cat /sys/class/thermal/thermal_zone0/temp)
    echo "$((RAW_TEMP / 1000)) °C"
  else
    echo "Not Available"
  fi
  echo

  # RAM Usage
  echo "RAM Usage:"
  free -h
  echo

  # Disk Usage
  echo "Disk Usage (/):"
  df -h /
  echo

  # GPU Status
  echo "GPU Status:"
  if command -v nvidia-smi &> /dev/null; then
    nvidia-smi --query-gpu=name,utilization.gpu,temperature.gpu \
    --format=csv,noheader,nounits | \
    awk -F',' '{print "Name:", $1 "\nUsage:", $2 "%\nTemperature:", $3 "°C"}'
  else
    echo "GPU Not Available"
  fi
  echo

  echo "Press Ctrl + C to exit"
  sleep 5
done
