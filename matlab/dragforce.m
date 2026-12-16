function Fd = dragforce(rho, Cd, A, V)
% Scalar drag magnitude for wind-tunnel verification
% All dimensional quantities are in SI units.

Fd = 0.5 .* rho .* Cd .* A .* V.^2;

end