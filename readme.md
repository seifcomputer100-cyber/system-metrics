# System Metrics Monitoring Tool

This project is a simple system monitoring tool built using Bash scripting on Ubuntu Linux.
It displays live system metrics such as CPU usage, memory usage, disk usage, system temperature, and GPU status.
The system updates automatically every 5 seconds and runs inside a Docker container.

## Technologies Used
- Ubuntu Linux
- Bash Script
- Docker

## Features
- CPU usage monitoring
- RAM and swap usage
- Disk usage
- System temperature
- GPU status (if available)
- Live update every 5 seconds

## Note
GPU information may not appear when running the project inside Docker because containers do not access the host GPU by default.

## How to Run
```bash
docker build -t system-metrics .
docker run --rm system-metrics
