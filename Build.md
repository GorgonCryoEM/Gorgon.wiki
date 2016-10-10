## Build and Install

- [Download and install Anaconda](https://www.continuum.io/downloads)

- In a terminal run:
  ```
  $ conda build <path to repository> -c GorgonCryoEM/label/dev \
  -c GorgonCryoEM/label/dependency -c conda-forge
  
  $ conda install --use-local gorgon -c GorgonCryoEM/label/dev \
  -c GorgonCryoEM/label/dependency -c conda-forge
  ```
