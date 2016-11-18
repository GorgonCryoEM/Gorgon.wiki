1. **Download and install** [Anaconda](https://www.continuum.io/downloads) `(>300M)` or [Miniconda](http://conda.pydata.org/miniconda.html) `(~30-50M)`.
  1. If Miniconda was installed, you may need this additional step (non-Windows):

    `source ~/.bash_profile`

2. **Add channels**: In a terminal,
    ```
    conda config --add channels GorgonCryoEM
    conda config --add channels GorgonCryoEM/label/dependency
    conda config --add channels conda-forge
    ```

3. **Install Gorgon**: Run
  ```
  conda install gorgon
  ```

4. Alternative one-line installation command:
  ```
  conda install gorgon -c GorgonCryoEM \
  -c GorgonCryoEM/label/dependency -c conda-forge
  ```

5. **Run Gorgon**: Available commands are
  ```
  gorgon-skeletonize
  gorgon-filter
  gorgon-sse-hunter
  gorgon-sse-correspondence
  gorgon-gui
  ```

5. **Command information**: Run any command with option `-h` for available options and other information.