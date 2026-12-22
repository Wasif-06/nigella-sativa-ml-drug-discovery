@echo off
cd /d "%~dp0"
"C:\vina\vina.exe" --config configs\redock_DPP4.txt > redock\vildagliptin_crystal.log
"C:\vina\vina.exe" --config configs\redock_PPARG.txt > redock\V77_crystal.log
