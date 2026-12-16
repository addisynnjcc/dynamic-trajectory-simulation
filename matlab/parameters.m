function p = parameters()
% All dimensional quantities are in SI units.

%% Physical Properties
p.mass = 0.20;                 % kg
p.diameter = 0.05;             % m
p.area = pi*p.diameter^2/4;    % m^2
p.Cd = 0.47;                   % Dimensionless

%% Initial Conditions
p.v0 = 25;                     % m/s
p.elevation = 40;              % deg
p.azimuth = 20;                % deg
p.r0 = [0; 0; 0];              % m

%% Environmental Parameters
p.g = 9.80665;                 % m/s^2
p.rho0 = 1.225;                % kg/m^3
p.wind = [0; 0; 0];            % m/s

end