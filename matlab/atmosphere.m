function [rho, T, P] = atmosphere(z)
% All dimensional quantities are in SI units.

%% Atmospheric Constants
T0 = 288.15;       % K
P0 = 101325;       % Pa
L = 0.0065;        % K/m
R = 287.05;        % J/(kg*K)
g = 9.80665;       % m/s^2

%% Validate Altitude
if any(z(:) < 0 | z(:) > 11000)
    error('Altitude must be between 0 and 11000 m.');
end

%% Calculate Temperature
T = T0 - L.*z;

%% Calculate Pressure
P = P0.*(T./T0).^(g/(R*L));

%% Calculate Density
rho = P./(R.*T);

end