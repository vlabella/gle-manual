#!/bin/bash
#
# create-defs.sh -- creates the defs.tex file needed for the manual by running gle
#
# -- Capture and decolorize GLE info
# -- Extract GLE version (strip ANSI colors)
version="$(gle --version |
    sed -E $'s/\033\\[[0-9;]*[A-Za-z]//g' |
    awk '/GLE version/ {print $3; exit}')"

echo "Version: [$version]"

#
# -- Assume Cairo support is enabled and has extra fonts
#
cairo="#1"
extrafonts=#1
echo "Cairo: [$cairo]"
#
# -- Detect if running on macOS
# define the APPLE command to elimnate the countour plots for macOS in utilities\countour.tex
# the coutour figures cause a seg fault in GLE and this workaround eliminates
# them so the workflow finishes on GitHub.  Need to fix.
#
apple=""
if [[ "$(uname)" == "Darwin" ]]; then
  apple="\\def\\APPLE{1}"
fi
#
# -- Write commands to defs.tex
#
{
  echo "%"
  echo "% -- defs.tex  Automatically generated.  All changes will be lost."
  echo "%"
  echo "\\newcommand{\\gleversion}{$version}"
  echo "\\newcommand{\\hascairo}[1]{$cairo}"
  echo "\\newcommand{\\extrafonts}[1]{$extrafonts}"
  echo "$apple"
} > defs.tex
echo Created defs.tex