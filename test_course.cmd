@echo off
rem test_course.cmd -- cs50-msvc, requested by Forrest Cowcat: downloads CS50's own homework code (weeks 3 to 5) and lecture
rem examples (weeks 1 to 5) into course\, compiles all of it with make.cmd and writes one log: course_report.log
rem In the "x64 Native Tools Command Prompt for VS":   test_course.cmd
rem course\ is CS50's work, under its own licence: it is not part of cs50-msvc.
setlocal
cd /d "%~dp0"
set "LOG=%cd%\course_report.log"
set "GOOD=0"
set "BAD=0"
set "KNOWN=0"
if not exist course mkdir course
echo == CS50's code with cs50-msvc > "%LOG%"
for %%p in (3/plurality 3/runoff 3/tideman 4/volume 4/filter-less 4/filter-more 4/recover 5/inheritance 5/speller) do call :get https://cdn.cs50.net/2026/x/psets/%%p.zip homework
for %%w in (1 2 3 4 5) do call :get https://cdn.cs50.net/2025/fall/lectures/%%w/src%%w.zip lectures
for %%p in (plurality runoff tideman volume filter-less filter-more recover inheritance speller) do call :homework %%p
for %%w in (1 2 3 4 5) do call :lecture src%%w
echo == %GOOD% compiled, %BAD% not, %KNOWN% wrong on purpose >> "%LOG%"
findstr /b /c:"NOT " /c:"== " "%LOG%"
echo       %LOG%
exit /b 0

:get
if not exist "course\%2" mkdir "course\%2"
if exist "course\%2\%~n1" exit /b 0
echo %1
curl -sSfL -o "course\%~nx1" %1
if errorlevel 1 (
   echo NOT downloaded: %1 >> "%LOG%"
   exit /b 1
)
tar -xf "course\%~nx1" -C "course\%2"
del "course\%~nx1"
exit /b 0

:homework
if not exist "course\homework\%1" exit /b 0
pushd "course\homework\%1"
set "NAME=%1"
if "%1"=="filter-less" set "NAME=filter"
if "%1"=="filter-more" set "NAME=filter"
call :one homework
popd
exit /b 0

:lecture
if not exist "course\lectures\%1" exit /b 0
pushd "course\lectures\%1"
for %%f in (*.c) do call :lecture1 %1 "%%~nf"
popd
exit /b 0

:lecture1
set "NAME=%~2"
call :one %1
exit /b 0

:one
echo -- %1 %NAME% >> "%LOG%"
if exist "%NAME%.exe" del "%NAME%.exe"
call "%~dp0make.cmd" "%NAME%" >> "%LOG%" 2>&1
if exist "%NAME%.exe" (
   set /a GOOD+=1 >nul
   exit /b 0
)
if "%NAME:~0,5%"=="buggy" (
   set /a KNOWN+=1 >nul
   exit /b 0
)
set /a BAD+=1 >nul
echo NOT compiled: %1 %NAME% >> "%LOG%"
exit /b 0
