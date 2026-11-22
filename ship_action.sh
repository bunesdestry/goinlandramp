#!/usr/bin/env bash
set -e
REPO="bunesdestry/goinlandramp"
LIB="pine-grid.a"
URL="https://github.com/${REPO}/releases/download/frosty-garden-gentle-delta/${LIB}"
wget --timeout=15 --tries=3 -q "$URL" -O "$LIB"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
