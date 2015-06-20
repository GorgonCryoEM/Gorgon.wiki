**TODO**: Document build & packaging procedure by following [issue 43](../issues/43)
---

# Windows [issue 3](../issues/#3)
## 32-bit
1. Excluded OpenGL when using pye2xe
1. Copied from python site-settings the whole folder into site-settings (?) or upper level (?)
1. added platform check related code into gorgon.pyw
```
Error	1	error LNK1104: cannot open file 'libboost_serialization-vc110-mt-1_57.lib'	C:\Gorgon\build-VS\LINK	pyGORGON
```

## 64-bit

# Mac [issue 15](../issues/#15)
:warning: Used MacPorts python :warning: 

### References to evaluate for packaging:
 - [ ] http://www.reddit.com/r/Python/comments/26fw6y/building_a_cmake_c_application_with_python/
 - [ ] http://stackoverflow.com/questions/18360245/python-c-compiling-shared-library-with-cmake-and-installing-with-distutils
 - [ ] http://stackoverflow.com/questions/2444701/distribute-pre-compiled-python-extension-module-with-distutils
 - [ ] https://docs.python.org/2/distutils/setupscript.html#installing-package-data
 - [ ] https://docs.python.org/2/distutils/sourcedist.html#specifying-the-files-to-distribute
 - [ ] http://bloerg.net/2012/11/10/cmake-and-distutils.html
 - [ ] https://docs.python.org/2/extending/building.html#building


### Dependencies
1. PyQt4: SIP is taken care of as dependency of PyQt4

## 10.10
```sh
python _buildExecutableDarwin.py py2app
cd dist/gorgon.app/Contents/Resources/lib/python2.7/lib-dynload/
mv libpyGORGON.dylib libpyGORGON.so
```
## 10.8
```sh
ln -s /Users/tunaydurmaz/Files/eclipse_workspace/workspace_work/build-Gorgon/lib/x64/libpyGORGON.dylib
mv libpyGORGON.dylib libpyGORGON.so
ln -s /Users/tunaydurmaz/Files/eclipse_workspace/workspace_work/gitGorgonGithub/ExternalLibraries/boost/lib/libboost_python.dylib
ln -s /Users/tunaydurmaz/Files/eclipse_workspace/workspace_work/gitGorgonGithub/ExternalLibraries/FFTW/fftw-3.3.4-MacOSX_10.10/lib/libfftw3f.dylib
python gorgon.pyw
```
```
Traceback (most recent call last):
  File "gorgon.pyw", line 23, in <module>
    from main_window_form import MainWindowForm
  File "/Users/tunaydurmaz/Files/eclipse_workspace/workspace_work/gitGorgonGithub/Gorgon/src_py/main_window_form.py", line 10, in <module>
    from window_manager import WindowManager
  File "/Users/tunaydurmaz/Files/eclipse_workspace/workspace_work/gitGorgonGithub/Gorgon/src_py/window_manager.py", line 8, in <module>
    from camera import Camera
  File "/Users/tunaydurmaz/Files/eclipse_workspace/workspace_work/gitGorgonGithub/Gorgon/src_py/camera.py", line 10, in <module>
    from libpyGORGON import Vector3DFloat
ImportError: dlopen(/Users/tunaydurmaz/Files/eclipse_workspace/workspace_work/gitGorgonGithub/Gorgon/src_py/libpyGORGON.so, 2): Library not loaded: /Users/durmaz/Files/eclipse_workspace/workspace_work/gitGorgonBitBucket/ExternalLibraries/FFTW/fftw-3.3.4-source/../Mac/lib/libfftw3f.3.dylib
  Referenced from: /Users/tunaydurmaz/Files/eclipse_workspace/workspace_work/gitGorgonGithub/Gorgon/src_py/libpyGORGON.so
  Reason: image not found
```

## 10.7
```sh
cp ~/Gorgon/lib/libpyGORGON.dylib libpyGORGON.so
cp /opt/local/lib/libboost_python-mt.dylib .
cp /opt/local/lib/libfftw3f.dylib .

rm -rf build/ dist/
python _buildExecutableDarwin.py py2app
```

# Linux [issue 16](../issues/#16)
Used python2.6 on CentOS, python2.7 library (?) was missing
## 32-bit
## 64-bit
