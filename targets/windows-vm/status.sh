#!/bin/bash
# Check Windows Build Environment status
CONTAINER_NAME="windows-build"

if docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Status: RUNNING"
    echo "Access: http://localhost:8006"
    docker ps --filter "name=$CONTAINER_NAME" --format "table {{.Status}}\t{{.Ports}}"
elif docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Status: STOPPED (container exists, run start.sh to resume)"
else
    echo "Status: NOT CREATED (run start.sh for first-time setup)"
fi
