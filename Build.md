[![Gorgon](http://gorgon.wustl.edu/images/banner.png)](http://gorgon.wustl.edu/)
# Gorgon (v3.0-alpha) Wiki!

Gorgon is an interactive molecular modeling system specifically geared towards cryo-EM and other low resolution structures of macromolecular complexes. The long term goal of the gorgon project is to be able to address every part of the molecular modeling pipeline starting from the initial volumetric reconstruction of the complex all the way to the final placement of each individual atom. [More details.](http://gorgon.wustl.edu/index.php)

---

## Build and Install

- [Download and install Anaconda](https://www.continuum.io/downloads)

- In a terminal run:
  ```
  $ conda build <path to repository> -c GorgonCryoEM/label/dev \
  -c GorgonCryoEM/label/dependency -c conda-forge
  
  $ conda install --use-local gorgon -c GorgonCryoEM/label/dev \
  -c GorgonCryoEM/label/dependency -c conda-forge
  ```

## Other Downloads

[Gorgon Website (for sample data, publications, and others)](http://gorgon.wustl.edu/pages/download.php)

## Documentation and Help

[GitHub Wiki (for help on coding and building)](https://github.com/GorgonCryoEM/Gorgon/wiki)

[Gorgon Website (for help on using the software and academic papers)](http://gorgon.wustl.edu)

## Bugs, Requests and Suggestions

Submit a bug report or a feature request on [GitHub](https://github.com/GorgonCryoEM/Gorgon/issues/new).

### Contact Us

If you want to get in touch, drop a line [here](http://gorgon.wustl.edu/pages/contactUs.php).
