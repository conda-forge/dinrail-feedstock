@echo on
setlocal enabledelayedexpansion

cmake -S bindings -B build-dinrail-python -GNinja %CMAKE_ARGS% ^
  -DCMAKE_BUILD_TYPE=Release ^
  "-DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX%" ^
  "-DPython3_EXECUTABLE=%PYTHON%" ^
  "-DDINRAIL_PYTHON_INSTALL_DIR=%SP_DIR%" ^
  -DBUILD_SHARED_LIBS=ON ^
  -DBUILD_TESTING=OFF
if errorlevel 1 exit /b 1
cmake --build build-dinrail-python
if errorlevel 1 exit /b 1
cmake --install build-dinrail-python
if errorlevel 1 exit /b 1
