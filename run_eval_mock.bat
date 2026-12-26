@echo off
chcp 65001 > nul
set PYTHONIOENCODING=utf-8
title Benchmark 40 Ca Kiem thu (Mock)
cd /d "%~dp0dt147"
call "%~dp0dt147\run_eval_mock.bat"
