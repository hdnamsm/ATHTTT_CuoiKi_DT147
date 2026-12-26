@echo off
chcp 65001 > nul
set PYTHONIOENCODING=utf-8
title Chan doan He thong (Doctor)
cd /d "%~dp0dt147"
call "%~dp0dt147\run_doctor.bat"
