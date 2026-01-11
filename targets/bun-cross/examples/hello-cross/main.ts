#!/usr/bin/env bun
/**
 * Hello Cross - A simple cross-platform example
 *
 * Build for all platforms:
 *   bun run build
 *
 * Or build individually:
 *   bun build --compile --target=bun-windows-x64 main.ts --outfile dist/hello.exe
 */

const platform = process.platform;
const arch = process.arch;

console.log(`Hello from ${platform}-${arch}!`);
console.log(`Arguments: ${Bun.argv.slice(2).join(", ") || "(none)"}`);
console.log(`Bun version: ${Bun.version}`);
