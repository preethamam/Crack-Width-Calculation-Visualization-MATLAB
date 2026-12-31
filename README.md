# Introduction
[![View Crack width calculation and visualization on File Exchange](https://www.mathworks.com/matlabcentral/images/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/176438-crack-width-calculation-and-visualization) [![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=preethamam/Crack-Width-Calculation-Visualization-MATLAB) 

Calculates the crack width based on the ellipse major axis orientation and Bresenham line traversing and follows a comprehensive visualization code.

# Features
- Crack width at every centerline pixel, measured perpendicular to the crack, and total crack length
- Maximum, minimum, average, standard deviation and RMS of the width, written to a text file
- Smoothing along each crack branch, so different cracks and branches are never mixed
- Removal of false, overly long width lines at crack junctions
- Width as a pixel count or as a true distance
- Smooth crack width map that covers the whole crack area, on a black or white background
- Four centerline methods, plus plots of the width distribution, crack angles and boundaries

# Quick Pipeline Visualization
## Example: Crack width visualization
| Crack |  Distance map |
| ------------- | ------------- |
| ![](assets/crack.png) | ![](assets/thumbnail_01.png) |
| Crack width   | Crack closeup |
| ![](assets/thumbnail_02.png) | ![](assets/thumbnail_03.png) |
| Smooth crack width map | Smooth crack width map closeup |
| ![](assets/thumbnail_04.png) | ![](assets/thumbnail_05.png) |

The crack width images use `boundary_smooth = 0` and `thinPruneMethod = 'conventional'`, so that the side branches are measured too.

# Usage
1. Set `image` in `main.m` to a binary image in which the crack is white (1) and the background is black (0).
2. Change the settings below if needed.
3. Run `main` from the repository folder. The figures open, and the statistics are written to `ZZZ_crackStatistics.txt`.

| Setting | Default | Meaning |
| ------------- | ------------- | ------------- |
| `pixelScale` | `1` | Size of a pixel in real-world units |
| `movWindowSize`, `movWindowType` | `3`, `'mean'` | Window and type (`'mean'` or `'median'`) of the smoothing along each branch |
| `trueDistanceWidth` | `false` | `true`: width is a distance. `false`: width is a pixel count, which is too small for diagonal cracks |
| `maxWidthRatio` | `1.3` | Drops width lines longer than this many times the local crack thickness. `Inf` keeps all lines |
| `crackMapBackground` | `'black'` | Background of the smooth width map, `'black'` or `'white'` |
| `crackMapSmoothness` | `5` | Smoothing length of the width map in pixels |
| `boundary_smooth` | `1` | Smoothing before finding the centerline: `0` none, `1` morphological closing, `2` averaging kernel |
| `thinPruneMethod` | `'alex'` | Centerline method: `'conventional'`, `'alex'`, `'voronoi'` or `'fast_marching'` |
| `thinPruneThresh` | `0.1` | Pruning of side branches with `'alex'`. Smaller values keep more branches |

Points without a reliable width, such as junctions, are left out of the statistics but still count towards the crack length. The crack length is the number of centerline pixels times `pixelScale`.

# Requirements
MATLAB with the Image Processing Toolbox and the Statistics and Machine Learning Toolbox <br />
Visual Studio redistributable package x86/x64, 2012 or 2015, to run the `mex` files on Windows.

The `'conventional'` method works on every platform. `'alex'` includes `mex` files for Windows, Linux and Intel-based MATLAB on Mac. `'voronoi'` needs [Qhull](http://www.qhull.org), which is included for Windows only. `'fast_marching'` needs the `functions` and `shortestpath` folders on the MATLAB path, and its `mex` files are included for Windows only.

# Open source programs and acknowledgements
1. Nicholas Howe, Better Skeletonization, ([MATLAB File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/11123-better-skeletonization)).
2. Yohai, Skeletonization using Voronoi, ([MATLAB File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/27543-skeletonization-using-voronoi)).
3. Dirk-Jan Kroon, Accurate Fast Marching, ([MATLAB File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/24531-accurate-fast-marching)).

# Citation
Crack width calculation and comprehensive visualization code is available to the public. If you use this code in your research, please use the following BibTeX entry to cite:
```bibtex
@PhdThesis{preetham2021vision,
author = {{Aghalaya Manjunatha}, Preetham},
title = {Vision-Based and Data-Driven Analytical and Experimental Studies into Condition Assessment and Change Detection of Evolving Civil, Mechanical and Aerospace Infrastructures},
school =  {University of Southern California},
year = 2021,
type = {Dissertations & Theses},
address = {3550 Trousdale Parkway Los Angeles, CA 90089},
month = {December},
note = {Condition assessment, Crack localization, Crack change detection, Synthetic crack generation, Sewer pipe condition assessment, Mechanical systems defect detection and quantification}
}
```

# Feedback
Please rate and provide feedback for the further improvements.
