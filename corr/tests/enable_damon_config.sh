#!/bin/bash
# SPDX-License-Identifier: GPL-2.0

if [ $# -ne 2 ]
then
	echo "Usage: $0 <linux dir> <build dir>"
	exit 1
fi

linux_dir=$1
build_dir=$2

damon_configs=$(git -C "$linux_dir" grep "^config DAMON" mm/damon/ | \
	awk '{print $2}')
damon_configs+=$(git -C "$linux_dir" grep "^config DAMON" samples/damon/ | \
	awk '{print $2}')

for config in $damon_configs
do
	echo "CONFIG_${config}=y" | tee -a "${build_dir}/.config"
done
