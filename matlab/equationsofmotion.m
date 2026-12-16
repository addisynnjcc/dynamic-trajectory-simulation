function dsdt = equationsofmotion(t, s, p)
% Baseline gravity-only equations of motion

%% Extract Velocity
v = s(4:6);

%% Calculate Acceleration
a = [0; 0; -p.g];

%% Assemble State Derivative
dsdt = [v; a];

end