
# Phase 2 — Numerical Integration and Analytical Verification

## 1. Overview

Phase 2 of the Dynamic Trajectory Simulation Using Numerical Methods project focused on the development and computational verification of the numerical integration framework.

The investigation incorporates analytical reference solutions, numerical error assessment, systematic time-step refinement, convergence analysis, and three-dimensional constant-gravity numerical integration.

## 2. Engineering Objectives

- Verify the custom classical fourth-order Runge–Kutta integration algorithm.
- Evaluate MATLAB ode45 numerical integration accuracy.
- Compare numerical results against analytical reference solutions.
- Investigate numerical convergence through systematic time-step refinement.
- Verify the three-dimensional gravity-only mathematical formulation.
- Establish quantitative evidence of numerical accuracy.

## 3. Original Verification Record Inventory

| ID | Original File | Engineering Purpose |
|---|---|---|
| VER-001 | [Phase 2 Verification Report.docx](Phase%202%20Verification%20Report.docx) | Comprehensive numerical verification methodology and results |
| EVD-001 | [Solver_Benchmark_01.png](Solver_Benchmark_01.png) | Initial analytical scalar numerical benchmark |
| EVD-002 | [RK4_Convergence_Results.png](RK4_Convergence_Results.png) | Original RK4 numerical convergence evidence |
| EVD-003 | [Gravity_Only_Verification.png](Gravity_Only_Verification.png) | Componentwise gravity-only analytical verification |

## 4. Analytical Scalar Benchmark

### 4.1 Computational Methodology

A scalar exponential-decay differential equation was selected as an analytical numerical integration benchmark.

The governing differential equation possesses an exact analytical solution, allowing direct quantitative comparison of numerical and analytical results.

Two numerical integration methods were evaluated:

- Custom classical fourth-order Runge–Kutta integration.
- MATLAB ode45 adaptive numerical integration.

### 4.2 Original Computational Evidence

![Analytical Scalar Solver Benchmark](Solver_Benchmark_01.png)

*Figure 1. Original MATLAB analytical scalar benchmark results.*

### 4.3 Numerical Results

| Numerical Method | Maximum Absolute Error |
|---|---:|
| Classical RK4 | 3.091305 × 10⁻¹¹ |
| MATLAB ode45 | 5.703839 × 10⁻⁹ |

Both numerical methods demonstrated close agreement with the analytical reference solution under the selected benchmark configurations.

The results are specific to the prescribed numerical settings and do not establish universal superiority of either integration method.

## 5. RK4 Numerical Convergence

### 5.1 Verification Methodology

A systematic time-step refinement investigation was conducted to evaluate the convergence behavior of the custom RK4 integration algorithm.

The numerical solutions were compared against the exact analytical reference solution at each tested integration time step.

### 5.2 Original Computational Evidence

![RK4 Numerical Convergence](RK4_Convergence_Results.png)

*Figure 2. Original numerical convergence evidence compared with theoretical fourth-order behavior.*

### 5.3 Convergence Results

| Time Step (s) | Maximum Absolute Error | Observed Convergence Order |
|---:|---:|---:|
| 0.2000 | 5.7970 × 10⁻⁶ | — |
| 0.1000 | 3.3324 × 10⁻⁷ | 4.1207 |
| 0.0500 | 1.9976 × 10⁻⁸ | 4.0602 |
| 0.0250 | 1.2227 × 10⁻⁹ | 4.0301 |
| 0.0125 | 7.5629 × 10⁻¹¹ | 4.0150 |

### 5.4 Engineering Interpretation

The numerical error decreases as the integration time step is refined.

The observed convergence order approaches the theoretical fourth-order convergence characteristic of classical RK4 integration.

These results support the expected mathematical consistency of the implemented numerical integration algorithm for the selected smooth analytical benchmark.

## 6. Three-Dimensional Gravity-Only Verification

### 6.1 Verification Methodology

The implemented six-state translational equations of motion were evaluated under uniform gravitational acceleration.

Numerical solutions obtained using RK4 and MATLAB ode45 were compared against the exact analytical constant-acceleration solution.

The verification investigation assessed all six Cartesian state components:

- X position.
- Y position.
- Z position.
- X velocity.
- Y velocity.
- Z velocity.

### 6.2 Original Computational Evidence

![Gravity-Only Analytical Verification](Gravity_Only_Verification.png)

*Figure 3. Original maximum absolute error results for all six state components.*

### 6.3 Componentwise Verification Results

| State Component | ode45 Maximum Absolute Error | RK4 Maximum Absolute Error |
|---|---:|---:|
| X Position (m) | 2.2204 × 10⁻¹⁶ | 1.1102 × 10⁻¹⁵ |
| Y Position (m) | 1.6653 × 10⁻¹⁶ | 5.5511 × 10⁻¹⁶ |
| Z Position (m) | 4.4409 × 10⁻¹⁶ | 1.2212 × 10⁻¹⁵ |
| X Velocity (m/s) | 0 | 0 |
| Y Velocity (m/s) | 0 | 0 |
| Z Velocity (m/s) | 8.8818 × 10⁻¹⁶ | 3.5527 × 10⁻¹⁵ |

### 6.4 Preliminary Verification Criteria

| Verification Quantity | Maximum Allowable Absolute Error | Archived Result |
|---|---:|---|
| Position components | 1 × 10⁻¹⁰ m | PASS |
| Velocity components | 1 × 10⁻¹⁰ m/s | PASS |

All six state components satisfied their respective preliminary analytical verification thresholds.

### 6.5 Engineering Interpretation

The numerical solutions demonstrate strong agreement with the exact constant-acceleration reference solution for the original short-duration gravity-only simulation.

The recorded errors are consistent with numerical calculations approaching floating-point precision for this comparatively simple analytical problem.

These findings support the mathematical and numerical consistency of the implemented gravity-only equations of motion.

They do not establish compliance with the original full-flight analytical acceptance requirements.

## 7. Associated MATLAB Implementation

| MATLAB File | Computational Purpose |
|---|---|
| [analyticalsolution.m](../../matlab/analyticalsolution.m) | Exact scalar reference solution |
| [analyticalmotion.m](../../matlab/analyticalmotion.m) | Analytical constant-gravity motion reference |
| [equationsofmotion.m](../../matlab/equationsofmotion.m) | Six-state gravity-only governing equations |
| [rk4solver.m](../../matlab/rk4solver.m) | Classical fourth-order numerical integration |
| [validation.m](../../matlab/validation.m) | Analytical verification and numerical convergence |
| [main.m](../../matlab/main.m) | Three-dimensional numerical trajectory demonstration |

## 8. Verification Limitations

The Phase 2 numerical verification findings apply to the original prescribed analytical benchmark and short-duration gravity-only simulation.

The verification does not establish:

- Coupled atmospheric and aerodynamic trajectory accuracy.
- Ground-crossing termination accuracy.
- Full-flight trajectory performance accuracy.
- Experimental physical validation.
- Universal numerical solver superiority.

The original full-flight verification requirements remain outstanding.

## 9. Demonstrated Engineering Competencies

| Engineering Discipline | Demonstrated Competencies |
|---|---|
| Applied Mathematics | Analytical differential equation solutions |
| Numerical Methods | Runge–Kutta and adaptive numerical integration |
| Numerical Analysis | Error assessment and convergence characterization |
| Engineering Dynamics | Six-state translational dynamics |
| Scientific Computing | MATLAB numerical implementation |
| Computational Verification | Quantitative analytical acceptance assessment |
| Technical Communication | Formal verification reporting and numerical evidence documentation |

## 10. Verification Record Preservation

The original Phase 2 Verification Report and all three associated supporting evidence files are preserved in their native file formats.

The recorded numerical results originate from the original MATLAB investigation and have not been independently regenerated during repository preparation.

## 11. Authorship

The original numerical verification investigation was developed by Addisyn Carruthers as part of the Dynamic Trajectory Simulation Using Numerical Methods project.

[Return to Computational Verification](../README.md)

[Return to Main Repository](../../README.md)
