@echo off

rem BUILD.BAT for MS-DOS / FreeDOS / DOSBox (COMMAND.COM compatible)
rem NOTE: Do NOT use EXIT in DOSBox; it closes the emulator.

rem ---- Tool configuration ----
rem If MASM/LINK are not on PATH, set them to full paths, e.g.:
rem   set MASM=T:\MASM.EXE
rem   set LINKER=T:\LINK.EXE
if "%MASM%"=="" set MASM=MASM.EXE
if "%LINKER%"=="" set LINKER=LINK.EXE

rem ---- Ensure MASM can find INCLUDE files ----
rem Includes in this repo include OEM.H, BINTRP.H, IBMRES.H, plus extensionless GIO86U/MSDOSU.
set INCLUDE=%CD%

echo.
echo Current dir: %CD%
echo Using MASM: %MASM%
echo Using LINK: %LINKER%
echo Assembling...
echo.

%MASM% ADVGRP.ASM,ADVGRP.OBJ,ADVGRP.LST,NUL;
if errorlevel 1 goto fail
%MASM% BIMISC.ASM,BIMISC.OBJ,BIMISC.LST,NUL;
if errorlevel 1 goto fail
%MASM% BIPRTU.ASM,BIPRTU.OBJ,BIPRTU.LST,NUL;
if errorlevel 1 goto fail
%MASM% BIPTRG.ASM,BIPTRG.OBJ,BIPTRG.LST,NUL;
if errorlevel 1 goto fail
%MASM% BISTRS.ASM,BISTRS.OBJ,BISTRS.LST,NUL;
if errorlevel 1 goto fail
%MASM% CALL86.ASM,CALL86.OBJ,CALL86.LST,NUL;
if errorlevel 1 goto fail
%MASM% DSKCOM.ASM,DSKCOM.OBJ,DSKCOM.LST,NUL;
if errorlevel 1 goto fail
%MASM% FIVEO.ASM,FIVEO.OBJ,FIVEO.LST,NUL;
if errorlevel 1 goto fail
%MASM% GENGRP.ASM,GENGRP.OBJ,GENGRP.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIO86.ASM,GIO86.OBJ,GIO86.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIOCAS.ASM,GIOCAS.OBJ,GIOCAS.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIOCOM.ASM,GIOCOM.OBJ,GIOCOM.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIOCON.ASM,GIOCON.OBJ,GIOCON.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIODSK.ASM,GIODSK.OBJ,GIODSK.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIOKYB.ASM,GIOKYB.OBJ,GIOKYB.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIOLPT.ASM,GIOLPT.OBJ,GIOLPT.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIOSCN.ASM,GIOSCN.OBJ,GIOSCN.LST,NUL;
if errorlevel 1 goto fail
%MASM% GIOTBL.ASM,GIOTBL.OBJ,GIOTBL.LST,NUL;
if errorlevel 1 goto fail
%MASM% GWDATA.ASM,GWDATA.OBJ,GWDATA.LST,NUL;
if errorlevel 1 goto fail
%MASM% GWEVAL.ASM,GWEVAL.OBJ,GWEVAL.LST,NUL;
if errorlevel 1 goto fail
%MASM% GWINIT.ASM,GWINIT.OBJ,GWINIT.LST,NUL;
if errorlevel 1 goto fail
%MASM% GWLIST.ASM,GWLIST.OBJ,GWLIST.LST,NUL;
if errorlevel 1 goto fail
%MASM% GWMAIN.ASM,GWMAIN.OBJ,GWMAIN.LST,NUL;
if errorlevel 1 goto fail
%MASM% GWRAM.ASM,GWRAM.OBJ,GWRAM.LST,NUL;
if errorlevel 1 goto fail
%MASM% GWSTS.ASM,GWSTS.OBJ,GWSTS.LST,NUL;
if errorlevel 1 goto fail
%MASM% IBMRES.ASM,IBMRES.OBJ,IBMRES.LST,NUL;
if errorlevel 1 goto fail
%MASM% ITSA86.ASM,ITSA86.OBJ,ITSA86.LST,NUL;
if errorlevel 1 goto fail
%MASM% KANJ86.ASM,KANJ86.OBJ,KANJ86.LST,NUL;
if errorlevel 1 goto fail
%MASM% MACLNG.ASM,MACLNG.OBJ,MACLNG.LST,NUL;
if errorlevel 1 goto fail
%MASM% MATH1.ASM,MATH1.OBJ,MATH1.LST,NUL;
if errorlevel 1 goto fail
%MASM% MATH2.ASM,MATH2.OBJ,MATH2.LST,NUL;
if errorlevel 1 goto fail
%MASM% NEXT86.ASM,NEXT86.OBJ,NEXT86.LST,NUL;
if errorlevel 1 goto fail
%MASM% SCNDRV.ASM,SCNDRV.OBJ,SCNDRV.LST,NUL;
if errorlevel 1 goto fail
%MASM% SCNEDT.ASM,SCNEDT.OBJ,SCNEDT.LST,NUL;
if errorlevel 1 goto fail

rem BIBOOT must be LAST in the link list (but is the entrypoint).
%MASM% BIBOOT.ASM,BIBOOT.OBJ,BIBOOT.LST,NUL;
if errorlevel 1 goto fail

echo.
echo Linking...
echo.

if exist GWBASIC.EXE del GWBASIC.EXE

rem If your LINK.EXE is too old for /ENTRY, remove /ENTRY:BIBOOT.
%LINKER% /NOE /MAP /LINE /ENTRY:BIBOOT @GWBASIC.RSP
if errorlevel 1 goto fail

echo.
echo Built GWBASIC.EXE
echo.
goto end

:fail
echo.
echo BUILD FAILED.
echo.

:end
