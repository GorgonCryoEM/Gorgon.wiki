- [Download and install Anaconda](https://www.continuum.io/downloads)

- In a terminal run:
  ```
  $ conda install gorgon -c GorgonCryoEM \
  -c GorgonCryoEM/label/dependency -c conda-forge
  ```

- Or, add `GorgonCryoEM`, `GorgonCryoEM/label/dependency` and `conda-forge` to your channels once:

  ```
  $ conda config --add channels conda-forge GorgonCryoEM/label/dependency GorgonCryoEM
  ```
  and, then just run:
  ```
  $ conda install gorgon
  ```

- Available commands
  ```
  $ gorgon
  $ gorgon-sse-hunter
  $ gorgon-sse-correspondence
  $ gorgon-gui
  ```
