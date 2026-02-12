#!/bin/bash

EX_OUT="$1"
STUD_OUT="$2"

DEADLINE="2026-02-12 10:00:00"

BASE_REPO="https://github.com/CSE2307SP26/"

while read LINE
do
    STUD_REPO="${BASE_REPO}${LINE}.git"
    git clone "$STUD_REPO"
    cd "${LINE}"
    git checkout cipher
    git log --before="$DEADLINE"
    javac "Cipher.java"
    java "Cipher"
    if [ -f "STUD_OUT" ]; then 
        if [ "$STUD_OUT" = "$EX_OUT" ]; then
            echo "${LINE} 1"
        else
            echo "${LINE} 0"
        fi
    else
        echo "${LINE} 0"
    fi
    cd ..
done
