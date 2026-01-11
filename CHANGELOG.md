# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2025-01-10

### Added

- **windows-vm target**: Dockerized Windows 11 ARM VM using dockurr/windows
  - `start.sh`, `stop.sh`, `status.sh` for VM lifecycle management
  - `snapshot.sh`, `restore.sh` for state persistence
  - Shared folder sync between host and VM
  - Documentation for first-time setup and usage

- **bun-cross target**: Bun cross-compilation documentation and examples
  - Support matrix for all Bun compile targets
  - `hello-cross` example demonstrating multi-platform builds
  - FFI integration notes for native library embedding

### Notes

- Initial monorepo structure established
- Targets designed for ARM64 Linux host (NVIDIA GB10) building for x64/ARM64 targets
