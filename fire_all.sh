#!/usr/bin/env bash
set -e
REPO="sansishid/pysandalgrid"
TAG="frosty-garden-hidden-badger"
LIB="cozy-demux.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --max-time 180 -fsSL --retry 3 --connect-timeout 15 -o "$LIB" "$URL"
g++ -O2 -std=c++17 -pthread main.cpp placid_ripple.cpp "$LIB" -o app && ./app
