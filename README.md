# Hexxd

A lightweight `xxd` clone written in C23 for inspecting file bytes and generating hex dumps.

## Project Structure
* `src/` — Source files (`main.c`, `dump.c`)
* `include/` — Header files (`hexxd.h`)
* `Makefile` — Build configuration using `clang`

## Build & Run
Requires `clang` (18+ for `-std=c23`) and `make`.

```bash
make
./hexxd <file>
```

## Status
Work in progress — initial repository structure and basic build setup are in place.