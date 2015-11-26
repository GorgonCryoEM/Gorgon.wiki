# PyQt4

1. 
    ```
    pyenv virtualenv 2.7.10 venv
    pyenv activate venv
    ```

1. ~~build Qt4 from source~~ Not needed to be built from source, package managers are **recommended**!
    1. ~~```./configure -confirm-license -opensource -shared -fast -largefile -largefile -no-audio-backend -no-phonon -no-phonon-backend -no-webkit -no-javascript-jit -no-script -no-scripttools -no-xvideo -no-xsync -no-xinerama``` (see ./configure -help)~~
    1. ~~gmake -j2~~
    1. ~~sudo gmake install~~
1. build SIP https://www.riverbankcomputing.com/software/sip/download
    ```
python configure.py
make
make install
    ```

1. build PyQt4 https://www.riverbankcomputing.com/software/pyqt/download
  1. http://stackoverflow.com/a/27922827
  1. ``/usr/local/bin/python configure-ng.py --confirm-license -q /usr/bin/qmake-qt4 --assume-shared``

  1. 
    ```
python configure-ng.py --confirm-license -e Qt -e QtCore -e QtGui -e QtOpenGL -e QtHelp -e QtTest -e QtDesigner
    ```
  1. 
    ```
grep PrintCurrentPage -R *
gvim -o QtGui/sipQtGuiQAbstractPrintDialog.cpp QtGui/sipAPIQtGui.h
    ```
    and delete lines containing `PrintCurrentPage`
  1. 
    ```
    make
    make install
      ```
