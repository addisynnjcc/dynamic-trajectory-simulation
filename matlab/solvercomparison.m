clear;
clc;
close all;

%% Define Benchmark Problem

f = @(t,y) -y;

y0 = 1;
tspan = [0 1];

%% RK4 Solver Settings

h_values = [0.2 0.1 0.05 0.025 0.0125];

%% ode45 Solver Settings

tol_values = [1e-3 1e-5 1e-7 1e-9 1e-11];

%% Initialize Results Arrays

rk4_errors = zeros(size(h_values));
rk4_runtime = zeros(size(h_values));

ode45_errors = zeros(size(tol_values));
ode45_runtime = zeros(size(tol_values));

%% Display Benchmark Configuration

disp('STANDARDIZED SOLVER BENCHMARK');

fprintf('Initial condition: %.2f\n', y0);

fprintf('Simulation duration: %.2f s\n', ...
    tspan(2) - tspan(1));

disp('RK4 time steps:');
disp(h_values);

disp('ode45 relative tolerances:');
disp(tol_values);

%% RK4 Accuracy Study

for i = 1:length(h_values)

    h = h_values(i);

    [t_rk4, y_rk4] = rk4solver(f, tspan, y0, h);

    y_exact = exp(-t_rk4);

    rk4_errors(i) = max(abs(y_rk4 - y_exact));

end

%% ode45 Accuracy Study

for i = 1:length(tol_values)

    tol = tol_values(i);

    options = odeset('RelTol', tol, ...
        'AbsTol', tol/100);

    [t_ode, y_ode] = ode45(f, tspan, y0, options);

    y_exact = exp(-t_ode);

    ode45_errors(i) = max(abs(y_ode - y_exact));

end

%% Display RK4 Results

disp('RK4 ACCURACY RESULTS');

rk4_results = table(h_values', rk4_errors', ...
    'VariableNames', {'TimeStep', 'MaxError'});

disp(rk4_results);

%% Display ode45 Results

disp('ODE45 ACCURACY RESULTS');

ode45_results = table(tol_values', ode45_errors', ...
    'VariableNames', {'RelativeTolerance', 'MaxError'});

disp(ode45_results);

%% RK4 Runtime Benchmark

for i = 1:length(h_values)

    h = h_values(i);

    solver = @() rk4solver(f, tspan, y0, h);

    rk4_runtime(i) = timeit(solver);

end

%% ode45 Runtime Benchmark

for i = 1:length(tol_values)

    tol = tol_values(i);

    options = odeset('RelTol', tol, ...
        'AbsTol', tol/100);

    solver = @() ode45(f, tspan, y0, options);

    ode45_runtime(i) = timeit(solver);

end

%% Compile RK4 Performance Results

rk4_performance = table( ...
    h_values', rk4_errors', rk4_runtime'*1000, ...
    'VariableNames', ...
    {'TimeStep', 'MaxError', 'Runtime_ms'});

disp('RK4 PERFORMANCE RESULTS');
disp(rk4_performance);

%% Compile ode45 Performance Results

ode45_performance = table( ...
    tol_values', ode45_errors', ode45_runtime'*1000, ...
    'VariableNames', ...
    {'RelativeTolerance', 'MaxError', 'Runtime_ms'});

disp('ODE45 PERFORMANCE RESULTS');
disp(ode45_performance);

%% Accuracy vs. Runtime Comparison

figure('Color', 'w');

loglog(rk4_runtime*1000, rk4_errors, ...
    'bo', 'MarkerSize', 8, 'LineWidth', 2);

hold on;

loglog(ode45_runtime*1000, ode45_errors, ...
    'rs', 'MarkerSize', 8, 'LineWidth', 2);

grid on;

xlabel('Computational Runtime (ms)');
ylabel('Maximum Absolute Error');

title('Numerical Solver Performance Comparison');

legend('RK4', 'ode45', 'Location', 'best');

hold off;