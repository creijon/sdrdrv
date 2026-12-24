# sdrdrv

The ps2sdk's remote driver for libsd: an IOP module that runs libsd's calls for the EE. One line is changed for endgame ([t020]).

- From `github.com/ps2dev/ps2sdk` at `eea1c68` (2026-12-22): `iop/sound/sdrdrv`.
- Licence: Academic Free License version 2.0, as its files say. The ps2sdk's text is `LICENSE`.
- Before the change, the module built here was the ps2sdk's own `sdrdrv.irx`, byte for byte.

## Changed, 2026-12-24

- `module_start()` returns `MODULE_RESIDENT_END` (0), not `MODULE_REMOVABLE_END` (2).
  - An old `modload` frees a module that returns 2: the ps2sdk's `loadcore.h` says 2 is for a `modload` after v1.2.
  - The module's thread then runs on in freed memory, until the next thing put there overwrites it.
  - Seen on PCSX2 with a console's v2.00 ROM: the IOP stopped at the second sound loaded.
- Changed file, with a notice at its top: `src/sdd_main.c`.

## Build

- `make -C deps/sdrdrv`: `sdrdrv.irx`, in `$(BUILD_ROOT)/deps/sdrdrv`.
- Needs the ps2dev toolchain's IOP compiler, `mipsel-none-elf-gcc`.
- There is no EE library here. The ps2sdk's `libsdr.a` does not link, so the caller makes the remote calls itself.
