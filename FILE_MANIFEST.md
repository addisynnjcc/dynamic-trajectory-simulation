
# Repository File Manifest

## 1. Project Identification

| Item | Description |
|---|---|
| Project | Dynamic Trajectory Simulation Using Numerical Methods |
| Project ID | DTS-01 |
| Author | Addisyn Carruthers |
| Project Year | 2026 |
| Repository | dynamic-trajectory-simulation |
| Project Classification | Independent Computational Aerospace Engineering Project |
| Primary Computational Environment | MATLAB |

## 2. Purpose

This manifest establishes a comprehensive configuration inventory of the original engineering materials and supplementary repository documentation associated with the Dynamic Trajectory Simulation Using Numerical Methods project.

The manifest supports:

- Engineering configuration management.
- Original file preservation.
- Computational source code traceability.
- Technical documentation traceability.
- Verification record identification.
- Engineering visualization identification.
- Repository completeness assessment.
- Distinction between original engineering deliverables and supplementary repository materials.

## 3. Original Engineering File Inventory

| Category | File Format | Quantity |
|---|---|---:|
| Engineering documentation | RTF, DOCX | 3 |
| MATLAB computational implementation | M | 14 |
| Native MATLAB engineering figures | FIG | 6 |
| Engineering visualization images | PNG | 5 |
| Phase verification reports | DOCX | 3 |
| Supporting verification evidence | PNG | 8 |
| Technical presentation | PPTX | 1 |
| **Total** | | **40** |

## 4. Engineering Documentation

Directory: [documentation](documentation/)

| ID | Original Filename |
|---|---|
| DOC-001 | [Project Definition.rtf](documentation/Project%20Definition.rtf) |
| DOC-002 | [Mathematical Model.docx](documentation/Mathematical%20Model.docx) |
| DOC-003 | [Technical Report.docx](documentation/Technical%20Report.docx) |

**Total original files: 3**

These documents preserve the original engineering requirements, mathematical formulations, computational methodology, numerical findings, engineering interpretation, and technical conclusions.

## 5. MATLAB Computational Implementation

Directory: [matlab](matlab/)

| ID | Original Filename |
|---|---|
| SRC-001 | [analyticalmotion.m](matlab/analyticalmotion.m) |
| SRC-002 | [analyticalsolution.m](matlab/analyticalsolution.m) |
| SRC-003 | [atmosphere.m](matlab/atmosphere.m) |
| SRC-004 | [atmospherevalidation.m](matlab/atmospherevalidation.m) |
| SRC-005 | [dragforce.m](matlab/dragforce.m) |
| SRC-006 | [environmentplots.m](matlab/environmentplots.m) |
| SRC-007 | [environmentvalidation.m](matlab/environmentvalidation.m) |
| SRC-008 | [equationsofmotion.m](matlab/equationsofmotion.m) |
| SRC-009 | [main.m](matlab/main.m) |
| SRC-010 | [parameters.m](matlab/parameters.m) |
| SRC-011 | [rk4solver.m](matlab/rk4solver.m) |
| SRC-012 | [sensitivityanalysis.m](matlab/sensitivityanalysis.m) |
| SRC-013 | [solvercomparison.m](matlab/solvercomparison.m) |
| SRC-014 | [validation.m](matlab/validation.m) |

**Total original files: 14**

These files preserve the complete original computational implementation, including numerical integration, mathematical modeling, analytical reference solutions, environmental components, computational verification, performance benchmarking, and sensitivity analysis.

Individual source file descriptions are available in the [MATLAB Computational Implementation README](matlab/README.md).

## 6. Engineering Results and Plots

Directory: [results-and-plots](results-and-plots/)

### 6.1 Native MATLAB Figure Files

| ID | Original Filename |
|---|---|
| FIG-001A | [Gravity_Only_Trajectory_01.fig](results-and-plots/Gravity_Only_Trajectory_01.fig) |
| FIG-002A | [RK4_Convergence_Plot.fig](results-and-plots/RK4_Convergence_Plot.fig) |
| FIG-003A | [ISA_Atmospheric_Properties.fig](results-and-plots/ISA_Atmospheric_Properties.fig) |
| FIG-004A | [Aerodynamic_Characteristics.fig](results-and-plots/Aerodynamic_Characteristics.fig) |
| FIG-005A | [Solver_Performance_Comparison.fig](results-and-plots/Solver_Performance_Comparison.fig) |
| FIG-006A | [Environmental_Sensitivity_Plot.fig](results-and-plots/Environmental_Sensitivity_Plot.fig) |

**Total original MATLAB FIG files: 6**

### 6.2 Original PNG Visualization Files

| ID | Original Filename |
|---|---|
| FIG-001B | [Gravity_Only_Trajectory_01.png](results-and-plots/Gravity_Only_Trajectory_01.png) |
| FIG-002B | [RK4_Convergence_Plot.png](results-and-plots/RK4_Convergence_Plot.png) |
| FIG-003B | [ISA_Atmospheric_Properties.png](results-and-plots/ISA_Atmospheric_Properties.png) |
| FIG-004B | [Aerodynamic_Characteristics.png](results-and-plots/Aerodynamic_Characteristics.png) |
| FIG-006B | [Environmental_Sensitivity_Plot.png](results-and-plots/Environmental_Sensitivity_Plot.png) |

**Total original PNG files: 5**

### 6.3 Supplementary Archived Visualization

| ID | Filename | Description |
|---|---|---|
| FIG-005B | [Solver_Performance_Comparison.png](results-and-plots/Solver_Performance_Comparison.png) | Original visualization recovered directly from the embedded image within the Phase 4 Verification Report |

The recovered PNG visualization is classified as a supplementary repository file because it was not included as a standalone file in the original project archive.

No numerical results were regenerated to produce this image.

**Total original standalone figure files: 11**

**Total supplementary visualization files: 1**

## 7. Phase 2 — Numerical Verification

Directory: [verification/phase-2-numerical](verification/phase-2-numerical/)

| ID | Original Filename |
|---|---|
| VER-001 | [Phase 2 Verification Report.docx](verification/phase-2-numerical/Phase%202%20Verification%20Report.docx) |
| EVD-001 | [Solver_Benchmark_01.png](verification/phase-2-numerical/Solver_Benchmark_01.png) |
| EVD-002 | [RK4_Convergence_Results.png](verification/phase-2-numerical/RK4_Convergence_Results.png) |
| EVD-003 | [Gravity_Only_Verification.png](verification/phase-2-numerical/Gravity_Only_Verification.png) |

**Total original files: 4**

These records preserve the analytical scalar benchmark, RK4 numerical convergence investigation, and six-state gravity-only analytical verification.

## 8. Phase 3 — Environmental Component Verification

Directory: [verification/phase-3-environmental](verification/phase-3-environmental/)

| ID | Original Filename |
|---|---|
| VER-002 | [Phase 3 Verification Report.docx](verification/phase-3-environmental/Phase%203%20Verification%20Report.docx) |
| EVD-004 | [Environmental_Verification_01.png](verification/phase-3-environmental/Environmental_Verification_01.png) |
| EVD-005 | [Environmental_Verification_02.png](verification/phase-3-environmental/Environmental_Verification_02.png) |

**Total original files: 3**

These records preserve the original atmospheric and aerodynamic component modeling results and the six automated environmental acceptance checks.

## 9. Phase 4 — Numerical Solver Performance and Environmental Sensitivity

Directory: [verification/phase-4-performance-and-sensitivity](verification/phase-4-performance-and-sensitivity/)

| ID | Original Filename |
|---|---|
| VER-003 | [Phase 4 Verification Report.docx](verification/phase-4-performance-and-sensitivity/Phase%204%20Verification%20Report.docx) |
| EVD-006 | [Solver_Accuracy_Comparison.png](verification/phase-4-performance-and-sensitivity/Solver_Accuracy_Comparison.png) |
| EVD-007 | [Solver_Performance_Results.png](verification/phase-4-performance-and-sensitivity/Solver_Performance_Results.png) |
| EVD-008 | [Environmental_Sensitivity_Results.png](verification/phase-4-performance-and-sensitivity/Environmental_Sensitivity_Results.png) |

**Total original files: 4**

These records preserve the numerical solver accuracy comparison, computational runtime benchmarking, and independent environmental sensitivity findings.

## 10. Technical Presentation

Directory: [presentation](presentation/)

| ID | Original Filename |
|---|---|
| PRES-001 | [Dynamic Trajectory Simulation.pptx](presentation/Dynamic%20Trajectory%20Simulation.pptx) |

**Total original files: 1**

The original eight-slide PowerPoint presentation preserves the technical communication materials developed for the independent computational engineering investigation.

## 11. Supplementary Repository Documentation

The following supplementary files were established during preparation of the engineering portfolio repository.

These files support technical accessibility, repository navigation, configuration management, engineering interpretation, and file traceability.

| ID | Repository File |
|---|---|
| REP-001 | [README.md](README.md) |
| REP-002 | [documentation/README.md](documentation/README.md) |
| REP-003 | [matlab/README.md](matlab/README.md) |
| REP-004 | [results-and-plots/README.md](results-and-plots/README.md) |
| REP-005 | [verification/README.md](verification/README.md) |
| REP-006 | [verification/phase-2-numerical/README.md](verification/phase-2-numerical/README.md) |
| REP-007 | [verification/phase-3-environmental/README.md](verification/phase-3-environmental/README.md) |
| REP-008 | [verification/phase-4-performance-and-sensitivity/README.md](verification/phase-4-performance-and-sensitivity/README.md) |
| REP-009 | [presentation/README.md](presentation/README.md) |
| REP-010 | [MATLAB_REQUIREMENTS.md](MATLAB_REQUIREMENTS.md) |
| REP-011 | [.gitignore](.gitignore) |
| REP-012 | [.gitattributes](.gitattributes) |
| REP-013 | [FILE_MANIFEST.md](FILE_MANIFEST.md) |

**Total supplementary documentation and configuration files: 13**

An additional archived visualization, FIG-005B, is documented in Section 6.3.

**Total supplementary repository files: 14**

## 12. Original-to-Repository Directory Mapping

| Original Project Archive Location | Repository Location |
|---|---|
| Project Definition.rtf | documentation/ |
| Mathematical Model.docx | documentation/ |
| Technical Report.docx | documentation/ |
| MATLAB Code/ | matlab/ |
| Results and Plots/ | results-and-plots/ |
| Validation/ | verification/ and corresponding phase subdirectories |
| Dynamic Trajectory Simulation.pptx | presentation/ |

The repository organization was established according to the functional engineering roles of the original project materials.

Original filenames and native file formats have been retained.

## 13. Excluded Materials

No original substantive engineering deliverables from the supplied Dynamic Trajectory Simulation project archive were intentionally excluded.

The original ZIP container is not duplicated within the repository because its individual engineering files are organized and accessible throughout the repository.

The Git configuration excludes future temporary application files, automatically generated development artifacts, MATLAB backup files, and operating system files.

These exclusions do not apply to the original engineering deliverables.

## 14. Repository Completeness Summary

| Inventory Category | Quantity |
|---|---:|
| Original engineering files supplied | 40 |
| Original engineering files intentionally excluded | 0 |
| Original engineering files accounted for | 40 |
| Supplementary repository documentation and configuration files | 13 |
| Supplementary recovered archival visualization | 1 |
| **Expected total tracked repository files** | **54** |

The repository inventory accounts for all original engineering documents, MATLAB source code, engineering figures, verification reports, supporting evidence, and technical presentation materials.

The expected total is subject to confirmation during the final repository completeness review.

## 15. Configuration Management

Repository-specific inventory identification numbers have been assigned to support engineering documentation traceability.

These identification numbers were established during repository preparation and do not represent identifiers assigned during the original computational investigation.

Git version control provides a historical record of repository development, documentation, and configuration changes.

Subsequent changes to the repository inventory should be reflected in future revisions of this manifest.

## 16. Preservation and Computational Reproducibility

The original engineering materials are retained in their native file formats.

The supplementary repository documentation does not replace the original engineering documentation, computational implementation, or verification records.

Preservation of the original computational files and recorded engineering results does not independently establish complete computational reproducibility.

Exact original MATLAB release compatibility and complete independent regeneration of the archived numerical results have not been established during repository preparation.

## 17. Authorship

The original engineering investigation was developed by Addisyn Carruthers as an independent computational aerospace engineering project.

Supplementary repository documentation was established to support public engineering portfolio presentation, technical communication, configuration management, and engineering file traceability.

Third-party computational software remains subject to its respective licensing conditions.

## 18. Revision History

| Revision | Description |
|---|---|
| Rev. 00 | Initial repository file manifest accounting for 40 original engineering files and 14 supplementary repository files |

[Return to Main Repository](README.md)
