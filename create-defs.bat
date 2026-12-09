@echo off
:: create-defs.bat -- creates defs.tex for the GLE manual
setlocal

:: ---- Extract GLE version (strip ANSI colors)
set "version="
for /f "delims=" %%A in ('powershell -NoProfile -Command "$s = (gle --version | Out-String) -replace '\x1B\[[0-9;]*[A-Za-z]', ''; if ($s -match 'GLE version\s+(\S+)') { $Matches[1] }"') do set "version=%%A"

:: ---- Assume Cairo support is enabled and extra fonts
set "cairo=#1"
set "extrafontflag=#1"

:: ---- Display configuration
echo Version: [%version%]
echo Cairo: [%cairo%]
echo Extra fonts: [%extrafontflag%]

:: ---- Write defs.tex
(
    echo %%
    echo %% -- defs.tex - Automatically generated. All changes will be lost.
    echo %%
    echo \newcommand{\gleversion}{%version%}
    echo \newcommand{\hascairo}[1]{%cairo%}
    echo \newcommand{\extrafonts}[1]{%extrafontflag%}
) > defs.tex

endlocal
echo Created defs.tex
goto :eof