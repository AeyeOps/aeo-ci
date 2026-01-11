#!/bin/bash
# Start Windows Build Environment (dockurr/windows in Docker)
set -e

CONTAINER_NAME="windows-build"
SYNC_DIR="$(dirname "$0")/sync"

# Check if already running
if docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Windows build environment already running"
    echo "Access at: http://localhost:8006"
    exit 0
fi

# Check if container exists but stopped
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Starting existing container..."
    docker start "$CONTAINER_NAME"
else
    echo "Creating new Windows build environment..."
    docker run -d \
        --name "$CONTAINER_NAME" \
        --device=/dev/kvm \
        -p 8006:8006 \
        -v "$SYNC_DIR:/shared" \
        -e VERSION="win11" \
        -e RAM_SIZE="8G" \
        -e CPU_CORES="4" \
        dockurr/windows
fi

echo "Windows build environment starting..."
echo "Access at: http://localhost:8006"
echo "Shared folder: $SYNC_DIR -> \\\\shared in VM"
