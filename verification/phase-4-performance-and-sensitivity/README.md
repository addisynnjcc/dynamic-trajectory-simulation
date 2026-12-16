
# Phase 4 — Numerical Solver Performance and Environmental Sensitivity

## 1. Overview

Phase 4 of the Dynamic Trajectory Simulation Using Numerical Methods project focused on comparative numerical solver performance and the sensitivity behavior of the independent aerodynamic component model.

The investigation incorporates numerical accuracy assessment, computational runtime benchmarking, integration parameter refinement, normalized sensitivity calculations, and engineering interpretation of computational trade-offs.

## 2. Engineering Objectives

- Compare the numerical accuracy of classical RK4 and MATLAB ode45.
- Investigate the influence of numerical integration settings on computational error.
- Quantify computational execution runtime.
- Evaluate numerical accuracy and efficiency trade-offs.
- Assess independent environmental parameter variations.
- Quantify normalized aerodynamic force sensitivity.
- Interpret numerical and sensitivity results within the original modeling assumptions.

## 3. Original Verification Record Inventory

| ID | Original File | Engineering Purpose |
|---|---|---|
| VER-003 | [Phase 4 Verification Report.docx](Phase%204%20Verification%20Report.docx) | Comprehensive numerical performance and environmental sensitivity investigation |
| EVD-006 | [Solver_Accuracy_Comparison.png](Solver_Accuracy_Comparison.png) | Original numerical solver accuracy comparison |
| EVD-007 | [Solver_Performance_Results.png](Solver_Performance_Results.png) | Original numerical error and computational runtime results |
| EVD-008 | [Environmental_Sensitivity_Results.png](Environmental_Sensitivity_Results.png) | Original normalized environmental sensitivity results |

## 4. Numerical Solver Accuracy

### 4.1 Computational Methodology

The numerical solver accuracy investigation utilized a standardized scalar exponential-decay benchmark possessing an exact analytical reference solution.

Two numerical integration methods were investigated:

- Classical fixed-step fourth-order Runge–Kutta integration.
- MATLAB ode45 adaptive numerical integration.

The RK4 investigation incorporated systematic time-step refinement.

The ode45 investigation incorporated systematic relative and absolute tolerance refinement.

### 4.2 Original Computational Evidence

![Numerical Solver Accuracy Comparison](Solver_Accuracy_Comparison.png)

*Figure 1. Original MATLAB numerical solver accuracy comparison.*

### 4.3 RK4 Numerical Accuracy

| Integration Time Step (s) | Maximum Absolute Error |
|---:|---:|
| 0.2000 | 5.7970 × 10⁻⁶ |
| 0.1000 | 3.3324 × 10⁻⁷ |
| 0.0500 | 1.9976 × 10⁻⁸ |
| 0.0250 | 1.2227 × 10⁻⁹ |
| 0.0125 | 7.5629 × 10⁻¹¹ |

### 4.4 ode45 Numerical Accuracy

| Relative Tolerance | Maximum Absolute Error |
|---:|---:|
| 1 × 10⁻³ | 5.7038 × 10⁻⁹ |
| 1 × 10⁻⁵ | 5.1921 × 10⁻⁹ |
| 1 × 10⁻⁷ | 5.5248 × 10⁻⁹ |
| 1 × 10⁻⁹ | 2.1775 × 10⁻¹⁰ |
| 1 × 10⁻¹¹ | 2.1378 × 10⁻¹² |

### 4.5 Engineering Interpretation

The RK4 results demonstrate decreasing numerical error with decreasing integration time step.

The adaptive ode45 results demonstrate that tightening the integration tolerance can improve numerical accuracy, although the sampled maximum error does not decrease monotonically across every configuration.

The two numerical methods generate different output time grids. Consequently, direct comparisons of sampled maximum absolute errors must be interpreted within the selected numerical configurations.

## 5. Computational Performance Benchmarking

### 5.1 Benchmarking Methodology

Computational runtime was evaluated using MATLAB's timeit function.

The investigation compared the relationship between numerical accuracy and computational execution time under the selected RK4 time-step and ode45 tolerance configurations.

### 5.2 Original Computational Evidence

![Numerical Solver Performance Results](Solver_Performance_Results.png)

*Figure 2. Original MATLAB numerical error and computational runtime benchmark results.*

### 5.3 RK4 Computational Performance

| Time Step (s) | Maximum Absolute Error | Runtime (ms) |
|---:|---:|---:|
| 0.2000 | 5.7970 × 10⁻⁶ | 0.0030113 |
| 0.1000 | 3.3324 × 10⁻⁷ | 0.0023918 |
| 0.0500 | 1.9976 × 10⁻⁸ | 0.0032570 |
| 0.0250 | 1.2227 × 10⁻⁹ | 0.0049585 |
| 0.0125 | 7.5629 × 10⁻¹¹ | 0.0093344 |

### 5.4 ode45 Computational Performance

| Relative Tolerance | Maximum Absolute Error | Runtime (ms) |
|---:|---:|---:|
| 1 × 10⁻³ | 5.7038 × 10⁻⁹ | 0.48894 |
| 1 × 10⁻⁵ | 5.1921 × 10⁻⁹ | 0.28016 |
| 1 × 10⁻⁷ | 5.5248 × 10⁻⁹ | 0.20227 |
| 1 × 10⁻⁹ | 2.1775 × 10⁻¹⁰ | 0.23289 |
| 1 × 10⁻¹¹ | 2.1378 × 10⁻¹² | 0.27252 |

### 5.5 Computational Performance Visualization

![Numerical Solver Performance Comparison](../../results-and-plots/Solver_Performance_Comparison.png)

*Figure 3. Archived comparison of computational runtime and maximum sampled numerical error.*

The archived performance visualization and numerical timing table originate from separate computational executions.

### 5.6 Engineering Interpretation

The original numerical performance results demonstrate that the custom RK4 implementation achieved shorter execution runtimes across the tested scalar benchmark configurations.

MATLAB ode45 achieved the smallest recorded maximum absolute error among the selected configurations.

The investigation demonstrates the importance of considering both computational efficiency and numerical accuracy when evaluating numerical integration methods.

The recorded execution runtimes are dependent on the computational environment, implementation overhead, and individual execution conditions.

These results do not establish universal numerical solver superiority.

## 6. Environmental Sensitivity Investigation

### 6.1 Engineering Objective

The environmental sensitivity investigation was conducted to evaluate the influence of independent parameter variations on the calculated aerodynamic force magnitude.

### 6.2 Computational Methodology

A one-at-a-time sensitivity methodology was adopted.

Each investigated parameter was independently varied by ±50% while the remaining parameters were held constant.

The investigated parameters included:

- Airspeed.
- Atmospheric density.
- Drag coefficient.
- Reference area.

### 6.3 Original Computational Evidence

![Environmental Sensitivity Results](Environmental_Sensitivity_Results.png)

*Figure 4. Original MATLAB normalized environmental sensitivity results.*

### 6.4 Sensitivity Results

| Independent Parameter | Force Response at −50% Variation | Force Response at +50% Variation | Local Normalized Sensitivity |
|---|---:|---:|---:|
| Airspeed | −75% | +125% | 2 |
| Atmospheric density | −50% | +50% | 1 |
| Drag coefficient | −50% | +50% | 1 |
| Reference area | −50% | +50% | 1 |

### 6.5 Environmental Sensitivity Visualization

![Environmental Sensitivity Analysis](../../results-and-plots/Environmental_Sensitivity_Plot.png)

*Figure 5. Normalized aerodynamic force response to independent environmental parameter variations.*

### 6.6 Engineering Interpretation

The original environmental sensitivity results demonstrate the nonlinear mathematical relationship between airflow velocity and aerodynamic force magnitude.

Atmospheric density, drag coefficient, and reference area exhibit linear normalized sensitivity relationships.

The corresponding linear curves overlap because the independent aerodynamic formulation exhibits equivalent normalized dependence on these three parameters.

The results support the expected mathematical consistency of the independent aerodynamic component model.

They do not constitute sensitivity analysis of an environmentally coupled trajectory simulation.

## 7. Associated MATLAB Implementation

| MATLAB File | Computational Purpose |
|---|---|
| [solvercomparison.m](../../matlab/solvercomparison.m) | Numerical accuracy and computational runtime benchmarking |
| [rk4solver.m](../../matlab/rk4solver.m) | Classical fourth-order numerical integration |
| [analyticalsolution.m](../../matlab/analyticalsolution.m) | Analytical scalar reference solution |
| [sensitivityanalysis.m](../../matlab/sensitivityanalysis.m) | Independent environmental parameter sensitivity investigation |
| [dragforce.m](../../matlab/dragforce.m) | Independent aerodynamic force calculation |
| [parameters.m](../../matlab/parameters.m) | Common physical and environmental parameters |

## 8. Verification Limitations

The Phase 4 computational findings are subject to the following limitations:

- Numerical solver comparisons are benchmark-specific.
- Computational runtime is dependent on the execution environment.
- Numerical error is evaluated on solver-returned output time grids.
- The archived timing table and performance figure originate from separate executions.
- Environmental sensitivity is assessed independently of translational dynamics.
- Parameter variations are evaluated individually rather than through coupled multi-parameter analysis.
- Experimental physical validation was not performed.

Consequently, the original findings should be interpreted within the selected mathematical problems, computational configurations, and environmental component modeling assumptions.

## 9. Demonstrated Engineering Competencies

| Engineering Discipline | Demonstrated Competencies |
|---|---|
| Numerical Methods | Fixed-step and adaptive numerical integration comparison |
| Numerical Analysis | Error characterization and integration parameter refinement |
| Scientific Computing | MATLAB implementation and computational benchmarking |
| Computational Performance | Runtime measurement and accuracy-efficiency assessment |
| Engineering Sensitivity Analysis | One-at-a-time parameter variation |
| Fluid Mechanics | Mathematical aerodynamic force interpretation |
| Data Visualization | Comparative performance and sensitivity visualization |
| Technical Communication | Formal numerical verification and engineering results reporting |

## 10. Verification Record Preservation

The original Phase 4 Verification Report and all three associated supporting numerical evidence files are preserved in their native file formats.

The numerical results originate from the original MATLAB investigation and have not been independently regenerated during repository preparation.

## 11. Authorship

The original numerical solver performance and environmental sensitivity investigation was developed by Addisyn Carruthers as part of the Dynamic Trajectory Simulation Using Numerical Methods project.

[Return to Computational Verification](../README.md)

[Return to Main Repository](../../README.md)
