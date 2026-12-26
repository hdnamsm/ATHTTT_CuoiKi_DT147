@echo off
chcp 65001 > nul
set PYTHONIOENCODING=utf-8
title Kiem thu Tu dong (Pytest)
cd /d "%~dp0dt147"
call "%~dp0dt147\run_tests.bat"
