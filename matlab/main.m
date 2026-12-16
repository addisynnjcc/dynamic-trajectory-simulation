clear;
clc;
close all;

%% Load Simulation Parameters
p = parameters();

%% Initialize State Vector
% Example prescribed Cartesian velocity (m/s)
v_initial = [3; 2; 4];

s0 = [p.r0; v_initial];

%% Display Initial State
disp('Initial state vector:');
disp(s0);

%% Numerical Integration Settings
tspan = [0 0.5];

%% Solve Equations of Motion Using ode45
[t, s] = ode45(@(t,s) equationsofmotion(t,s,p), ...
    tspan, s0);

%% Display Final State
disp('Final state vector:');
disp(s(end,:)');

%% Solve Equations of Motion Using RK4
h = 0.01;

[t_rk4, s_rk4] = rk4solver( ...
    @(t,s) equationsofmotion(t,s,p), ...
    tspan, s0, h);

%% 3D Trajectory Visualization
figure('Color', 'w');

plot3(s(:,1), s(:,2), s(:,3), ...
    'b-', 'LineWidth', 2);

hold on;

plot3(s_rk4(:,1), s_rk4(:,2), s_rk4(:,3), ...
    'r--', 'LineWidth', 1.5);

grid on;
axis equal;
view(3);

xlabel('X Position (m)');
ylabel('Y Position (m)');
zlabel('Z Position (m)');

title('Gravity-Only Trajectory');

legend('ode45', 'RK4', 'Location', 'best');

hold off;


