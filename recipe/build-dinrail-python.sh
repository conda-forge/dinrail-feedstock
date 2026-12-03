#!/usr/bin/env bash
set -euxo pipefail

cmake -S bindings -B build-dinrail-python -GNinja \
  ${CMAKE_ARGS} \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$PREFIX" \
  -DPython3_EXECUTABLE="$PYTHON" \
  -DDINRAIL_PYTHON_INSTALL_DIR="$SP_DIR" \
  -DBUILD_TESTING=OFF
cmake --build build-dinrail-python -j "${CPU_COUNT}"
cmake --install build-dinrail-python
