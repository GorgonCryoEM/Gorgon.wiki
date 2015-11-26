Packaging on Linux is challenging!!!

# CentOS/Scientific Linux

1. 
    ```
    sudo yum groupinstall "Development tools"
    sudo yum install git gvim 
    ```

1. install [CMake v3](https://cmake.org/download/)
1. install [patchelf](https://nixos.org/patchelf.html), [download](http://nixos.org/releases/patchelf/patchelf-0.8/)

1. [pyenv](http://amaral-lab.org/resources/guides/pyenv-tutorial)
  * https://github.com/yyuu/pyenv/wiki/Common-build-problems

    `yum install zlib-devel bzip2 bzip2-devel readline-devel sqlite sqlite-devel openssl-devel`
    ```
curl -L https://raw.githubusercontent.com/yyuu/pyenv-installer/master/bin/pyenv-installer | bash
pyenv global
pyenv versions
CONFIGURE_OPTS=--enable-shared pyenv install 2.7.10
pyenv global 2.7.10
pyenv virtualenv 2.7.10 venv
pyenv activate venv
pyenv deactivate
pip install --upgrade pip virtualenv pyopengl pyinstaller

sudo yum install PyQt4
    ```
1. `make Package`

# Debian 6

1. `sudo apt-get install vim-gui-common`
1. `sudo apt-get install git gitk git-gui libboost-all-dev libfftw3-dev freeglut3-dev python-qt4 libqt4-dev python-qt4-gl`
1. install [CMake v3](https://cmake.org/download/)

    **Problem:**
    ```
gorgon@debian:~/workspace/build$ Traceback (most recent call last):
  File "/home/gorgon/workspace/build/run/camera.py", line 449, in mousePressEvent
    self.processMouseDown(self.pickObject(self.mouseDownPoint.x(), self.mouseDownPoint.y()), event)   
  File "/home/gorgon/workspace/build/run/camera.py", line 284, in processMouseDown
    for hit_record in mouseHits:
TypeError: 'int' object is not iterable
Traceback (most recent call last):
  File "/home/gorgon/workspace/build/run/camera.py", line 458, in mouseReleaseEvent
    self.processMouseClick(self.pickObject(self.mouseUpPoint.x(), self.mouseUpPoint.y()), event, self.mouseLeftPressed, self.mouseMidPressed, self.mouseRightPressed)
  File "/home/gorgon/workspace/build/run/camera.py", line 301, in processMouseClick
    for hit_record in mouseHits:
TypeError: 'int' object is not iterable
    ```
   **Fix:** If on VirtualBox on Mac, disable **3D accelaration**.


    This should be sufficient for development purposes. Rest is for packaging and distribution. pyenv is needed to make pyinstaller work. pyinstaller doesn't work when run through python v2.6.
1. [pyenv](http://amaral-lab.org/resources/guides/pyenv-tutorial)
  * https://github.com/yyuu/pyenv/wiki/Common-build-problems

    `sudo apt-get install -y make build-essential libssl-dev zlib1g-dev libbz2-dev libreadline-dev libsqlite3-dev wget curl llvm libncurses5-dev`
    ```
curl -L https://raw.githubusercontent.com/yyuu/pyenv-installer/master/bin/pyenv-installer | bash
pyenv global
pyenv versions
CONFIGURE_OPTS=--enable-shared pyenv install 2.7.10
pyenv global 2.7.10
pyenv virtualenv 2.7.10 venv
pyenv activate venv
pyenv deactivate
pip install --upgrade pip virtualenv pyopengl pyinstaller
    ```
1. PyQt4 built against Python v2.7, [[Notes:-build-from-source:-Python,-PyQt4...]]
1. install [patchelf](https://nixos.org/patchelf.html), [download](http://nixos.org/releases/patchelf/patchelf-0.8/)

---

[[Notes:-build-from-source:-Python,-PyQt4...]]

---

### Packaging
- http://www.reddit.com/r/Python/comments/26fw6y/building_a_cmake_c_application_with_python/
  - https://bloerg.net/2012/11/10/cmake-and-distutils.html
- http://stackoverflow.com/questions/18360245/python-c-compiling-shared-library-with-cmake-and-installing-with-distutils
- http://stackoverflow.com/questions/2339679/what-are-the-differences-between-so-and-dylib-on-osx
   - http://web.archive.org/web/20110720003722/http://www.fortran-2000.com/ArnaudRecipes/sharedlib.html
- http://stackoverflow.com/a/30360028 **step7**
- https://csl.name/post/c-functions-python/
