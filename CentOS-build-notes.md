https://github.com/GorgonCryoEM/Gorgon/issues/16

1. yum groupinstall "Developer Tools"
1. yum install
1. install Python 2.7 from source
  1. ```yum groupinstall "Development tools"
yum install zlib-devel bzip2-devel openssl-devel ncurses-devel sqlite-devel readline-devel tk-devel gdbm-devel db4-devel libpcap-devel xz-devel```
  1. ``include ld.so.conf.d/*.conf
/usr/local/lib``
1. install pip
1. pip install PyOpenGL
1. build Qt4
  1.  ```./configure -confirm-license -opensource -shared -fast -largefile -largefile -no-audio-backend -no-phonon -no-phonon-backend -no-webkit -no-javascript-jit -no-script -no-scripttools -no-xvideo -no-xsync -no-xinerama``` (see ./configure -help)
  1. gmake -j2
  1. sudo gmake install
1. build SIP
1. build PyQt4
  1. http://stackoverflow.com/a/27922827
  1. ``/usr/local/bin/python configure-ng.py --confirm-license -q /usr/bin/qmake-qt4 --assume-shared``

Refs:
http://toomuchdata.com/2014/02/16/how-to-install-python-on-centos/
https://www.digitalocean.com/community/tutorials/how-to-set-up-python-2-7-6-and-3-3-3-on-centos-6-4
https://www.digitalocean.com/community/tutorials/how-to-set-up-python-2-7-6-and-3-3-3-on-centos-6-4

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
run post-pyinstaller.sh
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