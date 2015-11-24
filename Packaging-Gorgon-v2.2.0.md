Packaging on Linux is challenging!!!

# CentOS

1. `yum groupinstall "Development tools"`
1. `yum install git gvim `
1. [pyenv](http://amaral-lab.org/resources/guides/pyenv-tutorial)
    ```
    curl -L https://raw.githubusercontent.com/yyuu/pyenv-installer/master/bin/pyenv-installer | bash
    pyenv global
    pyenv versions
    pyenv install 2.7.10
    pyenv global 2.7.10
    pyenv virtualenv 2.7.10 venv
    pyenv activate venv
    pyenv deactivate
    pip install --upgrade pip pyopengl pyinstaller
    ```


From another comment

**TO BE EDITED**
qt4 can be done with package manager
[patchelf](https://nixos.org/patchelf.html)
**Python setup**
pyenv
virtualenv
sip
pyqt4
pyopengl
pyinstaller
run [[post-pyinstaller.sh]]
```
patchelf --set-rpath    '$ORIGIN'       array.so                   
patchelf --set-rpath    '$ORIGIN'       binascii.so                
patchelf --set-rpath    '$ORIGIN'       _bisect.so                 
patchelf --set-rpath    '$ORIGIN'       bz2.so                     
patchelf --set-rpath    '$ORIGIN'       cmath.so                   
patchelf --set-rpath    '$ORIGIN'       _codecs_cn.so              
patchelf --set-rpath    '$ORIGIN'       _codecs_hk.so              
patchelf --set-rpath    '$ORIGIN'       _codecs_iso2022.so         
patchelf --set-rpath    '$ORIGIN'       _codecs_jp.so              
patchelf --set-rpath    '$ORIGIN'       _codecs_kr.so              
patchelf --set-rpath    '$ORIGIN'       _codecs_tw.so              
patchelf --set-rpath    '$ORIGIN'       _collections.so            
patchelf --set-rpath    '$ORIGIN'       cPickle.so                 
patchelf --set-rpath    '$ORIGIN'       cStringIO.so               
patchelf --set-rpath    '$ORIGIN'       _ctypes.so                 
patchelf --set-rpath    '$ORIGIN'       datetime.so                
patchelf --set-rpath    '$ORIGIN'       fcntl.so                   
patchelf --set-rpath    '$ORIGIN'       _functools.so              
patchelf --set-rpath    '$ORIGIN'       _hashlib.so                
patchelf --set-rpath    '$ORIGIN'       _heapq.so                  
patchelf --set-rpath    '$ORIGIN'       _io.so                     
patchelf --set-rpath    '$ORIGIN'       itertools.so               
patchelf --set-rpath    '$ORIGIN'       libpython2.7.so.1.0        
patchelf --set-rpath    '$ORIGIN'       _locale.so                 
patchelf --set-rpath    '$ORIGIN'       math.so                    
patchelf --set-rpath    '$ORIGIN'       _multibytecodec.so         
patchelf --set-rpath    '$ORIGIN'       operator.so                
patchelf --set-rpath    '$ORIGIN'       pyexpat.so                 
patchelf --set-rpath    '$ORIGIN'       _random.so                 
patchelf --set-rpath    '$ORIGIN'       readline.so                
patchelf --set-rpath    '$ORIGIN'       resource.so                
patchelf --set-rpath    '$ORIGIN'       select.so                  
patchelf --set-rpath    '$ORIGIN'       _socket.so                 
patchelf --set-rpath    '$ORIGIN'       _ssl.so                    
patchelf --set-rpath    '$ORIGIN'       strop.so                   
patchelf --set-rpath    '$ORIGIN'       _struct.so                 
patchelf --set-rpath    '$ORIGIN'       termios.so                 
patchelf --set-rpath    '$ORIGIN'       time.so                    
patchelf --set-rpath    '$ORIGIN'       unicodedata.so             
patchelf --set-rpath    '$ORIGIN'       zlib.so                    

rm libX11.so.6
rm libXext.so.6 libXfixes.so.3
rm libXinerama.so.1 libXr*
rm libXcursor.so.1
rm libXi.so.6
rm libXxf86vm.so.1
```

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