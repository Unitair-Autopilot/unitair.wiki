#!/usr/bin/env bash
# Compiles all LaTeX sources to a build directory and then cleans up intermediates.
# To compile a single source file, provide its base name as an argument (optional).
##################################################

# Exit if anything fails
set -e

# Run from this script's directory (returns when done)
cd $(dirname ${0})

# Make a build directory if it doesn't already exist
mkdir -p bld

# LaTeX requires building twice to handle adaptive content
for i in 0 1
do
    # Check if an argument was not supplied
    if [ -z ${1} ]
    then
        # Compile all LaTeX sources into the build directory
        pdflatex -output-directory=bld src/manual.tex
        pdflatex -output-directory=bld src/theory.tex
        pdflatex -output-directory=bld src/report_2021.tex
    else
        # Compile the specified LaTeX source
        pdflatex -output-directory=bld "src/${1}.tex"
    fi
done

# Remove intermediate files
rm -r  bld/*.aux  bld/*.log  bld/*.out  bld/*.toc
