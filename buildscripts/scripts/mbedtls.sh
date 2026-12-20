#!/bin/bash -e

. ../../include/depinfo.sh
. ../../include/path.sh

if [ "$1" == "build" ]; then
	true
elif [ "$1" == "clean" ]; then
	make clean
	exit 0
else
	exit 255
fi

$0 clean # separate building not supported, always clean

# Keep -O2 explicitly: passing CFLAGS=-fPIC to make overrides MbedTLS's
# Makefile default and compiles TLS/AES crypto at -O0.
make CFLAGS="-O2 -fPIC" CXXFLAGS="-O2 -fPIC" -j$cores no_test
make CFLAGS="-O2 -fPIC" CXXFLAGS="-O2 -fPIC" DESTDIR="$prefix_dir" install
