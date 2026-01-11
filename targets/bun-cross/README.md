# Bun Cross-Compilation Target

Cross-compile standalone executables for multiple platforms using Bun's `--compile` feature.

## Supported Targets

| Target | Command |
|--------|---------|
| Linux x64 | `bun build --compile --target=bun-linux-x64` |
| Linux ARM64 | `bun build --compile --target=bun-linux-arm64` |
| macOS x64 | `bun build --compile --target=bun-darwin-x64` |
| macOS ARM64 | `bun build --compile --target=bun-darwin-arm64` |
| Windows x64 | `bun build --compile --target=bun-windows-x64` |

**Note**: Windows ARM64 is not yet supported by Bun.

## Usage

```bash
# Build for current platform
bun build --compile src/main.ts --outfile dist/myapp

# Cross-compile for Windows x64 from Linux
bun build --compile --target=bun-windows-x64 src/main.ts --outfile dist/myapp.exe

# Build for all platforms
./build-all.sh
```

## With Native Libraries (FFI)

Bun can embed native libraries (`.dll`, `.so`, `.dylib`) in compiled executables:

```typescript
import { dlopen, FFIType, ptr } from "bun:ffi";

const lib = dlopen("./native/mylib.dll", {
  myFunction: {
    args: [FFIType.i32],
    returns: FFIType.i32,
  },
});
```

When cross-compiling with FFI, ensure you have the native library compiled for each target platform.

## Examples

See `examples/` for sample projects demonstrating cross-compilation patterns.
