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

REM timestamp for the backup folder (wmic is gone from newer Windows 11)
for /f %%d in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMddHHmm"') do set curdatetime=%%d
set backupdir=%DOTFILES%\backups\%curdatetime%
mkdir %backupdir%

REM backup files/directories
forfiles /p "%DOTFILES%\link" /c "cmd /c move %HOME%\.@file %backupdir%"

REM junction for dot directories
forfiles /p "%DOTFILES%\link" /c "cmd /c IF @isdir==TRUE  (mklink /j %HOME%\.@file @path)"
REM hard link for dot files - this avoids the need for symlink rights
forfiles /p "%DOTFILES%\link" /c "cmd /c IF @isdir==FALSE (mklink /h %HOME%\.@file @path)"

REM files earlier versions linked into %HOME%; their configs are in .config now
for %%f in (gitconfig gitignore minttyrc tmux.conf tmux.conf.macosx toprc) do IF EXIST "%HOME%\.%%f" move "%HOME%\.%%f" "%backupdir%"

REM config\<name> goes to %HOME%\.config\<name> (wezterm, mise and others read it there), as junctions
IF NOT EXIST "%HOME%\.config" mkdir "%HOME%\.config"
forfiles /p "%DOTFILES%\config" /c "cmd /c IF @isdir==TRUE (IF EXIST %HOME%\.config\@file move %HOME%\.config\@file %backupdir%)"
forfiles /p "%DOTFILES%\config" /c "cmd /c IF @isdir==TRUE (mklink /j %HOME%\.config\@file @path)"

REM Neovim on Windows reads %LOCALAPPDATA%\nvim instead; a junction needs no symlink rights
IF EXIST "%LOCALAPPDATA%\nvim" move "%LOCALAPPDATA%\nvim" "%backupdir%\nvim"
mklink /j "%LOCALAPPDATA%\nvim" "%DOTFILES%\config\nvim"

echo All Done!
echo Look in %DOTFILES%/templates directory to create local configuration overrides based on templates
