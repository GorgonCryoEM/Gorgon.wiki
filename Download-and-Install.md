1. **Download and install** [Anaconda](https://www.continuum.io/downloads) `(>300M)` or [Miniconda](http://conda.pydata.org/miniconda.html) `(~30-50M)`.

2. **Add channels**: In a terminal,
  1. Run:
    ```
    $ conda install gorgon -c GorgonCryoEM \
    -c GorgonCryoEM/label/dependency -c conda-forge
    ```

  2. Or, add `GorgonCryoEM`, `GorgonCryoEM/label/dependency` and `conda-forge` to your channels once:

    ```
    $ conda config --add channels GorgonCryoEM
    $ conda config --add channels GorgonCryoEM/label/dependency
    $ conda config --add channels conda-forge
    ```
3. **Install Gorgon**: Run
  ```
  $ conda install gorgon
  ```

4. **Run Gorgon**: Available commands are
  ```
  $ gorgon
  $ gorgon-sse-hunter
  $ gorgon-sse-correspondence
  $ gorgon-gui
  ```

5. **Command information**: Run any command with option `-h` for available options and other information.