:warning: **Under Construction**

---

# Dependencies
1. c++/g++/clang++/XCode/Visual Studio
1. git/gitk/git-gui
1. Python 2.7 [Windows](https://www.python.org/downloads/release/python-2710/)
1. Boost [Windows](http://sourceforge.net/projects/boost/files/boost-binaries/) (only python and for Win static serialization are needed)
1. FFTW3 [Windows](http://www.fftw.org/install/windows.html)
1. GLUT [Windows](http://web.eecs.umich.edu/~sugih/courses/eecs487/glut-howto/#win) or the link on that page (https://developer.nvidia.com/cg-toolkit-download) or http://www.transmissionzero.co.uk/software/freeglut-devel/
1. QT4 w/ SDK (?) [Windows](http://download.qt.io/archive/qt/4.8/4.8.6/)
1. PyQT4 and SIP (?) [Windows](https://www.riverbankcomputing.com/software/pyqt/download)
1. CMake 3 [All](https://cmake.org/download/)
1. PyOpenGL

## Python
1. [pip](https://bootstrap.pypa.io/get-pip.py) (**recommended**)
1. [pyenv](http://amaral-lab.org/resources/guides/pyenv-tutorial#pyenvSuiteInstaller) (**recommended**)
1. [virtualenv](docs.python-guide.org/en/latest/dev/virtualenvs/) (**recommended**)
1. PyOpenGL (and maybe PyOpenGL-accelerate)
1. For packaging (**recommended**)
  1. py2app (Mac)
  1. py2exe (Windows)
  1. PyInstaller (Linux)

# Stages
1. **configure:** make rebuild_cache
1. **build:**     make               : target= pyGORGON
1. **install:**   make install       : target= install into python, libboost goes where?
1. **package:**   make Package

# Instructions
``cmake-gui <source directory>`` or ``cmake <source directory>`` or ``ccmake <source directory>``

``cmake --build <build directory> --config Release --target <trgt>``

**trgt:**

1. **pyGORGON:** build step
1. **Gorgon:** install step
1. **Package:** package step

## CMake and Make equivalents
| Make | CMake | Product |
|------|-------|-------|
| `make rebuild_cache` | `cmake \<source directory or existing build directory\>` | native tool files (Makefile, Visual Studio *.sln, ... ) |
| `make`              | `cmake --build <build directory> --config Release` | `pyGORGON` library |
| `make Gorgon`       | `cmake --build <build directory> --config Release --target Gorgon` | folder `run` where Gorgon can be run from command-line |
| `make Package`      | `cmake --build <build directory> --config Release --target Package` | folder `dist` where Gorgon is packaged and ready for distribution |
| `make install`      | ??? | ------ |
| `make help`         | ------ | ------ |
