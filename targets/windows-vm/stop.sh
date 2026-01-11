#!/bin/bash
# Stop Windows Build Environment
CONTAINER_NAME="windows-build"

if docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Stopping Windows build environment..."
    docker stop "$CONTAINER_NAME"
    echo "Stopped. Container preserved for quick restart."
    echo "To delete entirely: docker rm $CONTAINER_NAME"
else
    echo "Windows build environment not running"
fi
