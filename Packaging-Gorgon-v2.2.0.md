Packaging on Linux is challenging!!!

[[Debian]]

# Python
* http://toomuchdata.com/2014/02/16/how-to-install-python-on-centos/
* https://www.digitalocean.com/community/tutorials/how-to-set-up-python-2-7-6-and-3-3-3-on-centos-6-4
* https://www.digitalocean.com/community/tutorials/common-python-tools-using-virtualenv-installing-with-pip-and-managing-packages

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
