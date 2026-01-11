# aeo-ci

Cross-platform build infrastructure and CI tooling for AEO projects.

## Overview

This monorepo provides reusable build targets and tooling for producing cross-platform executables from a Linux development environment. Instead of maintaining separate build machines for each platform, we leverage containerization and cross-compilation to build everything from a single host.

## Targets

### [windows-vm](targets/windows-vm/)

Dockerized Windows 11 ARM VM using [dockurr/windows](https://github.com/dockur/windows). Provides a clean, disposable Windows environment for builds requiring native Windows tooling.

**Use cases:**
- PyInstaller builds for Windows
- .NET compilation
- Windows-specific testing

```bash
targets/windows-vm/start.sh    # Start VM
targets/windows-vm/stop.sh     # Stop VM
targets/windows-vm/snapshot.sh # Save clean state
```

### [bun-cross](targets/bun-cross/)

Cross-compilation using Bun's `--compile` feature. Build standalone executables for Linux, macOS, and Windows from any platform.

**Use cases:**
- TypeScript/JavaScript CLI tools
- Cross-platform utilities
- Native FFI bindings

```bash
bun build --compile --target=bun-windows-x64 src/main.ts --outfile dist/app.exe
```

## Requirements

- Docker with KVM support (for windows-vm)
- Bun >= 1.0 (for bun-cross)

## Philosophy

- **Minimal complexity**: Use existing tools, don't reinvent
- **Disposable environments**: Containers over permanent VMs
- **Cross-compile when possible**: Avoid platform-specific build machines
- **Document what works**: Capture validated patterns, not speculation

## License

MIT
