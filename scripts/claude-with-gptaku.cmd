@echo off
setlocal

set "REPO_ROOT=%~dp0.."

if exist "C:\ClaudeGit\bin\bash.exe" (
  set "CLAUDE_CODE_GIT_BASH_PATH=C:\ClaudeGit\bin\bash.exe"
) else if exist "C:\Program Files\Git\bin\bash.exe" (
  set "CLAUDE_CODE_GIT_BASH_PATH=C:\Program Files\Git\bin\bash.exe"
) else if exist "C:\Progra~1\Git\bin\bash.exe" (
  set "CLAUDE_CODE_GIT_BASH_PATH=C:\Progra~1\Git\bin\bash.exe"
)

set "PATH=C:\ClaudeGit\cmd;C:\Program Files\Git\cmd;%PATH%"

if /I "%~1"=="plugin" goto passthrough
if /I "%~1"=="doctor" goto passthrough
if /I "%~1"=="install" goto passthrough
if /I "%~1"=="update" goto passthrough
if /I "%~1"=="setup-token" goto passthrough
if /I "%~1"=="--version" goto passthrough
if /I "%~1"=="-v" goto passthrough
if /I "%~1"=="--help" goto passthrough
if /I "%~1"=="-h" goto passthrough

goto session

:passthrough
claude.cmd %*
goto :eof

:session
claude.cmd ^
  --plugin-dir "%REPO_ROOT%\plugins\deep-research" ^
  --plugin-dir "%REPO_ROOT%\plugins\docs-guide" ^
  --plugin-dir "%REPO_ROOT%\plugins\git-teacher" ^
  --plugin-dir "%REPO_ROOT%\plugins\kkirikkiri" ^
  --plugin-dir "%REPO_ROOT%\plugins\nopal" ^
  --plugin-dir "%REPO_ROOT%\plugins\pumasi" ^
  --plugin-dir "%REPO_ROOT%\plugins\show-me-the-prd" ^
  --plugin-dir "%REPO_ROOT%\plugins\skillers-suda" ^
  --plugin-dir "%REPO_ROOT%\plugins\vibe-sunsang" %*
