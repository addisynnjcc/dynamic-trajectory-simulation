function [t, y] = rk4solver(f, tspan, y0, h)
% DTS-01: Numerical Integration
% Classical fourth-order Runge-Kutta solver

%% Initialize Time Vector
t = tspan(1):h:tspan(2);

%% Preallocate Solution Matrix
y = zeros(length(t), length(y0));
y(1,:) = y0(:)';

%% RK4 Integration
for i = 1:length(t)-1

    ti = t(i);
    yi = y(i,:)';

    k1 = f(ti, yi);
    k2 = f(ti + h/2, yi + h*k1/2);
    k3 = f(ti + h/2, yi + h*k2/2);
    k4 = f(ti + h, yi + h*k3);

    y(i+1,:) = (yi + ...
        h*(k1 + 2*k2 + 2*k3 + k4)/6)';

end

t = t';

end