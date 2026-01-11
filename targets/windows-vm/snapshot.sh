#!/bin/bash
# Snapshot Windows Build Environment for quick resets
set -e

CONTAINER_NAME="windows-build"
SNAPSHOT_NAME="${1:-windows-build-clean}"

if ! docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Error: Container '$CONTAINER_NAME' does not exist"
    exit 1
fi

# Stop container before committing (cleaner snapshot)
RUNNING=false
if docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    RUNNING=true
    echo "Stopping container for clean snapshot..."
    docker stop "$CONTAINER_NAME"
fi

echo "Creating snapshot: $SNAPSHOT_NAME"
docker commit "$CONTAINER_NAME" "$SNAPSHOT_NAME"

if [ "$RUNNING" = true ]; then
    echo "Restarting container..."
    docker start "$CONTAINER_NAME"
fi

echo "Snapshot created: $SNAPSHOT_NAME"
echo "To restore: docker rm $CONTAINER_NAME && docker run -d --name $CONTAINER_NAME ... $SNAPSHOT_NAME"
