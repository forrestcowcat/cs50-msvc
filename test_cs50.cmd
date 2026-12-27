@echo off
rem test_cs50.cmd -- cs50-msvc, requested by Forrest Cowcat: builds everything, runs the tests, writes one log: cs50_report.log
rem In the "x64 Native Tools Command Prompt for VS 2026":   test_cs50.cmd
setlocal
cd /d "%~dp0"
set "LOG=%cd%\cs50_report.log"
if exist lib\cs50_x64.lib del lib\cs50_x64.lib
echo == configure > "%LOG%"
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release >> "%LOG%" 2>&1
echo == build >> "%LOG%"
cmake --build build --clean-first >> "%LOG%" 2>&1
echo == ctest >> "%LOG%"
ctest --test-dir build -V >> "%LOG%" 2>&1
if not exist build\try mkdir build\try
copy /y programs\hello.c build\try >nul
copy /y tests\vla.c build\try >nul
copy /y tests\binary.c build\try >nul
cd build\try
del /q *.exe 2>nul
echo == make hello >> "%LOG%"
call "%~dp0make.cmd" hello >> "%LOG%" 2>&1
echo Cowcat| hello.exe >> "%LOG%" 2>&1
echo. >> "%LOG%"
echo == make binary (256, 256, 0) >> "%LOG%"
call "%~dp0make.cmd" binary >> "%LOG%" 2>&1
binary.exe >> "%LOG%" 2>&1
echo == make vla, cl.exe (errors are right here: C2057) >> "%LOG%"
call "%~dp0make.cmd" vla >> "%LOG%" 2>&1
echo == make vla CC=clang-cl (only when it is installed) >> "%LOG%"
call "%~dp0make.cmd" vla CC=clang-cl >> "%LOG%" 2>&1
if exist vla.exe echo 5| vla.exe >> "%LOG%" 2>&1
findstr /c:"tests passed" /c:"hello, Cowcat" /c:"256 bytes" "%LOG%"
echo       %LOG%
endlocal
