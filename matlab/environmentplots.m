clear;
clc;
close all;

%% Load Parameters
p = parameters();

%% Define Environmental Conditions
V = 0:0.1:10;
z = 0:100:11000;
V_constant = 5;

%% Calculate Atmospheric Density
rho = atmosphere(z);

%% Calculate Drag Magnitudes
Fd_speed = dragforce(p.rho0, p.Cd, p.area, V);

Fd_altitude = dragforce(rho, p.Cd, ...
    p.area, V_constant);

%% Generate Engineering Plots
figure('Color', 'w');

subplot(1,3,1);
plot(V, Fd_speed, 'b-', 'LineWidth', 2);
grid on;
xlabel('Airspeed (m/s)');
ylabel('Drag Force (N)');
title('Drag vs. Airspeed');

subplot(1,3,2);
plot(z/1000, Fd_altitude, 'r-', 'LineWidth', 2);
grid on;
xlabel('Altitude (km)');
ylabel('Drag Force (N)');
title('Drag vs. Altitude');

subplot(1,3,3);
plot(rho, Fd_altitude, 'k-', 'LineWidth', 2);
grid on;
xlabel('Air Density (kg/m^3)');
ylabel('Drag Force (N)');
title('Drag vs. Density');

sgtitle('Aerodynamic Force Characteristics');
