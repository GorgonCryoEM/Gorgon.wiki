- [Download and install Anaconda](https://www.continuum.io/downloads)

- In a terminal run:
  ```
  $ conda build <path to repository> -c GorgonCryoEM \
  -c GorgonCryoEM/label/dependency -c conda-forge
  
  $ conda install --use-local gorgon -c GorgonCryoEM \
  -c GorgonCryoEM/label/dependency -c conda-forge
  ```

- Or, add `GorgonCryoEM`, `GorgonCryoEM/label/dependency` and `conda-forge` to your channels once:

  ```
  $ conda config --add channels conda-forge GorgonCryoEM/label/dependency GorgonCryoEM
  ```
  and, then just run:
  ```
  $ conda build <path to repository>  
  $ conda install --use-local gorgon
  ```
