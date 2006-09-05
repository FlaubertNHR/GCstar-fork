@echo off
cd %0\..
set PATH=..\usr\bin;%PATH%
start wperl gcstar %1
