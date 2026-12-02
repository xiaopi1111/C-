@echo off
chcp 936 >nul
if "%~1"=="" (
    echo 请把要运行的 .cpp 文件拖到本文件上松开，再双击运行。
    pause
    exit /b
)
set "SRC=%~1"
set "EXE=%~dpn1.exe"
echo ===== 正在编译 %SRC% =====
D:\mingw64\bin\g++.exe -g -std=c++17 -Wall -static "%SRC%" -o "%EXE%"
if errorlevel 1 (
    echo.
    echo [编译失败] 请检查上面的错误信息。
    pause
    exit /b
)
echo ===== 编译成功，开始运行 =====
echo.
"%EXE%"
echo.
echo ===== 运行结束，退出码 %errorlevel% =====
pause
