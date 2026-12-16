
# MATLAB Software Requirements

## 1. Overview

This document establishes the computational software requirements and execution considerations associated with the Dynamic Trajectory Simulation Using Numerical Methods project.

The original computational implementation was developed using MATLAB and incorporates native numerical integration, mathematical computation, data processing, computational benchmarking, and engineering visualization capabilities.

## 2. Primary Computational Environment

| Software | Purpose | Requirement |
|---|---|---|
| MATLAB | Computational modeling and numerical analysis | Required |
| Microsoft Word or compatible software | Viewing original engineering documentation | Optional |
| Microsoft PowerPoint or compatible software | Viewing the original technical presentation | Optional |

A MATLAB release supporting the functions identified in this document is recommended.

The exact original MATLAB release has not been independently verified during repository preparation.

## 3. MATLAB Computational Capabilities

The original MATLAB implementation utilizes standard computational capabilities.

| MATLAB Function or Capability | Engineering Application |
|---|---|
| `ode45` | Adaptive numerical integration |
| `odeset` | Numerical solver configuration |
| `timeit` | Computational runtime benchmarking |
| `table` | Numerical results organization |
| `figure` | Engineering visualization |
| `plot` | Two-dimensional engineering visualization |
| `plot3` | Three-dimensional trajectory visualization |
| `subplot` | Comparative engineering visualizations |
| `sgtitle` | Grouped figure titles |
| `loglog` | Logarithmic convergence and performance visualization |
| `xline` and `yline` | Sensitivity plot reference lines |
| `openfig` | Inspection of archived MATLAB figure files |

The computational framework also incorporates user-defined mathematical and numerical functions developed specifically for the original investigation.

## 4. External Dependencies

No external software package dependencies or calls requiring separately installed MATLAB toolboxes were identified in the original computational source files.

The project primarily relies on native MATLAB functionality and the custom numerical integration algorithms included within the repository.

MATLAB software and its proprietary components are not distributed as part of this repository.

## 5. Computational Source Files

The complete original MATLAB implementation is available in the [matlab directory](matlab/).

All 14 original MATLAB files are retained with their original filenames and computational contents.

The source files are organized within a common directory to preserve their original functional relationships and simplify execution.

## 6. Execution Instructions

### 6.1 Open the Computational Environment

Open MATLAB and navigate to the downloaded or cloned repository directory.

### 6.2 Set the Working Directory

Navigate to the MATLAB implementation directory:

```matlab
cd('matlab')
```

### 6.3 Execute Individual Computational Studies

| MATLAB Command | Computational Study |
|---|---|
| `main` | Three-dimensional gravity-only trajectory demonstration |
| `validation` | Analytical verification and numerical convergence |
| `atmospherevalidation` | Atmospheric property characterization |
| `environmentvalidation` | Automated environmental component verification |
| `environmentplots` | Aerodynamic force visualization |
| `solvercomparison` | Numerical solver accuracy and runtime benchmarking |
| `sensitivityanalysis` | Environmental component sensitivity investigation |

The original executable scripts initialize their respective computational workspaces.

Several scripts also close existing figures. Generated results should therefore be inspected or saved before executing subsequent computational studies.

## 7. Viewing Archived Engineering Results

The original engineering visualizations are preserved in the [results-and-plots directory](results-and-plots/).

Two principal figure formats are provided:

| File Format | Viewing Method |
|---|---|
| PNG | GitHub, web browser, or standard image viewer |
| FIG | MATLAB |

The native MATLAB FIG files preserve the original editable engineering visualizations.

Original verification reports and supporting numerical evidence can be accessed within the [verification directory](verification/).

## 8. Computational Reproducibility

The repository preserves the original MATLAB source code, engineering outputs, numerical verification records, and technical documentation.

However, complete independent computational reproducibility has not been established during repository preparation.

Recorded numerical and computational performance results may be influenced by:

- MATLAB software version.
- Operating system.
- Processor performance.
- Available computational resources.
- Numerical solver implementation.
- Floating-point arithmetic.
- Numerical integration settings.
- Individual execution conditions.

In particular, computational runtime measurements should not be interpreted as hardware-independent performance values.

## 9. Modeling and Implementation Scope

The original implementation incorporates gravity-only translational dynamics and independent atmospheric and aerodynamic component models.

The environmental component models are not coupled to the implemented trajectory equations of motion.

Ground-crossing detection, full-flight performance metrics, and full-flight acceptance testing remain outstanding.

These implementation limitations should be considered when reproducing and interpreting the original computational results.

## 10. Software Licensing and Authorship

MATLAB remains the proprietary software of MathWorks and is subject to its applicable licensing requirements.

The original computational implementation, engineering documentation, numerical verification records, and generated visualizations were developed by Addisyn Carruthers as part of the independent Dynamic Trajectory Simulation Using Numerical Methods project.

[Return to Main Repository](README.md)
