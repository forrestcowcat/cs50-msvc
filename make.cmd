@echo off
rem make.cmd -- cs50-msvc, requested by Forrest Cowcat: "make hello" as in CS50: hello.c here becomes hello.exe here.
rem In the "x64 Native Tools Command Prompt for VS" (this folder on the PATH):   make hello
rem Arrays as long as a variable says, bmp.h's packed structs:                  make filter helpers CC=clang-cl
rem binmode.obj (Microsoft's): fopen "r" and "w" are binary, as on Linux -- CS50 opens its pictures and sounds so.
rem The first time it also makes the library, lib\cs50_x64.lib; delete lib to make it again.
rem More than one source file: the program's name first, then the others, without .c
setlocal
if "%~1"=="" (
   echo Usage: make program [more source files] [CC=clang-cl]
   exit /b 2
)
set "HERE=%~dp0"
set "PROGRAM=%~n1"
set "SOURCES="
if not defined CC set "CC=cl"
:next
if "%~1"=="" goto :found
if /i "%~1"=="CC" (
   set "CC=%~2"
   shift
   shift
   goto :next
)
if not exist "%~dpn1.c" (
   echo make: no %~n1.c here
   exit /b 1
)
set "SOURCES=%SOURCES% "%~dpn1.c""
shift
goto :next
:found
where %CC% >nul 2>nul
if errorlevel 1 (
   echo make: %CC% not found.  Open the "x64 Native Tools Command Prompt for VS".
   if /i "%CC%"=="clang-cl" echo       clang-cl: Visual Studio Installer, Modify, Individual components, "C++ Clang Compiler for Windows".
   exit /b 1
)
set "POSIX=%HERE%third_party\cowkit_0.39.07\cowkit_posix"
set "CFLAGS=/nologo /utf-8 /Z7 /DCOWKIT_POSIX_GETOPT /DCOWKIT_C_NAMES_PROGRAM /I"%HERE%include" /I"%POSIX%\programs\include" /I"%POSIX%\prelude\include""
set "NAMES=/FI"%POSIX%\prelude\include\cowkit_c_names.h""
set "ARCH=%VSCMD_ARG_TGT_ARCH%"
if not defined ARCH set "ARCH=x64"
set "LIBRARY=%HERE%lib\cs50_%ARCH%.lib"
if exist "%LIBRARY%" goto :program
where cl >nul 2>nul
if errorlevel 1 (
   echo make: cl not found.  Open the "x64 Native Tools Command Prompt for VS".
   exit /b 1
)
set "OBJ=%HERE%lib\obj_%ARCH%"
if not exist "%OBJ%" mkdir "%OBJ%"
echo make: the library, once
cl %CFLAGS% /W4 /O2 /c /std:c17 %NAMES% "%HERE%src\cs50.c" /Fo"%OBJ:\=/%/"
if errorlevel 1 exit /b 1
cl %CFLAGS% /W4 /O2 /c /std:c17 "%POSIX%\programs\src\*.c" /Fo"%OBJ:\=/%/"
if errorlevel 1 exit /b 1
cl %CFLAGS% /W4 /O2 /c /std:c++17 /EHsc "%POSIX%\prelude\src\*.cpp" /Fo"%OBJ:\=/%/"
if errorlevel 1 exit /b 1
lib /nologo /out:"%LIBRARY%" "%OBJ%\*.obj"
if errorlevel 1 exit /b 1
:program
set "OBJ=%TEMP%\cs50-msvc\%PROGRAM%"
if not exist "%OBJ%" mkdir "%OBJ%"
%CC% %CFLAGS% /W3 /std:c17 %NAMES% %SOURCES% "%LIBRARY%" ws2_32.lib binmode.obj /Fo"%OBJ:\=/%/" /Fe"%PROGRAM%.exe" /link /DEBUG /INCREMENTAL:NO
exit /b %errorlevel%
