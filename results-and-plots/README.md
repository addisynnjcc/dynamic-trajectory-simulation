
# Engineering Results and Plots

## 1. Overview

This directory contains the original engineering visualizations generated throughout the Dynamic Trajectory Simulation Using Numerical Methods project.

The graphical results communicate the numerical behavior, physical relationships, convergence characteristics, computational performance, and environmental sensitivity associated with the investigation.

Original MATLAB figure files are preserved alongside PNG visualizations to support technical accessibility and preservation of the computational outputs.

## 2. Engineering Figure Inventory

| ID | Engineering Figure | PNG Visualization | MATLAB Figure |
|---|---|---|---|
| FIG-001 | Gravity-Only Trajectory | [PNG](Gravity_Only_Trajectory_01.png) | [FIG](Gravity_Only_Trajectory_01.fig) |
| FIG-002 | RK4 Numerical Convergence | [PNG](RK4_Convergence_Plot.png) | [FIG](RK4_Convergence_Plot.fig) |
| FIG-003 | International Standard Atmosphere | [PNG](ISA_Atmospheric_Properties.png) | [FIG](ISA_Atmospheric_Properties.fig) |
| FIG-004 | Aerodynamic Force Characteristics | [PNG](Aerodynamic_Characteristics.png) | [FIG](Aerodynamic_Characteristics.fig) |
| FIG-005 | Numerical Solver Performance | [PNG](Solver_Performance_Comparison.png) | [FIG](Solver_Performance_Comparison.fig) |
| FIG-006 | Environmental Sensitivity Analysis | [PNG](Environmental_Sensitivity_Plot.png) | [FIG](Environmental_Sensitivity_Plot.fig) |

## 3. Gravity-Only Trajectory

![Gravity-Only Trajectory](Gravity_Only_Trajectory_01.png)

### Engineering Objective

Evaluate the numerical integration of three-dimensional translational motion under constant gravitational acceleration.

### Computational Methodology

The six-state gravity-only equations of motion were integrated using:

- Classical fourth-order Runge–Kutta integration.
- MATLAB ode45 adaptive numerical integration.

Both numerical solutions were evaluated under identical prescribed initial conditions.

### Engineering Interpretation

The numerical trajectory visualizations exhibit close agreement throughout the tested simulation interval.

Analytical verification of the six state components demonstrated agreement with the exact constant-acceleration solution within the preliminary componentwise acceptance thresholds.

These findings support numerical consistency for the tested gravity-only motion model.

### Associated MATLAB Files

- [main.m](../matlab/main.m)
- [equationsofmotion.m](../matlab/equationsofmotion.m)
- [rk4solver.m](../matlab/rk4solver.m)
- [analyticalmotion.m](../matlab/analyticalmotion.m)

## 4. RK4 Numerical Convergence

![RK4 Numerical Convergence](RK4_Convergence_Plot.png)

### Engineering Objective

Investigate the convergence behavior of the custom fourth-order Runge–Kutta numerical integration algorithm.

### Computational Methodology

The numerical solver was evaluated using an analytical scalar exponential-decay benchmark.

Successive time-step refinement was performed to quantify the maximum absolute numerical error and observed convergence order.

### Numerical Results

| Time Step (s) | Maximum Absolute Error | Observed Convergence Order |
|---:|---:|---:|
| 0.2000 | 5.7970 × 10⁻⁶ | — |
| 0.1000 | 3.3324 × 10⁻⁷ | 4.1207 |
| 0.0500 | 1.9976 × 10⁻⁸ | 4.0602 |
| 0.0250 | 1.2227 × 10⁻⁹ | 4.0301 |
| 0.0125 | 7.5629 × 10⁻¹¹ | 4.0150 |

### Engineering Interpretation

The observed convergence order approaches the theoretical fourth-order value as the integration time step decreases.

The graphical and numerical results support the expected convergence characteristics of classical RK4 integration for the selected smooth analytical benchmark.

### Associated MATLAB Files

- [rk4solver.m](../matlab/rk4solver.m)
- [analyticalsolution.m](../matlab/analyticalsolution.m)
- [validation.m](../matlab/validation.m)

## 5. International Standard Atmosphere

![International Standard Atmosphere](ISA_Atmospheric_Properties.png)

### Engineering Objective

Investigate the variation of atmospheric properties throughout the modeled tropospheric altitude range.

### Computational Methodology

An independent International Standard Atmosphere model was evaluated over the prescribed altitude domain of 0–11,000 m.

The investigation considered:

- Atmospheric temperature.
- Atmospheric pressure.
- Atmospheric density.

### Engineering Interpretation

The calculated atmospheric temperature exhibits the expected linear decrease with altitude within the modeled troposphere.

Atmospheric pressure and density decrease nonlinearly with increasing altitude.

These results support the expected behavior of the independent atmospheric component under the adopted mathematical assumptions.

### Associated MATLAB Files

- [atmosphere.m](../matlab/atmosphere.m)
- [atmospherevalidation.m](../matlab/atmospherevalidation.m)
- [environmentvalidation.m](../matlab/environmentvalidation.m)

## 6. Aerodynamic Force Characteristics

![Aerodynamic Force Characteristics](Aerodynamic_Characteristics.png)

### Engineering Objective

Evaluate the mathematical relationships governing the independent aerodynamic force component.

### Computational Methodology

The calculated aerodynamic drag magnitude was investigated as a function of:

- Prescribed airflow velocity.
- Atmospheric altitude.
- Atmospheric density.

### Engineering Interpretation

The original graphical results demonstrate:

- Quadratic dependence of drag magnitude on airflow velocity.
- Linear dependence of drag magnitude on atmospheric density.
- Decreasing drag magnitude as atmospheric altitude increases under the selected prescribed airflow conditions.

The results are consistent with the mathematical formulation of the independent aerodynamic force component.

These findings do not constitute verification of an environmentally coupled trajectory model.

### Associated MATLAB Files

- [dragforce.m](../matlab/dragforce.m)
- [atmosphere.m](../matlab/atmosphere.m)
- [environmentplots.m](../matlab/environmentplots.m)
- [environmentvalidation.m](../matlab/environmentvalidation.m)

## 7. Numerical Solver Performance

![Numerical Solver Performance](Solver_Performance_Comparison.png)

### Engineering Objective

Compare numerical accuracy and computational runtime associated with fixed-step RK4 and adaptive ode45 integration.

### Computational Methodology

The investigation utilized a standardized scalar analytical benchmark.

Numerical performance was evaluated through:

- RK4 time-step refinement.
- ode45 tolerance refinement.
- Maximum sampled numerical error.
- Computational runtime measured using MATLAB timeit.

### Engineering Interpretation

The archived numerical results indicate that RK4 achieved shorter computational runtimes across the tested scalar benchmark configurations.

MATLAB ode45 achieved the smallest sampled maximum absolute error within the original benchmark configurations.

These findings are dependent on the selected mathematical problem, solver settings, computational environment, and solver-returned time grids.

The archived performance visualization and numerical timing table originate from separate executions. Their timing coordinates should therefore not be interpreted as identical experimental records.

### Associated MATLAB Files

- [rk4solver.m](../matlab/rk4solver.m)
- [solvercomparison.m](../matlab/solvercomparison.m)

## 8. Environmental Sensitivity Analysis

![Environmental Sensitivity Analysis](Environmental_Sensitivity_Plot.png)

### Engineering Objective

Quantify the influence of independent parameter variations on the calculated aerodynamic force magnitude.

### Computational Methodology

A one-at-a-time sensitivity investigation was conducted using independent parameter variations of ±50%.

The remaining parameters were held constant during each individual parameter investigation.

### Engineering Results

| Parameter | Force Response to −50% Variation | Force Response to +50% Variation | Local Normalized Sensitivity |
|---|---:|---:|---:|
| Airspeed | −75% | +125% | 2 |
| Atmospheric density | −50% | +50% | 1 |
| Drag coefficient | −50% | +50% | 1 |
| Reference area | −50% | +50% | 1 |

### Engineering Interpretation

The results demonstrate the expected nonlinear sensitivity to airflow velocity and linear sensitivity to atmospheric density, drag coefficient, and reference area.

The overlapping linear curves reflect the equivalent normalized mathematical dependence of the aerodynamic force on these three parameters.

The investigation characterizes the independent aerodynamic component and does not establish full-trajectory sensitivity.

### Associated MATLAB Files

- [dragforce.m](../matlab/dragforce.m)
- [parameters.m](../matlab/parameters.m)
- [sensitivityanalysis.m](../matlab/sensitivityanalysis.m)

## 9. Results Preservation

The original engineering figure files are preserved in two complementary formats:

| File Format | Engineering Purpose |
|---|---|
| PNG | Browser-accessible engineering visualization and technical communication |
| FIG | Native MATLAB figure format supporting graphical inspection and modification |

All six original MATLAB FIG files and all five originally supplied standalone PNG plots are preserved.

The additional solver performance PNG was recovered directly from the original Phase 4 Verification Report. It preserves the archived visualization and is identified separately from the original standalone files.

No computational results were fabricated or independently regenerated during repository preparation.

## 10. Engineering Limitations

The graphical results are subject to the original modeling and computational assumptions.

The principal limitations include:

- Gravity-only trajectory integration.
- Independent atmospheric and aerodynamic components.
- Limited tropospheric atmospheric domain.
- Constant aerodynamic drag coefficient.
- Benchmark-specific numerical convergence and performance findings.
- Machine-dependent computational runtime.
- Absence of coupled full-flight verification.
- Absence of experimental validation.

Supporting numerical records and phase-specific verification reports are available in the [verification directory](../verification/).

## 11. Authorship

The original engineering visualizations were developed by Addisyn Carruthers as part of the independent Dynamic Trajectory Simulation Using Numerical Methods project.

[Return to Main Repository](../README.md)
