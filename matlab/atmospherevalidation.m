clear;
clc;
close all;

%% Define Altitude Range
z = 0:100:11000;

%% Calculate Atmospheric Properties
[rho, T, P] = atmosphere(z);

%% Generate Atmospheric Properties Plots
figure('Color', 'w');

subplot(1,3,1);
plot(T, z/1000, 'b-', 'LineWidth', 2);
grid on;
xlabel('Temperature (K)');
ylabel('Altitude (km)');
title('Temperature');

subplot(1,3,2);
plot(P/1000, z/1000, 'b-', 'LineWidth', 2);
grid on;
xlabel('Pressure (kPa)');
ylabel('Altitude (km)');
title('Pressure');

subplot(1,3,3);
plot(rho, z/1000, 'b-', 'LineWidth', 2);
grid on;
xlabel('Density (kg/m^3)');
ylabel('Altitude (km)');
title('Density');

sgtitle('International Standard Atmosphere');
