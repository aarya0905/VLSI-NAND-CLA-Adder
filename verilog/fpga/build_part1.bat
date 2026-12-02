@echo off
cd /d "%~dp0"
set V=
for /d %%v in (C:\Xilinx\Vivado\*) do set V=%%v
if "%V%"=="" (echo Vivado not found in C:\Xilinx\Vivado & pause & exit /b)
call "%V%\bin\vivado.bat" -mode batch -source build_part1.tcl
pause
