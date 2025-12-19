#!/bin/bash

PGM=sort1f
SYSLIB="../cpy"

mkdir -p ../bin
mkdir -p ../spool

cobc -x ../cbl/$PGM.cbl -I $SYSLIB -o ../bin/$PGM

if [ "$?" -eq 0 ]; then
    ../bin/$PGM
else
    echo "Compiler Return code not ZERO."
fi
