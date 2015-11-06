**TODO**: Document build & packaging procedure by following [issue 43](../issues/43)
---
# Dependencies
1. c++/g++/clang++/XCode/Visual Studio
1. git/gitk/git-gui
1. Python 2.7
1. Boost
1. FFTW3
1. QT4 w/ SDK (?)
1. PyQT4 and SIP (?) [Windows](https://www.riverbankcomputing.com/software/pyqt/download)
1. CMake 3
1. PyOpenGL

## Python
1. [pip](https://bootstrap.pypa.io/get-pip.py)
1. PyOpenGL
1. PyInstaller

# Stages
1. **configure:** make rebuild_cache
1. **build:**     make               : target= libpyGORGON
1. **install:**   make install       : target= install into python, libboost goes where?
1. **package:**   make package

# Windows [issue 3](../issues/3)

# Mac [issue 15](../issues/15)

# Linux [issue 16](../issues/16)
