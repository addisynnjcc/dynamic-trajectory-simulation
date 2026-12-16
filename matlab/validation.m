clear;
clc;
close all;

%% Define Benchmark Problem
f = @(t,y) -y;
y0 = 1;
tspan = [0 1];
h = 0.01;

%% RK4 Solution
[t_rk4, y_rk4] = rk4solver(f, tspan, y0, h);

%% ode45 Solution
[t_ode, y_ode] = ode45(f, tspan, y0);

%% Analytical Reference
exact_rk4 = exp(-t_rk4);
exact_ode = exp(-t_ode);

%% Calculate Absolute Errors
error_rk4 = abs(y_rk4 - exact_rk4);
error_ode = abs(y_ode - exact_ode);

%% Maximum Absolute Error
max_error_rk4 = max(error_rk4);
max_error_ode = max(error_ode);

%% Display Results
fprintf('NUMERICAL VERIFICATION RESULTS\n');
fprintf('------------------------------\n');
fprintf('RK4 maximum error:   %.6e\n', max_error_rk4);
fprintf('ode45 maximum error: %.6e\n', max_error_ode);

%% RK4 Convergence Study

h_values = [0.2 0.1 0.05 0.025 0.0125];

errors = zeros(size(h_values));

for i = 1:length(h_values)

    h = h_values(i);

    [t_test, y_test] = rk4solver(f, tspan, y0, h);

    y_exact = exp(-t_test);

    errors(i) = max(abs(y_test - y_exact));

end

%% Calculate Observed Convergence Order

order = log(errors(1:end-1) ./ errors(2:end)) ...
    ./ log(h_values(1:end-1) ./ h_values(2:end));

%% Display Convergence Results

disp('RK4 CONVERGENCE STUDY');

results = table(h_values', errors', ...
    'VariableNames', {'TimeStep', 'MaxError'});

disp(results);

disp('Observed convergence order:');
disp(order');

%% Generate Convergence Plot

figure('Color', 'w');

loglog(h_values, errors, 'bo-', ...
    'LineWidth', 2, 'MarkerSize', 7);

hold on;

reference = errors(1) * ...
    (h_values / h_values(1)).^4;

loglog(h_values, reference, 'k--', ...
    'LineWidth', 1.5);

grid on;

xlabel('Time Step (s)');
ylabel('Maximum Absolute Error');

title('RK4 Numerical Convergence Study');

legend('RK4 Numerical Error', ...
    'Fourth-Order Reference', ...
    'Location', 'best');

hold off;

%% Gravity-Only Analytical Verification

p = parameters();

% Temporary verification conditions
s0 = [p.r0; 3; 2; 4];

tspan = [0 0.5];
h = 0.01;

%% Numerical Solutions

[t_ode, s_ode] = ode45( ...
    @(t,s) equationsofmotion(t,s,p), ...
    tspan, s0);

[t_rk4, s_rk4] = rk4solver( ...
    @(t,s) equationsofmotion(t,s,p), ...
    tspan, s0, h);

%% Analytical Reference

exact_ode = zeros(size(s_ode));
exact_rk4 = zeros(size(s_rk4));

for i = 1:length(t_ode)
    exact_ode(i,:) = analyticalmotion( ...
        t_ode(i), s0, p)';
end

for i = 1:length(t_rk4)
    exact_rk4(i,:) = analyticalmotion( ...
        t_rk4(i), s0, p)';
end

%% Calculate Absolute Errors

error_ode = abs(s_ode - exact_ode);
error_rk4 = abs(s_rk4 - exact_rk4);

max_error_ode = max(error_ode, [], 1);
max_error_rk4 = max(error_rk4, [], 1);

%% Display Verification Results

disp('GRAVITY-ONLY VERIFICATION');

variables = {'X (m)'; 'Y (m)'; 'Z (m)'; ...
    'Vx (m/s)'; 'Vy (m/s)'; 'Vz (m/s)'};

results = table(variables, ...
    max_error_ode', max_error_rk4', ...
    'VariableNames', ...
    {'StateVariable', 'ODE45_Error', 'RK4_Error'});

disp(results);


