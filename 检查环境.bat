@echo off
chcp 936 >nul 2>nul
title 环境检查
setlocal

set "ROOT=%~dp0"
set "CONV="
if exist "%ROOT%converter\umd2epub.py" set "CONV=%ROOT%converter\umd2epub.py"
if not defined CONV if exist "%ROOT%umd2epub.py" set "CONV=%ROOT%umd2epub.py"
if not defined CONV if exist "%ROOT%..\umd2epub.py" set "CONV=%ROOT%..\umd2epub.py"

echo ============================================================
echo   环境检查
echo ============================================================
echo.
echo [系统]
ver
echo.

echo [Python]
call :find_python
if not defined PY goto py_bad
for /f "tokens=2" %%v in ('%PY% --version 2^>^&1') do set "PYVER=%%v"
echo   已找到：%PY%  ^(版本 %PYVER%^)
set "FIRSTPY="
for /f "delims=" %%p in ('where python 2^>nul') do (
    if not defined FIRSTPY (
        echo   位置：%%p
        set "FIRSTPY=1"
    )
)
echo   状态：正常
goto conv_check

:py_bad
echo   状态：没有找到可用的 Python 3
echo   处理：到 https://www.python.org/downloads/ 安装，安装第一屏勾选
echo         "Add python.exe to PATH"，装完重新运行本检查。

:conv_check
echo.
echo [转换器]
if not defined CONV goto conv_bad
echo   位置：%CONV%
for /f "delims=" %%v in ('%PY% "%CONV%" --version 2^>^&1') do set "CONVVER=%%v"
echo   版本：%CONVVER%
echo   状态：正常
goto summary

:conv_bad
echo   状态：没有找到 umd2epub.py
echo   处理：确认解压的是完整仓库，converter 子文件夹里应有 umd2epub.py；
echo         缺文件请重新下载整个压缩包，不要只拷贝单个脚本。

:summary
echo.
echo ------------------------------------------------------------
if not defined PY goto not_ready
if not defined CONV goto not_ready
echo   一切就绪：把 .umd 文件拖到「一键转换.bat」上即可开始。
goto end

:not_ready
echo   还差上面标注的步骤，按提示处理后再运行一次本检查。

:end
echo ------------------------------------------------------------
echo.
echo 按任意键关闭窗口...
pause >nul
exit /b 0

:find_python
set "PY="
where python >nul 2>nul
if not errorlevel 1 (
    python -c "import sys; sys.exit(0 if sys.version_info[0]==3 else 1)" >nul 2>nul
    if not errorlevel 1 set "PY=python"
)
if not defined PY (
    where py >nul 2>nul
    if not errorlevel 1 (
        py -3 -c "import sys; sys.exit(0 if sys.version_info[0]==3 else 1)" >nul 2>nul
        if not errorlevel 1 set "PY=py -3"
    )
)
exit /b 0
