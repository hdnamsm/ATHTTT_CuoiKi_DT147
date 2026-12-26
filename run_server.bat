@echo off
chcp 65001 > nul
set PYTHONIOENCODING=utf-8
title May chu Tro ly An ninh Mang Gia dinh
cd /d "%~dp0dt147"
call "%~dp0dt147\run_server.bat"
