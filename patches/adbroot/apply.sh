#!/bin/bash
P=$(dirname "$(realpath "$0")")
cd ~/crdroid || exit 1
for e in build/soong:soong system/core:core vendor/lineage:vendor device/lineage/sepolicy:sepolicy; do
  repo=${e%:*}; patch=$P/${e#*:}.patch
  if git -C $repo apply -R --check $patch 2>/dev/null; then
    echo "$repo : deja applique"
  elif git -C $repo apply $patch; then
    echo "$repo : OK"
  else
    echo "$repo : ECHEC"; exit 1
  fi
done
