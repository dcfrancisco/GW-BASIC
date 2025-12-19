# Building GW-BASIC (DOSBox)

This repository is historical source code and (per upstream) ships **no** official build scripts/tools.

The notes below describe a practical way to build in **DOSBox**, using period-correct Microsoft tools.

## Recommended toolchain

These sources were generated/maintained in the early 1980s and include headers like:

- `; [ This translation created 10-Feb-83 by Version 4.3 ]`

That strongly suggests an **early MASM/ASM86-era** toolchain. In practice, the easiest setup to try is:

- **MASM 5.10** (Microsoft Macro Assembler)
- **LINK 5.x** (Microsoft Segmented-Executable Linker)

Other versions may work, but if you use **much newer** tooling (e.g. MASM 6.x/`ML.EXE`) you may run into syntax/compatibility differences.

## Files involved

- Most sources are `*.ASM`
- Common include files used by many modules:
  - `OEM.H`
  - `IBMRES.H`
  - `BINTRP.H`
  - `GIO86U` (no extension)
  - `MSDOSU` (no extension)

## DOSBox directory layout (example)

Inside DOSBox, mount two folders:

- Your project folder (this repo)
- A folder containing MASM/LINK binaries

Example DOSBox commands:

- `mount c c:\work\GW-BASIC`
- `mount t c:\tools\MASM510`
- `c:`
- `set PATH=t:\;%PATH%`

Then run:

- `BUILD.BAT`

## Why DOSBox was exiting before

DOSBox typically runs `COMMAND.COM` (MS-DOS/FreeDOS shell), not Windows `cmd.exe`.
Batch features like `exit /b`, `setlocal`, `call :label`, `||`, and `%~n1` are **Windows `cmd.exe` features**.
In DOSBox, `EXIT` closes the emulator, so a Windows-style batch can unexpectedly terminate DOSBox.
`BUILD.BAT` in this repo is written to be `COMMAND.COM` compatible.

## Notes about entrypoint / link order

`BIBOOT.ASM` says it must be **last in the linker object list**, but it is the **entry point** (`END BIBOOT`).
This repo’s build script follows that guidance.

## Troubleshooting tips

- If MASM can’t find includes, ensure `INCLUDE` points at the repo directory:
  - `set INCLUDE=c:\work\GW-BASIC`
- If MASM starts prompting for filenames ("Source filename", "Object filename", etc.), it’s running in **interactive mode**.
  That usually means it didn’t accept the command line you passed (or you started `MASM.EXE` directly). Run `BUILD.BAT` from the repo directory.
- If `LINK` complains about the `/ENTRY:` option, remove it from `BUILD.BAT` and rely on `END BIBOOT`.
- If you get unresolved externals, it usually means:
  - an object was omitted from the link list, or
  - you’re mixing incompatible OEM/switch configurations.

