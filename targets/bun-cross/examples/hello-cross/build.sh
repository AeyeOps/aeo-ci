#!/bin/bash
# Build hello-cross for multiple platforms
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

mkdir -p dist

echo "Building for Linux x64..."
bun build --compile --target=bun-linux-x64 main.ts --outfile dist/hello-linux-x64

echo "Building for Linux ARM64..."
bun build --compile --target=bun-linux-arm64 main.ts --outfile dist/hello-linux-arm64

echo "Building for Windows x64..."
bun build --compile --target=bun-windows-x64 main.ts --outfile dist/hello-windows-x64.exe

echo "Building for macOS x64..."
bun build --compile --target=bun-darwin-x64 main.ts --outfile dist/hello-darwin-x64

echo "Building for macOS ARM64..."
bun build --compile --target=bun-darwin-arm64 main.ts --outfile dist/hello-darwin-arm64

echo ""
echo "Build complete:"
ls -lh dist/
