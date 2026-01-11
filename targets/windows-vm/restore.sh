#!/bin/bash
# Restore Windows Build Environment from snapshot
set -e

CONTAINER_NAME="windows-build"
SNAPSHOT_NAME="${1:-windows-build-clean}"
SYNC_DIR="$(dirname "$0")/sync"

# Check snapshot exists
if ! docker images --format '{{.Repository}}' | grep -q "^${SNAPSHOT_NAME}$"; then
    echo "Error: Snapshot '$SNAPSHOT_NAME' not found"
    echo "Available snapshots:"
    docker images --filter "reference=windows-build-*" --format "  {{.Repository}} ({{.Size}})"
    exit 1
fi

# Remove existing container
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Removing existing container..."
    docker rm -f "$CONTAINER_NAME"
fi

echo "Restoring from snapshot: $SNAPSHOT_NAME"
docker run -d \
    --name "$CONTAINER_NAME" \
    --device=/dev/kvm \
    -p 8006:8006 \
    -v "$SYNC_DIR:/shared" \
    "$SNAPSHOT_NAME"

echo "Restored. Access at: http://localhost:8006"
