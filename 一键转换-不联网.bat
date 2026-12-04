@echo off
rem 不联网版本：只做纯本地 UMD -> EPUB 转换，不抓封面、不抓插图。
rem 界面与「一键转换.bat」完全一致，只是把联网开关关掉。
set "UMD2EPUB_OFFLINE=1"
call "%~dp0一键转换.bat" %*
