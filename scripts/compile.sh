#!/usr/bin/env bash
set -e
#set -x
script_dir=$(dirname "$0")
cwd=`pwd`

vtk_release="9.5"
vtk_debugfix="2"
vtk_version="$vtk_release.$vtk_debugfix"
vtk_dir_prefix="VTK"
outputdir=$2
source ${script_dir}/dwn_vtk.sh $vtk_dir_prefix $vtk_release $vtk_version $outputdir
vtk_dir="$outputdir/$vtk_dir_prefix-$vtk_version"
source ${script_dir}/build_vtk.sh $vtk_dir

old_method=true
if [[ "$old_method" == true ]]; then
    # use a hardcoded version of itk, downloaded
    # as a tar ball and compiled from source
    itk_version="5.4.5"
    itk_dir_prefix="InsightToolkit"
    source ${script_dir}/dwn_itk.sh $itk_dir_prefix $itk_version $outputdir

    itk_dir="$outputdir/$itk_dir_prefix-$itk_version"
else
    # use git submodule checkout version of itk,
    # needs to have added itk as git submodule deps/ITK
    itk_dir="deps/ITK"
fi

# build dependencies
build_script=$1
source $build_script $itk_dir

# make c3d
mkdir -p $outputdir/build
cd $outputdir/build
cmake $cwd/deps/greedy/ \
-DCMAKE_INSTALL_PREFIX=../install \
-DCMAKE_BUILD_TYPE=Release \
-DCMAKE_C_COMPILER=/usr/bin/gcc \
-DCMAKE_CXX_COMPILER=/usr/bin/g++ \
-DCMAKE_CXX_FLAGS="-fpermissive" \
-DCMAKE_EXE_LINKER_FLAGS="-static" \
-DVTK_DIR=$cwd/$vtk_dir/build \
-DITK_DIR=$cwd/$itk_dir/build

n=`nproc`
make -j $n install
cd $cwd
