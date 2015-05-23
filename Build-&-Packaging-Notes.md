# Windows
## 32-bit
* [ ] Excluded OpenGL when using pye2xe
* [ ] Copied from python site-settings the whole folder into site-settings (?) or upper level (?)
* [ ] added platform check related code into gorgon.pyw

## 64-bit

# Mac
:warning: Used MacPorts python :warning: 
## 10.10
```sh
python _buildExecutableDarwin.py py2app
cd dist/gorgon.app/Contents/Resources/lib/python2.7/lib-dynload/
mv libpyGORGON.dylib libpyGORGON.so
```
## 10.7
```sh
cp ~/Gorgon/lib/libpyGORGON.dylib libpyGORGON.so
cp /opt/local/lib/libboost_python-mt.dylib .
cp /opt/local/lib/libfftw3f.dylib .

rm -rf build/ dist/
python _buildExecutableDarwin.py py2app
```

# Linux
Used python2.6 on CentOS, python2.7 library (?) was missing
## 32-bit
## 64-bit
