clear;
clc;
close all;

%% Load Baseline Parameters

p = parameters();

V0 = 5;
rho0 = p.rho0;
Cd0 = p.Cd;
A0 = p.area;

%% Calculate Baseline Drag

Fd0 = dragforce(rho0, Cd0, A0, V0);

%% Define Parameter Variation

variation = -50:1:50;
factor = 1 + variation/100;

%% Individual Parameter Sweeps

Fd_velocity = dragforce(rho0, Cd0, A0, ...
    V0 .* factor);

Fd_density = dragforce(rho0 .* factor, ...
    Cd0, A0, V0);

Fd_coefficient = dragforce(rho0, ...
    Cd0 .* factor, A0, V0);

Fd_area = dragforce(rho0, Cd0, ...
    A0 .* factor, V0);

%% Normalize Results

S_velocity = (Fd_velocity/Fd0 - 1)*100;
S_density = (Fd_density/Fd0 - 1)*100;
S_coefficient = (Fd_coefficient/Fd0 - 1)*100;
S_area = (Fd_area/Fd0 - 1)*100;

%% Display Baseline Results

disp('ENVIRONMENTAL SENSITIVITY ANALYSIS');

fprintf('Baseline drag force: %.6f N\n', Fd0);

%% Compile Sensitivity Results

Parameter = ["Airspeed"; "Air Density"; ...
    "Drag Coefficient"; "Reference Area"];

Decrease50 = [S_velocity(1); S_density(1); ...
    S_coefficient(1); S_area(1)];

Increase50 = [S_velocity(end); S_density(end); ...
    S_coefficient(end); S_area(end)];

results = table(Parameter, Decrease50, Increase50);

disp(results);

%% Generate Sensitivity Comparison Figure

figure('Color', 'w');

plot(variation, S_velocity, ...
    'b-', 'LineWidth', 2.5);

hold on;

plot(variation, S_density, ...
    'r--', 'LineWidth', 2);

xline(0, 'k:');
yline(0, 'k:');

grid on;

xlabel('Input Parameter Variation (%)');
ylabel('Drag Force Variation (%)');

title('Aerodynamic Drag Sensitivity Analysis');

legend('Airspeed', ...
    'Density, Drag Coefficient, and Area', ...
    'Location', 'northwest');

xlim([-50 50]);

hold off;
