#!/bin/bash
# SPDX-License-Identifier: GPL-2.0

# Test tml W=1 build failure problem reported[1] by kbuild robot
#
# [1] https://lore.kernel.org/20270101111128.Xss12Sze-lkp@intel.com/

ksft_skip=4

bindir=$(realpath "$(dirname "$0")")

out_dir=${bindir}/$(basename "$0").out
mkdir -p $out_dir

# bindir is supposed to be tools/testing/selftets/damon-tests/ of linux tree
linux_root=$(realpath "${bindir}/../../../../")
cd $linux_root

"${bindir}/enable_damon_config.sh" "./" "$out_dir"
echo "CONFIG_UML=y" >> "${out_dir}/.config"
echo "CONFIG_X86_64=y" >> "${out_dir}/.config"

make "O=${out_dir}" ARCH=um olddefconfig

make "O=${out_dir}" ARCH=um W=1 mm/damon/

exit $?
