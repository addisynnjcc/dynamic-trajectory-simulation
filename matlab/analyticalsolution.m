function y = analyticalsolution(t, y0)
% DTS-01: Analytical reference solution
% Exponential-decay verification case

y = y0 .* exp(-t);

end