#!/usr/bin/env bash
# Extract a05s_ofox_tree.zip (from release "tmp") into this branch and push it.
set -e
cd "$(git rev-parse --show-toplevel)"
gh release download tmp -p a05s_ofox_tree.zip -D /tmp --clobber
unzip -oq /tmp/a05s_ofox_tree.zip -d /tmp
cp -a /tmp/a05s/. .
rm -f unpack.sh
git add -A -f
git commit -m "a05s: initial OrangeFox device tree"
git push origin fox_12.1
gh release delete tmp --cleanup-tag -y
echo BERHASIL
