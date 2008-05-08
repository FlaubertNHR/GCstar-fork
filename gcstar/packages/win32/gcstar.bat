@echo off
cd %0\..
cd bin
set PATH=..\usr\bin;%PATH%
set LANG=EN
gcstar.exe
