@echo off
cd %0\..
set PATH=..\usr\bin;%PATH%
start "" gcstar.exe -u -n
