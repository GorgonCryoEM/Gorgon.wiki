# CentOS/Scientific Linux

1. 
    ```
    sudo yum groupinstall "Development tools"
    sudo yum install gvim 
    sudo yum install git gitk git-gui 
libboost-all-dev libfftw3-dev freeglut3-dev python-qt4 libqt4-dev python-qt4-gl
    ```


1. install [CMake v3](https://cmake.org/download/)
1. install [patchelf](https://nixos.org/patchelf.html), [download](http://nixos.org/releases/patchelf/patchelf-0.8/)
1. [pyenv](http://amaral-lab.org/resources/guides/pyenv-tutorial), https://github.com/yyuu/pyenv/wiki/Common-build-problems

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
    ```

1. `sudo yum install PyQt4`
1. `make Package`

---

# ~~Installing Python from source~~ or use pyenv
* http://toomuchdata.com/2014/02/16/how-to-install-python-on-centos/
* https://www.digitalocean.com/community/tutorials/how-to-set-up-python-2-7-6-and-3-3-3-on-centos-6-4
* https://www.digitalocean.com/community/tutorials/common-python-tools-using-virtualenv-installing-with-pip-and-managing-packages
