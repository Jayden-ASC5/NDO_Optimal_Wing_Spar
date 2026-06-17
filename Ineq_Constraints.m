function [Aineq, bineq] = Ineq_Constraints(~, Nelem)
% This function produces the inequality constraint matrices for the optimization problem.
% Constraints enforce that the outer radius must be larger than the inner radius 
% by a minimum thickness.
% Inputs:
%   Nelem = Number of segments
% Outputs:
%   Aineq = Inequality constraint matrix
%   bineq = Inequality constraint vector

%% Initialize Aineq and bineq 
Aineq = zeros((Nelem + 1), 2 * (Nelem + 1));  % Inequality matrix
bineq = ones((Nelem + 1), 1) * -0.0025;       % Thickness constraint: minimum of 0.0025

%% Filling in Aineq
for i = 1:Nelem + 1
    % Enforcing thickness constraints: outer radius - inner radius >= 0.0025
    Aineq(i, i) = 1;                            % Inner radius coefficient
    Aineq(i, i + Nelem + 1) = -1;               % Outer radius coefficient
end

end
