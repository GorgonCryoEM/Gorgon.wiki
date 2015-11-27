# CentOS/Scientific Linux

1. 
    ```
    sudo yum groupinstall "Development tools"
    sudo yum install gvim 
    sudo yum install git gitk git-gui boost-devel fftw-devel freeglut-devel PyQt4
    ```

1. install [CMake v3](https://cmake.org/download/)

    ---

    This should be sufficient for development purposes. Rest is for packaging and distribution. pyenv is needed to make pyinstaller work. pyinstaller doesn't work when run through python v2.6.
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
1. PyQt4 built against Python v2.7, [[Build from source: PyQt4]]

1. 
    ```
pyenv virtualenv 2.7.10 venv
pyenv activate venv
make Package
    ```
