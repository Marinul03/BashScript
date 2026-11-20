#!/bin/bash
set -o pipefail
build_all(){
    for dir in 1 2 3; do
        if out=$(g++ -Wall -Wextra -o "$dir/main.exe" "$dir/main.cpp" 2>&1); then
            echo "[OK]"
        else
            printf '%s\n' "$out"
            echo "[FAIL]"
            return 1
        fi
    done
}
build_all 2>&1 | tee build.log
