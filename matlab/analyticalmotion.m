function s = analyticalmotion(t, s0, p)
% Constant gravitational acceleration

%% Extract Initial Conditions
r0 = s0(1:3);
v0 = s0(4:6);

%% Define Acceleration
a = [0; 0; -p.g];

%% Calculate Analytical State
r = r0 + v0*t + 0.5*a*t^2;
v = v0 + a*t;

%% Assemble State Vector
s = [r; v];

end