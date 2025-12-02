#!/usr/bin/env bash
set -e
set -x
script_dir=$(dirname "$0")
cwd=`pwd`

vtk_dir=$1

if [ -d $vtk_dir ]; then
    cd $vtk_dir
    mkdir -p build
    cd build
    cmake .. \
	-DCMAKE_INSTALL_PREFIX=../install \
	-DCMAKE_BUILD_TYPE=Release \
	-DCMAKE_C_COMPILER=/usr/bin/gcc \
	-DCMAKE_CXX_COMPILER=/usr/bin/g++ \
	-DBUILD_EXAMPLES=OFF \
	-DBUILD_SHARED_LIBS=OFF \
	-DBUILD_TESTING=OFF
    n=`nproc --ignore 1`
    make -j $n install
    cd $cwd
fi
