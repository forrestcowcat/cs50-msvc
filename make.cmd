@echo off
rem make.cmd -- cs50-msvc, requested by Forrest Cowcat: "make hello" as in CS50: hello.c here becomes hello.exe here.
rem In the "x64 Native Tools Command Prompt for VS" (this folder on the PATH):   make hello
rem More than one source file: where there is a Makefile, as in CS50's homework, all .c files here (make speller);
rem elsewhere the program's name first, then the others, without .c (make greeting greet).
rem cl has no arrays as long as a variable (error C2057) and no __attribute__((__packed__)) (bmp.h).  Where it stops at
rem one of these, clang-cl compiles the program, when it is installed.  Always one of them: CC=cl or CC=clang-cl after the name.
rem binmode.obj (Microsoft's): fopen "r" and "w" are binary, as on Linux -- CS50 opens its pictures and sounds so.
rem The first time it also makes the library, lib\cs50_x64.lib; delete lib to make it again.
setlocal
if "%~1"=="" (
   echo Usage: make program [more source files] [CC=cl or CC=clang-cl]
   exit /b 2
)
set "HERE=%~dp0"
set "PROGRAM=%~n1"
set "SOURCES="
set "FILES=0"
set "CHOSEN=1"
if not defined CC set "CHOSEN="
if not defined CC set "CC=cl"
:next
if "%~1"=="" goto :found
if /i "%~1"=="CC" (
   set "CC=%~2"
   set "CHOSEN=1"
   shift
   shift
   goto :next
)
if not exist "%~dpn1.c" (
   echo make: no %~n1.c here
   exit /b 1
)
set "SOURCES=%SOURCES% "%~dpn1.c""
set /a FILES+=1 >nul
shift
goto :next
:found
if not "%FILES%"=="1" goto :compiler
if not exist Makefile goto :compiler
set "SOURCES="
for %%f in (*.c) do call :add "%%~ff"
:compiler
where %CC% >nul 2>nul
if errorlevel 1 (
   echo make: %CC% not found.  Open the "x64 Native Tools Command Prompt for VS".
   if /i "%CC%"=="clang-cl" echo       clang-cl: Visual Studio Installer, Modify, Individual components, "C++ Clang Compiler for Windows".
   exit /b 1
)
set "POSIX=%HERE%third_party\cowkit_0.39.08\cowkit_posix"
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
rem (so that a program that does not compile leaves no older one to run by mistake)
if exist "%PROGRAM%.exe" del "%PROGRAM%.exe"
set "RESULT=%OBJ%\compiler.txt"
if defined CHOSEN goto :build
if /i not "%CC%"=="cl" goto :build
call :run > "%RESULT%" 2>&1
set "CODE=%errorlevel%"
if "%CODE%"=="0" goto :show
findstr /c:"C2057" "%RESULT%" >nul
if not errorlevel 1 goto :clang
rem (cl does not name __attribute__ in its errors: C2143, C2059 at that line of bmp.h)
set "ATTRIBUTE="
for %%f in (*.c *.h) do call :look "%%f"
if not defined ATTRIBUTE goto :show
:clang
where clang-cl >nul 2>nul
if errorlevel 1 (
   type "%RESULT%"
   echo make: cl has no arrays as long as a variable, and no __packed__.  clang-cl has: Visual Studio Installer, Modify,
   echo       Individual components, "C++ Clang Compiler for Windows".  Then the same command again.
   exit /b %CODE%
)
echo make: something here that cl does not have ^(C2057 or __packed__^): clang-cl compiles it.  cl's words: make %PROGRAM% CC=cl
set "CC=clang-cl"
:build
call :run
exit /b %errorlevel%
:show
type "%RESULT%"
exit /b %CODE%

:run
%CC% %CFLAGS% /W3 /std:c17 %NAMES% %SOURCES% "%LIBRARY%" ws2_32.lib binmode.obj /Fo"%OBJ:\=/%/" /Fe"%PROGRAM%.exe" /link /DEBUG /INCREMENTAL:NO
exit /b %errorlevel%

:add
set "SOURCES=%SOURCES% %1"
exit /b 0

:look
findstr /c:"__attribute__" %1 >nul 2>nul
if not errorlevel 1 set "ATTRIBUTE=1"
exit /b 0
