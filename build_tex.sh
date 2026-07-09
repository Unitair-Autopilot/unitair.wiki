#!/usr/bin/env bash
# Compiles all LaTeX sources to a build directory and then cleans up intermediates.
# To compile a single source file, provide its base name as an argument (optional).
##################################################

# Exit if anything fails
set -e

# Run from this script's directory (returns when done)
cd $(dirname ${0})

# Make a build directory if it doesn't already exist
BLD_DIR="files"
mkdir -p ${BLD_DIR}

# LaTeX requires building twice to handle adaptive content
for i in 0 1
do
    # Check if an argument was not supplied
    if [ -z ${1} ]
    then
        # Compile all LaTeX sources into the build directory
        pdflatex -output-directory=${BLD_DIR} src/manual.tex
        pdflatex -output-directory=${BLD_DIR} src/theory.tex
        pdflatex -output-directory=${BLD_DIR} src/report_2021.tex
    else
        # Compile the specified LaTeX source
        pdflatex -output-directory=${BLD_DIR} "src/${1}.tex"
    fi
done

# Remove intermediate files
rm -r  ${BLD_DIR}/*.aux  ${BLD_DIR}/*.log  ${BLD_DIR}/*.out  ${BLD_DIR}/*.toc
