@echo off
chcp 936 >nul 2>nul
title UMD 转 EPUB 一键转换
setlocal

rem ==================================================================
rem  UMD-EPUB 一键转换（Windows 拖拽版）
rem  用法：把一个或多个 .umd 文件拖到本文件图标上松手即可。
rem  本脚本负责找 Python、找内核、传参数；转换由随仓库提供的
rem  converter\umd2epub.py 完成，不需要另外下载任何东西。
rem ==================================================================

set "ROOT=%~dp0"
set "CONV="
set "NO_NET="
set "OK=0"
set "FAIL=0"
set "SKIP=0"
if defined UMD2EPUB_OFFLINE set "NO_NET=1"

rem 转换器可能在本目录、converter 子目录，或者本目录的上一级
if exist "%ROOT%converter\umd2epub.py" set "CONV=%ROOT%converter\umd2epub.py"
if not defined CONV if exist "%ROOT%umd2epub.py" set "CONV=%ROOT%umd2epub.py"
if not defined CONV if exist "%ROOT%..\umd2epub.py" set "CONV=%ROOT%..\umd2epub.py"

echo ============================================================
echo   UMD 转 EPUB 一键转换
if defined NO_NET (
    echo   模式：仅本地转换，不联网
) else (
    echo   模式：联网补齐封面 + 插图
)
echo ============================================================
echo.

if "%~1"=="" goto usage

call :find_python
if not defined PY goto no_python
if not defined CONV goto no_conv

rem 让 Python 按控制台的代码页输出, 避免个别机器上中文变乱码
set "PYTHONIOENCODING="
set "PYTHONUTF8="

rem 抓插图会用到临时缓存目录，放在本工具旁边，便于断点续传
if defined NO_NET goto run_start
set "CACHE=%ROOT%.cache"
if not exist "%CACHE%" mkdir "%CACHE%" >nul 2>nul

:run_start

:loop
set "ONE=%~1"
if /i not "%~x1"==".umd" goto not_umd
if not exist "%~f1" goto not_found

echo ------------------------------------------------------------
echo 正在转换：%~nx1
echo ------------------------------------------------------------
if defined NO_NET (
    %PY% "%CONV%" "%~f1" --force
) else (
    %PY% "%CONV%" "%~f1" --fetch-illustrations --force --illustrations-cache "%ROOT%.cache"
)
if errorlevel 1 goto one_failed

set /a OK+=1
echo [完成] %~dp1%~n1.epub
goto next

:not_umd
set /a SKIP+=1
echo [跳过] 不是 .umd 文件：%~nx1
goto next

:not_found
set /a FAIL+=1
echo [失败] 找不到这个文件：%~f1
goto next

:one_failed
set /a FAIL+=1
echo [失败] %~nx1 转换未成功，原因见上面的提示
goto next

:next
shift
if not "%~1"=="" goto loop

echo.
echo ============================================================
echo  转换结束：成功 %OK% 个，失败 %FAIL% 个，跳过 %SKIP% 个
echo  生成的 .epub 与原 UMD 在同一个文件夹，文件名相同
echo ============================================================
goto end

:usage
echo 没有收到文件。
echo.
echo 正确用法：
echo   1. 打开存放 .umd 的文件夹
echo   2. 选中一个或多个 .umd 文件，按住左键拖到本 .bat 图标上松手
echo   3. 弹出的窗口会自动转换，结束后按任意键关闭
echo.
echo 想要不联网、只做纯文本转换？把文件拖到「一键转换-不联网.bat」上。
echo 完全没有反应或者提示缺东西？先双击「检查环境.bat」。
goto end

:no_python
echo [x] 没有检测到 Python 3。
echo.
echo     请到 https://www.python.org/downloads/ 下载安装 Python，
echo     安装第一屏务必勾选 "Add python.exe to PATH"，装完后重新拖一次。
echo     已经装过但仍然报这个错？多半是没勾 PATH，重装一次勾上即可。
set "FAIL=1"
goto end

:no_conv
echo [x] 没有找到转换内核 umd2epub.py。
echo.
echo     正常情况下它应该在 converter 子文件夹里。若确实缺失，说明这份文件
echo     不完整：请重新解压整个仓库（解压后应能看到 converter\umd2epub.py），
echo     或者从项目主页重新下载压缩包，只拷贝这个 .bat 是不够的。
set "FAIL=1"
goto end

:end
echo.
echo 按任意键关闭窗口...
pause >nul
set "RC=0"
if defined FAIL if %FAIL% gtr 0 set "RC=1"
exit /b %RC%

rem ------------------------------------------------------------------
rem 找一个能用的 Python 3：优先 python，其次 py -3（Windows 启动器）
rem ------------------------------------------------------------------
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
