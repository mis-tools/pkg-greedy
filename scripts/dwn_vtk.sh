#!/usr/bin/env bash
set -e
#set -x

cwd=`pwd`
vtk_dir_prefix=$1
vtk_release=$2
vtk_version=$3
outputdir=$4
vtk_dir="$outputdir/$vtk_dir_prefix-$vtk_version"
vtk_pkg="$vtk_dir_prefix-$vtk_version.tar.gz"

url=https://vtk.org/files/release/$vtk_release
if [ ! -f $vtk_pkg ]; then
 wget $url/$vtk_dir_prefix-$vtk_version.tar.gz
fi
# md5sum $vtk_pkg > $vtk_pkg.md5sum
md5sum -c $vtk_pkg.md5sum

if [ ! -d $vtk_dir ]; then
	mkdir -p ${vtk_dir}
	tar -zxf ${vtk_pkg} --directory ${vtk_dir} --strip-components=1
fi
