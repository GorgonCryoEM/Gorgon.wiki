:warning: **Under Construction**

---

Gorgon code is written in [Python](https://www.python.org/) and [C++](https://isocpp.org/get-started). There are required software packages that both, Python and C++, portions of the code depend on. C++ dependencies need to be installed before compilation of the C++ part. Due to Python's dynamic nature, Python dependencies are not needed until Gorgon is started by the user. Assuming all the dependencies are installed, C++ code is compiled into a shared library and, if necessary, renamed, so it can be imported as a Python module. Beyond the trivial renaming, the real work of making C++ and Python play nicely, is done by [Boost's](http://www.boost.org/) Python library, [Boost.Python](http://www.boost.org/doc/libs/1_59_0/libs/python/doc/index.html). And, finally ... , actually, before anything else, the tools such as compiler and version control software are required.

Following is the list of requirements and step-by-step instructions. Note that, the specific packages listed are not necessarily the full and complete list, but they, probably, have been used successfully.

Using package managers such as **[MacPorts](https://www.macports.org/install.php)/[Homebrew](http://brew.sh/)/[Fink](http://www.finkproject.org/)** (Mac), **yum** (Fedora, CentOS, Scientific Linux), **apt-get** (Ubuntu, Debian) is recommended.

# Tools (Software) Required

1. [**Git**](https://git-scm.com/downloads)
  * [Gui](https://git-scm.com/downloads/guis): Git comes with [gitk](https://git-scm.com/docs/gitk) and [git-gui](https://git-scm.com/docs/git-gui), but you may, still, have to install them separately. (**recommended**)
1. **Compiler**
  * XCode (Mac)
  * Visual Studio (Windows)
  * gcc-g++
  * clang++
  * ...
1. **CMake v3:** Use a package manager or go [here](https://cmake.org/download/). Make sure the version is at least **3.0**.

# Build (C++) Dependencies

1. **Python 2.7:** Python mostly comes installed with the system. If not, you can download it for [Windows](https://www.python.org/downloads/release/python-2710/) or for alternative installations go [here](https://www.python.org/downloads/).
1. **Boost:** [Windows](http://sourceforge.net/projects/boost/files/boost-binaries/) or [boost.org](http://www.boost.org/users/download/).
1. **FFTW3F:** [Windows](http://www.fftw.org/install/windows.html) or [fftw.org](http://www.fftw.org/download.html).
1. **GLUT:** GLUT comes installed with the system on Mac. For Linux, use package managers to install freeglut or go to [FreeGLUT](http://www.transmissionzero.co.uk/software/freeglut-devel/). For Windows [here](http://web.eecs.umich.edu/~sugih/courses/eecs487/glut-howto/#win) or [the NVIDIA link on that page](https://developer.nvidia.com/cg-toolkit-download), or [FreeGLUT](http://www.transmissionzero.co.uk/software/freeglut-devel/).

# Run (Python) Dependencies

See [this guide, Installing Packages](http://python-packaging-user-guide.readthedocs.org/en/latest/installing/), for installing packages/modules in Python.

1. **QT4:** Use a package manager or go [here](http://download.qt.io/archive/qt/4.8/4.8.6/).
1. **PyQT4/SIP:** Use a package manager or go [here](https://www.riverbankcomputing.com/software/pyqt/download).
1. **pip:** pip is not required to run Gorgon, but is used to install PyOpenGL. Get it [here](https://bootstrap.pypa.io/get-pip.py). (**recommended**)
1. **PyOpenGL:** `pip install pyopengl`. 

    Rest of the items are optional, but recommended. Follow the links or read more [here, Installing Packages](http://python-packaging-user-guide.readthedocs.org/en/latest/installing/).
1. [**pyenv**](http://amaral-lab.org/resources/guides/pyenv-tutorial#pyenvSuiteInstaller) (**recommended**)
1. [**virtualenv**](docs.python-guide.org/en/latest/dev/virtualenvs/) (**recommended**)
1. Required for packaging and distribution (**recommended**)
  1. py2app (Mac)
  1. py2exe (Windows)
  1. PyInstaller (Linux)

# Instructions
All the steps necessary to setup the development environment for Gorgon are handled by [CMake](https://cmake.org/). CMake generates configuration files for the native build tools and supports various tools, Unix Makefiles, Visual Studio solutions, Eclipse projects... More details [here](https://cmake.org/cmake/help/latest/manual/cmake-generators.7.html). After this configuration step, it is possible to build and run Gorgon using the native tools and IDEs or use CMake command-line commands.

## Configure

CMake recommends 'out-of-source' builds where the build-tree is outside the source directory as opposed to 'in-source builds where build is performed within the source directory.

In the build-tree, run

```cmake-gui <source directory>```

This will bring up a CMake window. Press `Configure` and select the generator you would like to use. If all the dependencies are found successfully, press `Generate`. If any dependencies are missing or not found by CMake, it will complain and tell you what's missing. In that case, you will have to point CMake to where include directories and library files are located. After, resolving all `NOTFOUND` complaints and configuring other settings if desired repeat `Configure` and `Generate` steps.

After the initial configuration, if any CMake related options/settings are modified, it should be enough to simply
run `cmake <source directory>` or repeat `Configure` and `Generate` steps on the Gui window.

An alternative is to run `ccmake <source directory>`, which will run CMake in a terminal instead of starting a Gui window.

A successful configuration step will produce _**targets**_ that perform _**build**_, _**install**_ and _**package**_ steps. Here are the target names for Gorgon.

| Step | Target |
|------|--------|
| build | pyGORGON |
| install | Gorgon |
| package | Package |

Targets are the way to tell tools which step to do. The detailed instructions using CMake, Make and Visual Studio are listed below. 

## Build

* **CMake:** `cmake <source directory>` or `cmake --build <build directory> --config Release --target pyGORGON`
* **Make:** `make`
* **Visual Studio:** Right-click 'pyGORGON' and click 'Build'

This step compiles Gorgon C++ code and places the libraries in `lib/x32` or `lib/x64` under the build-tree.

## Install

* **CMake:** `cmake --build <build directory> --config Release --target Gorgon`
* **Make:** `make Gorgon`
* **Visual Studio:** Right-click 'Gorgon' and click 'Build'

This step copies Gorgon Python code, the compiled libraries and other libraries, if needed, into `run` under the build-tree. Gorgon can be run in directory `run` by running
```
python gorgon.pyw
```
or by giving python the full path pointing to `gorgon.pyw`.
```
python <path-to-run-directory>/gorgon.pyw
```

## Package

* **CMake:** `cmake --build <build directory> --config Release --target Package`
* **Make:** `make Gorgon`
* **Visual Studio:** Right-click 'Package' and click 'Build'

This step packages Gorgon into a stand-alone directory named `dist` under the build-tree. Packaged Gorgon can be run from command-line as a regular executable or by double-clicking the executable. The difference of this step with the previous, install, step is that the stand-alone directory can be distributed and is expected to work on any machine running the same OS that Gorgon was packaged on. Thus, this step is not of much importance to developers in general. The install step already produces a working Gorgon.


## CMake and Make equivalents
| Make | CMake | Product |
|------|-------|-------|
| `make rebuild_cache` | `cmake \<source directory or existing build directory\>` | native tool files (Makefile, Visual Studio *.sln, ... ) |
| `make`              | `cmake --build <build directory> --config Release` | `pyGORGON` library |
| `make Gorgon`       | `cmake --build <build directory> --config Release --target Gorgon` | folder `run` where Gorgon can be run from command-line |
| `make Package`      | `cmake --build <build directory> --config Release --target Package` | folder `dist` where Gorgon is packaged and ready for distribution |
| `make help`         | ------ | prints available targets |
