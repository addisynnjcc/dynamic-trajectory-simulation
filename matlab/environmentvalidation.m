clear;
clc;
close all;

%% Load Physical Parameters
p = parameters();

%% Define Test Conditions
altitudes = [0; 5000; 11000];
airSpeed = 5;

%% Calculate Atmospheric Density
rho = atmosphere(altitudes);

%% Calculate Aerodynamic Drag
Fd = dragforce(rho, p.Cd, p.area, airSpeed);

%% Display Results
results = table(altitudes, rho, Fd, ...
    'VariableNames', ...
    {'Altitude_m', 'Density_kg_m3', 'Drag_N'});

disp('ENVIRONMENTAL MODEL VERIFICATION');
disp(results);

%% Automated Environmental Verification

% ISA reference density values (kg/m^3)
rho_ref = [1.2250; 0.73612; 0.36392];

% Calculate percentage error
rho_error = abs(rho - rho_ref) ./ rho_ref * 100;

% ENV-01: Atmospheric density
test1 = all(rho_error <= 0.1);

% ENV-02: Zero airflow
Fd_zero = dragforce(p.rho0, p.Cd, p.area, 0);
test2 = (Fd_zero == 0);

% ENV-03: Quadratic drag relationship
Fd_5 = dragforce(p.rho0, p.Cd, p.area, 5);
Fd_10 = dragforce(p.rho0, p.Cd, p.area, 10);

ratio = Fd_10 / Fd_5;
test3 = abs(ratio - 4) <= 1e-10;

% ENV-04: Atmospheric density trend
test4 = all(diff(rho) < 0);

% ENV-05: Drag force trend
test5 = all(diff(Fd) < 0);

% ENV-06: Atmospheric temperature
[~, T, ~] = atmosphere(altitudes);
T_ref = [288.15; 255.65; 216.65];

test6 = all(abs(T - T_ref) <= 0.01);

%% Compile Verification Results

TestID = ["ENV-01"; "ENV-02"; "ENV-03"; ...
    "ENV-04"; "ENV-05"; "ENV-06"];

TestName = ["Atmospheric Density"; ...
    "Zero Airflow"; ...
    "Quadratic Drag"; ...
    "Density Trend"; ...
    "Drag Trend"; ...
    "Atmospheric Temperature"];

passed = [test1; test2; test3; ...
    test4; test5; test6];

Status = repmat("FAIL", 6, 1);
Status(passed) = "PASS";

verification = table(TestID, TestName, Status);

disp('AUTOMATED ENVIRONMENTAL VERIFICATION');
disp(verification);

fprintf('Tests passed: %d / %d\n', ...
    sum(passed), length(passed));

