@echo off
setlocal

set DOTREPO=https://github.com/kal444/dotfiles.git
if not exist "%HOME%" set HOME=%HOMEDRIVE%%HOMEPATH%
if not exist "%HOME%" set HOME=%USERPROFILE%
set DOTFILES=%HOME%\.dotfiles

IF NOT EXIST "%DOTFILES%" (
  call git clone %DOTREPO% "%DOTFILES%"
) ELSE (
  cd /d "%DOTFILES%"
  call git pull
)

REM timestamp for the backup folder (wmic is gone from newer Windows 11); the
REM folder is only made if something needs backing up
for /f %%d in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMddHHmm"') do set curdatetime=%%d
set backupdir=%DOTFILES%\backups\%curdatetime%

REM link\<name> goes to %HOME%\.<name>: junctions for directories and hard
REM links for files, since neither needs symlink rights
for /d %%p in ("%DOTFILES%\link\*") do call :link_dir "%HOME%\.%%~nxp" "%%~fp"
for %%p in ("%DOTFILES%\link\*") do call :link_file "%HOME%\.%%~nxp" "%%~fp"

REM files earlier versions linked into %HOME%; their configs are in .config now
for %%f in (gitconfig gitignore minttyrc tmux.conf tmux.conf.macosx toprc) do call :backup "%HOME%\.%%f"

REM config\<name> goes to %HOME%\.config\<name> (wezterm, mise and others read it there)
IF NOT EXIST "%HOME%\.config" mkdir "%HOME%\.config"
for /d %%p in ("%DOTFILES%\config\*") do call :link_dir "%HOME%\.config\%%~nxp" "%%~fp"

REM Neovim on Windows reads %LOCALAPPDATA%\nvim instead
call :link_dir "%LOCALAPPDATA%\nvim" "%DOTFILES%\config\nvim" nvim-localappdata

echo All Done!
IF EXIST "%backupdir%" echo Replaced files were moved to %backupdir%
echo Look in %DOTFILES%/templates directory to create local configuration overrides based on templates
exit /b 0


REM :link_dir TARGET SOURCE [BACKUPNAME]
REM Make TARGET a junction to SOURCE. Does nothing if it already is one; a
REM junction to anywhere else is removed (it holds no data), and a real
REM directory is backed up first.
:link_dir
set "LINK_TARGET=%~1"
set "LINK_SOURCE=%~2"
powershell -NoProfile -Command "$i = Get-Item -Force -LiteralPath $env:LINK_TARGET -ErrorAction SilentlyContinue; if (-not $i -or $i.LinkType -ne 'Junction') { exit 1 }; if (@($i.Target)[0].TrimEnd('\') -eq $env:LINK_SOURCE.TrimEnd('\')) { exit 0 }; exit 2"
if %errorlevel%==0 exit /b 0
if %errorlevel%==2 rmdir "%~1"
call :backup "%~1" "%~3"
mklink /j "%~1" "%~2"
exit /b 0

REM :link_file TARGET SOURCE
REM Make TARGET a hard link to SOURCE. Does nothing if it already is one
REM (a hard link with the same content); anything else is backed up first.
:link_file
set "LINK_TARGET=%~1"
set "LINK_SOURCE=%~2"
powershell -NoProfile -Command "$i = Get-Item -Force -LiteralPath $env:LINK_TARGET -ErrorAction SilentlyContinue; if ($i -and $i.LinkType -eq 'HardLink' -and (Get-FileHash -LiteralPath $env:LINK_TARGET).Hash -eq (Get-FileHash -LiteralPath $env:LINK_SOURCE).Hash) { exit 0 }; exit 1"
if %errorlevel%==0 exit /b 0
call :backup "%~1"
mklink /h "%~1" "%~2"
exit /b 0

REM :backup PATH [NAME]
REM Move PATH, if it exists, into the backup folder (as NAME if given).
:backup
IF NOT EXIST "%~1" exit /b 0
IF NOT EXIST "%backupdir%" mkdir "%backupdir%"
set "BACKUP_NAME=%~nx1"
if not "%~2"=="" set "BACKUP_NAME=%~2"
move "%~1" "%backupdir%\%BACKUP_NAME%" >nul
exit /b 0
