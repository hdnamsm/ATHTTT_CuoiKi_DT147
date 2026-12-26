@echo off
chcp 65001 > nul
set PYTHONIOENCODING=utf-8
title Dat lai Co so Du lieu
cd /d "%~dp0dt147"
call "%~dp0dt147\reset_db.bat"
