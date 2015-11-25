# Python
* http://toomuchdata.com/2014/02/16/how-to-install-python-on-centos/
* https://www.digitalocean.com/community/tutorials/how-to-set-up-python-2-7-6-and-3-3-3-on-centos-6-4
* https://www.digitalocean.com/community/tutorials/common-python-tools-using-virtualenv-installing-with-pip-and-managing-packages

# PyQt4
1. build Qt4 from source
    1. ```./configure -confirm-license -opensource -shared -fast -largefile -largefile -no-audio-backend -no-phonon -no-phonon-backend -no-webkit -no-javascript-jit -no-script -no-scripttools -no-xvideo -no-xsync -no-xinerama``` (see ./configure -help)
    1. gmake -j2
    1. sudo gmake install
1. build SIP
1. build PyQt4
  1. http://stackoverflow.com/a/27922827
  1. ``/usr/local/bin/python configure-ng.py --confirm-license -q /usr/bin/qmake-qt4 --assume-shared``
