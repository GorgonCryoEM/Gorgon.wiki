_**This page is a draft**_

## CMake
New CMake targets need to be changed. pyGORGON and pygorgon are treated as the same.

## x32
When NVIDIA's glut is installed CMake finds it and everything works

## x64
At some point there was need to give the linker a flag, /NODEFAULTLIB:glut32 (or similar). Visual Studio for 64bit needed it. Now (12/10/15) it seems not to be needed and Gorgon build doesn't complain. But, there are other problems.

1. 64bit libraries are needed for python, boost, fftw3f, glut. Also, PyQt4 and PyOpenGL in python.
1. NVIDIA's Cg seems to be 32bit only, so during linking symbol errors are emitted.
1. This can be solved by using freeglut.
  1. When glut32.lib is used, it complains that it can't find freeglut.lib.
  1. When CMake is pointed to freeglut.lib, it builds.
  1. When running gorgon.pyw after build completes, freeglut.dll needs to be copied manually into folder run. boost_python_xxx.dll and libfftw3f_xxx.dll are installed by CMake.
  1. After these steps Gorgon runs, but crashes complaining about calling glut_something function before glutInit is called.

Briefly, **no** 64bit for Windows, **only 32bit support** for binaries and building from source!