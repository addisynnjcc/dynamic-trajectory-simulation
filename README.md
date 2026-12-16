
# Dynamic Trajectory Simulation Using Numerical Methods

**Author:** Addisyn Carruthers  
**Project ID:** DTS-01  
**Project Year:** 2026  
**Project Type:** Independent Computational Aerospace Engineering Project  
**Computational Environment:** MATLAB  

## Abstract

This independent computational engineering investigation examines the application of numerical integration methods to three-dimensional translational dynamics. A modular MATLAB framework was developed to integrate six-state, constant-gravity motion using a custom classical fourth-order Runge–Kutta (RK4) solver and MATLAB's adaptive ode45 solver.

The investigation incorporates analytical verification, numerical convergence assessment, atmospheric component modeling, aerodynamic force characterization, computational performance benchmarking, and environmental sensitivity analysis.

Particular emphasis is placed on numerical accuracy, computational efficiency, mathematical consistency, engineering interpretation, and the distinction between component-level verification and complete physical-system validation.

## Engineering Objectives

- Develop a six-state mathematical representation of three-dimensional translational motion.
- Implement a classical fourth-order Runge–Kutta numerical integration algorithm.
- Compare fixed-step and adaptive numerical integration methods.
- Verify numerical solutions against analytical reference solutions.
- Investigate numerical convergence through systematic time-step refinement.
- Develop an International Standard Atmosphere (ISA) tropospheric model.
- Evaluate aerodynamic force relationships under prescribed airflow conditions.
- Quantify computational accuracy and runtime.
- Conduct one-at-a-time environmental parameter sensitivity analysis.
- Establish comprehensive engineering documentation and verification traceability.

## Theoretical Foundation

### Translational Dynamics

The implemented dynamic model represents translational motion using a six-component state vector consisting of three Cartesian position components and three Cartesian velocity components.

The governing equations describe point-mass motion under uniform gravitational acceleration. Analytical constant-acceleration relationships provide the reference solutions used to verify the numerical implementation.

### Numerical Integration

Two numerical integration methods were investigated:

| Numerical Method | Computational Approach |
|---|---|
| Classical RK4 | Custom fixed-step fourth-order Runge–Kutta integration |
| MATLAB ode45 | Adaptive embedded Runge–Kutta integration |

The comparison investigates numerical accuracy, convergence behavior, computational runtime, and the influence of numerical integration settings.

### Atmospheric Modeling

An independent International Standard Atmosphere tropospheric model was developed to calculate:

- Atmospheric temperature.
- Atmospheric pressure.
- Atmospheric density.

The atmospheric model is restricted to an altitude range of 0–11,000 m.

### Aerodynamic Modeling

An independent stationary-sphere aerodynamic force model was developed to investigate the influence of prescribed airflow velocity, atmospheric density, drag coefficient, and reference area.

The environmental component models were evaluated independently and were not coupled to the implemented gravity-only equations of motion.

## Computational Methodology

The engineering investigation was organized into the following stages:

1. Project definition and functional requirements development.
2. Mathematical formulation of translational dynamics.
3. Development of numerical integration algorithms.
4. Analytical reference solution development.
5. Numerical accuracy assessment.
6. RK4 convergence investigation.
7. Gravity-only motion verification.
8. Atmospheric component modeling.
9. Aerodynamic force characterization.
10. Environmental component verification.
11. Numerical solver performance benchmarking.
12. Environmental sensitivity analysis.
13. Engineering interpretation and technical documentation.

## Engineering Results and Discussion

### Three-Dimensional Gravity-Only Motion

The implemented numerical framework was evaluated using a prescribed three-dimensional initial velocity and uniform gravitational acceleration.

Both numerical integration methods demonstrated close agreement with the analytical constant-acceleration solution.

![Gravity-Only Trajectory](results-and-plots/Gravity_Only_Trajectory_01.png)

*Figure 1. Comparison of three-dimensional gravity-only motion obtained using RK4 and MATLAB ode45.*

The maximum recorded position and velocity component errors were approximately:

| Verification Quantity | Maximum Absolute Error |
|---|---:|
| Position | 1.22 × 10⁻¹⁵ m |
| Velocity | 3.55 × 10⁻¹⁵ m/s |

All six state components satisfied the preliminary analytical verification thresholds for the tested short-duration simulation.

### Numerical Convergence

A scalar exponential-decay benchmark was used to investigate the convergence behavior of the custom RK4 implementation.

![RK4 Numerical Convergence](results-and-plots/RK4_Convergence_Plot.png)

*Figure 2. RK4 numerical convergence compared with theoretical fourth-order behavior.*

| Time Step (s) | Maximum Absolute Error | Observed Convergence Order |
|---:|---:|---:|
| 0.2000 | 5.7970 × 10⁻⁶ | — |
| 0.1000 | 3.3324 × 10⁻⁷ | 4.1207 |
| 0.0500 | 1.9976 × 10⁻⁸ | 4.0602 |
| 0.0250 | 1.2227 × 10⁻⁹ | 4.0301 |
| 0.0125 | 7.5629 × 10⁻¹¹ | 4.0150 |

The observed convergence order approaches the theoretical fourth-order value as the integration time step decreases. These findings support the numerical consistency of the RK4 implementation for the selected analytical benchmark.

### Atmospheric Behavior

The atmospheric component reproduces the expected variation of temperature, pressure, and density throughout the modeled tropospheric altitude range.

![International Standard Atmosphere](results-and-plots/ISA_Atmospheric_Properties.png)

*Figure 3. Calculated atmospheric temperature, pressure, and density as functions of altitude.*

### Aerodynamic Force Characteristics

The independent aerodynamic model was evaluated under prescribed airflow conditions to investigate the relationship between drag magnitude and environmental parameters.

![Aerodynamic Force Characteristics](results-and-plots/Aerodynamic_Characteristics.png)

*Figure 4. Aerodynamic force variation with airflow velocity, altitude, and atmospheric density.*

The calculated behavior is consistent with the expected quadratic dependence on airflow velocity and linear dependence on atmospheric density.

### Numerical Solver Performance

Computational performance was investigated by comparing numerical accuracy and execution runtime across five RK4 time-step configurations and five ode45 tolerance configurations.

![Numerical Solver Performance](results-and-plots/Solver_Performance_Comparison.png)

*Figure 5. Comparison of computational runtime and maximum sampled numerical error.*

The archived results demonstrate that RK4 achieved shorter execution times across the tested scalar benchmark configurations, while ode45 achieved the smallest sampled numerical error of approximately 2.1378 × 10⁻¹².

These results are conditional on the selected benchmark, computational environment, solver configurations, and output time grids.

The archived performance figure and numerical timing table were generated during separate executions.

### Environmental Sensitivity Analysis

A one-at-a-time parameter sensitivity investigation was conducted to evaluate the influence of independent input variations on calculated aerodynamic force.

![Environmental Sensitivity Analysis](results-and-plots/Environmental_Sensitivity_Plot.png)

*Figure 6. Normalized aerodynamic force response to independent parameter variations.*

| Parameter | Force Response at −50% Variation | Force Response at +50% Variation | Local Normalized Sensitivity |
|---|---:|---:|---:|
| Airspeed | −75% | +125% | 2 |
| Atmospheric density | −50% | +50% | 1 |
| Drag coefficient | −50% | +50% | 1 |
| Reference area | −50% | +50% | 1 |

The sensitivity findings are consistent with the mathematical relationships governing the independent aerodynamic force model.

These results do not represent coupled trajectory sensitivity.

## Computational Verification

Verification activities were incorporated throughout the investigation to assess mathematical consistency and numerical accuracy.

The verification framework was organized into three principal development phases.

| Development Phase | Verification Scope | Principal Findings |
|---|---|---|
| [Phase 2](verification/phase-2-numerical/) | Numerical integration and analytical verification | Near fourth-order RK4 convergence and analytical agreement for six-state gravity-only motion |
| [Phase 3](verification/phase-3-environmental/) | Atmospheric and aerodynamic component verification | All six archived automated environmental checks reported passing |
| [Phase 4](verification/phase-4-performance-and-sensitivity/) | Solver performance and environmental sensitivity | Benchmark-specific numerical performance comparison and expected component sensitivity relationships |

The verification results support the consistency of the implemented numerical methods and component models within the tested conditions.

Computational verification does not constitute experimental validation.

See the [Computational Verification directory](verification/) for the complete original reports and supporting numerical evidence.

## Modeling Assumptions and Limitations

The investigation incorporates several idealized modeling assumptions:

- Point-mass translational motion.
- Uniform gravitational acceleration.
- Locally flat, nonrotating Earth.
- Unpowered and nonrotating motion.
- Constant aerodynamic drag coefficient.
- Constant reference area.
- Tropospheric atmospheric representation.
- Absence of lift and rotational dynamics.
- Absence of experimental flight validation.

The implemented trajectory model currently incorporates gravity-only dynamics. Atmospheric and aerodynamic models were developed and verified as independent computational components.

The coupled environmental trajectory model, ground-crossing detection, full-flight performance metrics, and complete full-flight acceptance testing remain outstanding.

## Repository Organization

| Directory | Contents |
|---|---|
| [documentation](documentation/) | Original project definition, mathematical model, and technical report |
| [matlab](matlab/) | All 14 original MATLAB computational source files |
| [results-and-plots](results-and-plots/) | Original engineering visualizations and editable MATLAB figures |
| [verification](verification/) | Phase-specific verification reports and supporting numerical evidence |
| [verification/phase-2-numerical](verification/phase-2-numerical/) | Numerical integration, convergence, and gravity-only analytical verification |
| [verification/phase-3-environmental](verification/phase-3-environmental/) | Atmospheric and aerodynamic component verification |
| [verification/phase-4-performance-and-sensitivity](verification/phase-4-performance-and-sensitivity/) | Numerical solver benchmarking and environmental sensitivity analysis |
| [presentation](presentation/) | Original eight-slide technical presentation |
| [MATLAB_REQUIREMENTS.md](MATLAB_REQUIREMENTS.md) | Computational software requirements and execution instructions |
| [FILE_MANIFEST.md](FILE_MANIFEST.md) | Comprehensive repository configuration inventory |

## Repository Completeness

| Original Engineering Material | Quantity |
|---|---:|
| Engineering documentation | 3 |
| MATLAB computational source files | 14 |
| Editable MATLAB figure files | 6 |
| Original standalone PNG visualizations | 5 |
| Phase verification reports | 3 |
| Supporting numerical evidence files | 8 |
| Technical presentation | 1 |
| **Total original engineering files** | **40** |

The repository also includes supplementary engineering documentation, Git configuration files, and one additional archived visualization recovered directly from the original Phase 4 Verification Report.

See the [Repository File Manifest](FILE_MANIFEST.md) for the complete configuration inventory.

## MATLAB Execution

The original computational implementation is available in the [matlab directory](matlab/).

Open MATLAB and navigate to the repository's MATLAB source directory:

```matlab
cd('matlab')
```

The original executable computational scripts may then be evaluated individually.

| MATLAB Command | Computational Study |
|---|---|
| `main` | Three-dimensional gravity-only trajectory |
| `validation` | Numerical convergence and analytical verification |
| `atmospherevalidation` | Atmospheric property characterization |
| `environmentvalidation` | Environmental component verification |
| `environmentplots` | Aerodynamic force characterization |
| `solvercomparison` | Numerical solver accuracy and runtime benchmarking |
| `sensitivityanalysis` | Environmental sensitivity analysis |

Additional software requirements and computational reproducibility considerations are documented in [MATLAB_REQUIREMENTS.md](MATLAB_REQUIREMENTS.md).

## Technical Competencies

| Engineering Discipline | Demonstrated Competencies |
|---|---|
| Engineering Dynamics | Three-dimensional translational motion and state-space representation |
| Numerical Methods | Runge–Kutta integration, adaptive integration, and convergence assessment |
| Scientific Computing | MATLAB programming and modular computational development |
| Atmospheric Modeling | Altitude-dependent atmospheric property calculations |
| Fluid Mechanics | Aerodynamic drag characterization |
| Engineering Analysis | Numerical error assessment, computational benchmarking, and sensitivity studies |
| Systems Engineering | Functional requirements and engineering traceability |
| Verification | Analytical comparison and component-level acceptance testing |
| Data Visualization | Three-dimensional trajectory plots and engineering performance visualizations |
| Technical Communication | Engineering reporting, mathematical documentation, and technical presentation |

## Software and Computational Tools

- MATLAB
- Classical fourth-order Runge–Kutta integration
- MATLAB ode45
- MATLAB numerical analysis and visualization tools
- MATLAB timeit performance benchmarking

## Engineering Significance

This project demonstrates the application of fundamental engineering dynamics, numerical analysis, atmospheric modeling, and scientific computing within a structured independent engineering investigation.

Rather than treating computational modeling as an isolated programming exercise, the investigation emphasizes mathematical formulation, systematic verification, numerical convergence, engineering interpretation, and transparent communication of modeling limitations.

The project establishes a documented foundation for further development of coupled environmental trajectory simulation and more comprehensive system-level verification.

## Supporting Engineering Documentation

The original engineering documentation and technical materials provide detailed mathematical formulations, computational methodology, functional requirements, verification procedures, and recorded numerical findings.

- [Project Definition](documentation/Project%20Definition.rtf)
- [Mathematical Model](documentation/Mathematical%20Model.docx)
- [Technical Report](documentation/Technical%20Report.docx)
- [Phase 2 Verification Report](verification/phase-2-numerical/Phase%202%20Verification%20Report.docx)
- [Phase 3 Verification Report](verification/phase-3-environmental/Phase%203%20Verification%20Report.docx)
- [Phase 4 Verification Report](verification/phase-4-performance-and-sensitivity/Phase%204%20Verification%20Report.docx)
- [Technical Presentation](presentation/Dynamic%20Trajectory%20Simulation.pptx)

## Authorship

This independent engineering project was developed by Addisyn Carruthers.

The original engineering documentation, computational source code, generated figures, numerical results, verification records, and technical presentation materials are preserved within this repository.

Supplementary repository documentation supports engineering communication, technical accessibility, configuration management, and engineering file traceability.

The original archived numerical results have not been independently regenerated during repository preparation.
