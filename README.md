# SEM resolution demo for Au nanoparticles

This repository contains MATLAB code for estimating the minimum resolvable distance from SEM images of Au nanoparticles.

## Files
- `Au_autosplit.m`: main MATLAB script
- `input/`: input SEM images
- `output/`: exported figures

## Method
1. Read the cropped grayscale SEM image
2. Threshold the image using a fixed fraction of the global maximum grayscale
3. Remove small connected components
4. Extract particle boundaries
5. Compute the minimum boundary-to-boundary distance between different particles
6. Convert the distance from pixels to nanometers using the given calibration

## Calibration
The scale is set by:
- image width = 36.12 cm
- 7.76 cm = 200 nm

## Main parameter
- `alpha = 0.52`

## Usage
Place the input image in the `input/` folder and run `Au_autosplit.m` in MATLAB.

## Output
The script exports several PNG figures at 300 dpi to the `output/` folder. Here's a demo

![Au demo](Au_demo.png)

## Acknowledgement
This work was carried out as part of *Modern Physics Laboratory II* in School of Physics, Peking University in the Spring 2026 semester. The SEM data were acquired on April 2, 2026 using a FEI Quanta 200F environmental scanning electron microscope (ESEM) at the [Electron Microscopy Laboratory, Peking University](http://eml.pku.edu.cn/?page=index). The author gratefully acknowledges Prof. Tao Wang for his guidance and support.