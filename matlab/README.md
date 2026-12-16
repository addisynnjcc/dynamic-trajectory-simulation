
# MATLAB Computational Implementation

## 1. Overview

This directory contains the complete original MATLAB implementation developed throughout the Dynamic Trajectory Simulation Using Numerical Methods project.

The computational framework incorporates three-dimensional translational dynamics, analytical reference solutions, numerical integration, atmospheric component modeling, aerodynamic force characterization, computational verification, numerical performance benchmarking, and environmental sensitivity analysis.

The implementation adopts a modular computational architecture that separates physical parameters, mathematical formulations, numerical integration algorithms, verification procedures, and engineering analysis.

## 2. Computational Architecture

The MATLAB implementation is organized into the following functional components:

| Computational Component | Engineering Purpose |
|---|---|
| Parameter Definition | Establish common physical and environmental parameters |
| Dynamic Modeling | Represent six-state gravity-only translational motion |
| Analytical Modeling | Establish exact reference solutions |
| Numerical Integration | Solve initial-value problems using RK4 and ode45 |
| Atmospheric Modeling | Calculate tropospheric properties |
| Aerodynamic Modeling | Evaluate independent aerodynamic force relationships |
| Computational Verification | Assess mathematical consistency and numerical accuracy |
| Performance Analysis | Compare computational runtime and numerical error |
| Sensitivity Analysis | Evaluate independent environmental parameter influences |
| Data Visualization | Generate engineering plots and trajectory visualizations |

## 3. Computational Source File Inventory

| ID | MATLAB File | Computational Purpose |
|---|---|---|
| SRC-001 | [analyticalmotion.m](analyticalmotion.m) | Analytical constant-gravity motion solution |
| SRC-002 | [analyticalsolution.m](analyticalsolution.m) | Analytical scalar exponential-decay reference solution |
| SRC-003 | [atmosphere.m](atmosphere.m) | International Standard Atmosphere tropospheric model |
| SRC-004 | [atmospherevalidation.m](atmospherevalidation.m) | Atmospheric property characterization and visualization |
| SRC-005 | [dragforce.m](dragforce.m) | Independent aerodynamic drag magnitude calculation |
| SRC-006 | [environmentplots.m](environmentplots.m) | Aerodynamic force characteristic visualization |
| SRC-007 | [environmentvalidation.m](environmentvalidation.m) | Automated environmental component verification |
| SRC-008 | [equationsofmotion.m](equationsofmotion.m) | Six-state gravity-only governing equations |
| SRC-009 | [main.m](main.m) | Three-dimensional numerical trajectory demonstration |
| SRC-010 | [parameters.m](parameters.m) | Physical and environmental parameter definition |
| SRC-011 | [rk4solver.m](rk4solver.m) | Classical fourth-order Runge–Kutta solver |
| SRC-012 | [sensitivityanalysis.m](sensitivityanalysis.m) | Independent environmental parameter sensitivity analysis |
| SRC-013 | [solvercomparison.m](solvercomparison.m) | Numerical accuracy and runtime benchmarking |
| SRC-014 | [validation.m](validation.m) | Analytical verification and numerical convergence analysis |

## 4. Individual Source File Descriptions

### 4.1 analyticalmotion.m

Establishes the analytical constant-acceleration reference solution for three-dimensional motion under uniform gravity.

The function calculates exact position and velocity states corresponding to the prescribed initial conditions and elapsed time. These analytical states provide the reference against which numerical integration results are assessed.

### 4.2 analyticalsolution.m

Provides the analytical exponential-decay solution associated with the scalar numerical verification benchmark.

The exact solution supports quantitative assessment of numerical integration accuracy.

### 4.3 atmosphere.m

Implements an independent International Standard Atmosphere tropospheric model.

The function calculates:

- Atmospheric temperature.
- Atmospheric pressure.
- Atmospheric density.

The model operates over an altitude domain of 0–11,000 m and rejects altitude inputs outside the prescribed range.

### 4.4 atmospherevalidation.m

Evaluates atmospheric properties across the specified tropospheric altitude domain.

The script generates comparative atmospheric temperature, pressure, and density visualizations to investigate the expected physical relationships.

Associated results are preserved in the [original engineering figures](../results-and-plots/).

### 4.5 dragforce.m

Implements the independent scalar aerodynamic drag magnitude relationship.

The function evaluates drag magnitude using prescribed atmospheric density, drag coefficient, reference area, and airflow velocity.

This component is evaluated independently from the implemented translational equations of motion.

### 4.6 environmentplots.m

Investigates and visualizes aerodynamic force characteristics.

The script evaluates calculated drag magnitude as a function of:

- Airflow velocity.
- Atmospheric altitude.
- Atmospheric density.

The visualizations support interpretation of the expected quadratic and linear relationships governing the independent aerodynamic component.

### 4.7 environmentvalidation.m

Establishes automated verification of the independent atmospheric and aerodynamic component models.

The verification framework evaluates:

1. Atmospheric density reference agreement.
2. Zero-airflow aerodynamic force behavior.
3. Quadratic aerodynamic force dependence.
4. Atmospheric density trends.
5. Aerodynamic force trends.
6. Atmospheric temperature reference agreement.

The archived MATLAB execution reported that all six component checks passed.

### 4.8 equationsofmotion.m

Defines the governing differential equations for the implemented six-state translational dynamics model.

The state derivative incorporates the three Cartesian velocity components and constant gravitational acceleration.

The environmental component models are not coupled to the implemented equations of motion.

### 4.9 main.m

Serves as the primary executable script for the original three-dimensional gravity-only numerical demonstration.

The script:

- Loads the common simulation parameters.
- Defines the prescribed initial state.
- Executes MATLAB ode45.
- Executes the custom RK4 solver.
- Compares numerical state histories.
- Generates a three-dimensional trajectory visualization.

The supplied demonstration represents gravity-only motion over a prescribed simulation interval.

### 4.10 parameters.m

Establishes a centralized parameter structure containing physical properties, initial-condition parameters, and environmental quantities associated with the original investigation.

Centralized parameter definition supports computational organization and consistency among related MATLAB scripts.

Not all originally defined parameters are utilized by the implemented gravity-only demonstration.

### 4.11 rk4solver.m

Implements the classical fourth-order Runge–Kutta numerical integration algorithm.

The function calculates four intermediate slope evaluations during each integration step and advances the numerical solution using their weighted combination.

The implementation provides a general-purpose fixed-step numerical integrator for the initial-value problems examined throughout the investigation.

### 4.12 sensitivityanalysis.m

Evaluates the sensitivity of calculated aerodynamic drag magnitude to independent parameter variations.

The investigation considers:

- Airspeed.
- Atmospheric density.
- Drag coefficient.
- Reference area.

A one-at-a-time sensitivity methodology is used to isolate individual parameter influences.

The resulting sensitivity relationships characterize the independent aerodynamic component rather than a coupled trajectory model.

### 4.13 solvercomparison.m

Compares numerical accuracy and computational runtime associated with the original RK4 and ode45 implementations.

The numerical investigation incorporates:

- Fixed-step RK4 refinement.
- Adaptive ode45 tolerance refinement.
- Exact analytical solution comparison.
- Maximum sampled numerical error.
- MATLAB timeit runtime benchmarking.
- Comparative performance visualization.

The numerical findings are specific to the selected scalar benchmark and computational environment.

### 4.14 validation.m

Establishes analytical and numerical verification of the computational integration framework.

The script performs:

- Scalar exact-solution comparison.
- RK4 numerical convergence assessment.
- Observed convergence order calculation.
- Six-state gravity-only analytical comparison.
- Maximum absolute error assessment.
- Numerical convergence visualization.

The verification results support mathematical consistency and numerical accuracy for the original tested conditions.

## 5. Computational Dependencies

The MATLAB implementation incorporates standard MATLAB numerical, mathematical, and visualization capabilities.

Principal computational tools include:

- MATLAB ode45.
- MATLAB odeset.
- MATLAB timeit.
- MATLAB table functionality.
- MATLAB two-dimensional plotting.
- MATLAB three-dimensional plotting.
- MATLAB logarithmic plotting.
- Custom numerical integration functions.

No external package dependency was identified in the original computational source files.

Additional computational environment information is documented in [MATLAB_REQUIREMENTS.md](../MATLAB_REQUIREMENTS.md).

## 6. Executing the MATLAB Implementation

Open the repository in MATLAB and navigate to the `matlab` directory.

From the repository root, execute:

```matlab
cd('matlab')
```

The executable computational scripts may then be evaluated individually.

| MATLAB Command | Computational Study |
|---|---|
| `main` | Three-dimensional gravity-only trajectory |
| `validation` | Analytical verification and numerical convergence |
| `atmospherevalidation` | Atmospheric property characterization |
| `environmentvalidation` | Environmental component verification |
| `environmentplots` | Aerodynamic force characteristics |
| `solvercomparison` | Numerical accuracy and runtime comparison |
| `sensitivityanalysis` | Environmental component sensitivity |

The remaining MATLAB files function as supporting computational functions.

Several scripts initialize their own workspace and close previously generated figures. Results should therefore be inspected or saved before subsequent scripts are executed.

The original archived plots and verification records are preserved separately and are not automatically overwritten by the scripts.

## 7. Computational Limitations

The original implementation is subject to the following limitations:

- The implemented translational model incorporates constant gravity only.
- Atmospheric and aerodynamic models operate as independent components.
- The original configured launch speed and angular parameters are not used by the main demonstration.
- Ground-crossing detection and full-flight performance metrics remain outstanding.
- The fixed-step RK4 solver uses a prescribed integration grid.
- Numerical performance is dependent on solver settings and computational environment.
- Experimental validation was not performed.

These limitations distinguish the verified computational capabilities from the broader original project objectives.

## 8. Demonstrated Engineering Competencies

| Engineering Discipline | Demonstrated Competencies |
|---|---|
| Scientific Computing | Modular MATLAB implementation and computational organization |
| Engineering Dynamics | State-space formulation and translational motion |
| Numerical Analysis | Fixed-step integration, adaptive integration, and convergence |
| Applied Mathematics | Analytical reference solutions and error characterization |
| Atmospheric Modeling | Tropospheric property calculations |
| Fluid Mechanics | Aerodynamic force characterization |
| Computational Verification | Analytical comparisons and automated component verification |
| Performance Analysis | Numerical accuracy and runtime benchmarking |
| Engineering Sensitivity Analysis | Independent parameter variation and normalized response |
| Data Visualization | Three-dimensional plotting and engineering analysis visualizations |

## 9. Source Code Preservation

All 14 original MATLAB files are retained under their original filenames.

The original computational implementations are preserved without introducing changes to the numerical methods, physical assumptions, or archived engineering results.

Exact original MATLAB release compatibility has not been independently established during repository preparation.

## 10. Authorship

The original MATLAB computational implementation was developed by Addisyn Carruthers as part of the independent Dynamic Trajectory Simulation Using Numerical Methods project.

[Return to Main Repository](../README.md)
