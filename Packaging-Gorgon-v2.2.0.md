Packaging on Linux is challenging!!!

# CentOS/Scientific Linux

```
sudo yum groupinstall "Development tools"
sudo yum install git gvim 
```
[pyenv](http://amaral-lab.org/resources/guides/pyenv-tutorial)
```
curl -L https://raw.githubusercontent.com/yyuu/pyenv-installer/master/bin/pyenv-installer | bash
pyenv global
pyenv versions
pyenv install 2.7.10
pyenv global 2.7.10
pyenv virtualenv 2.7.10 venv
pyenv activate venv
pyenv deactivate
pip install --upgrade pip virtualenv pyopengl pyinstaller

sudo yum install PyQt4
```

install [patchelf](https://nixos.org/patchelf.html)

[[post-pyinstaller.sh]]
`sh post-pyinstaller.sh`

---

From https://github.com/GorgonCryoEM/Gorgon/issues/61

### Packaging
    * http://s.sudre.free.fr/Stuff/PackageMaker_Howto.html
    * https://wiki.python.org/moin/CheeseShopTutorial
    * https://packaging.python.org/en/latest/distributing.html

### References to evaluate for packaging:
 - [ ] http://www.reddit.com/r/Python/comments/26fw6y/building_a_cmake_c_application_with_python/
 - [ ] http://stackoverflow.com/questions/18360245/python-c-compiling-shared-library-with-cmake-and-installing-with-distutils
 - [ ] http://stackoverflow.com/questions/2444701/distribute-pre-compiled-python-extension-module-with-distutils
 - [ ] https://docs.python.org/2/distutils/setupscript.html#installing-package-data
 - [ ] https://docs.python.org/2/distutils/sourcedist.html#specifying-the-files-to-distribute
 - [ ] http://bloerg.net/2012/11/10/cmake-and-distutils.html
 - [ ] https://docs.python.org/2/extending/building.html#building
 - [ ] http://stackoverflow.com/questions/2339679/what-are-the-differences-between-so-and-dylib-on-osx
    - [ ] http://web.archive.org/web/20110720003722/http://www.fortran-2000.com/ArnaudRecipes/sharedlib.html
 - [ ] http://stackoverflow.com/a/30360028 **step7**
 - [ ] https://csl.name/post/c-functions-python/
 - [ ] http://stackoverflow.com/questions/26040185/how-to-compile-a-python-importable-library-on-osx-with-autotools **not answered**