#!/bin/bash

EXE_DIR="/Users/durmaz/Downloads/cvs2svn-2.4.0"

mkdir cvs2svn-tmp

${EXE_DIR}/cvs2git \
    --blobfile=cvs2svn-tmp/git-blob.dat \
    --dumpfile=cvs2svn-tmp/git-dump.dat \
    --username=cvs2git \
    --use-cvs \
    cvs_repo/graphics/ssa1/source/
