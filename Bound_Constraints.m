function [lb, ub] = Bound_Constraints(r)
% This function defines the lower and upper bounds for the variables in r.
% Inputs:
%   r = array of inner and outer radii (or variables)
% Outputs:
%   lb = lower bound for each variable in r
%   ub = upper bound for each variable in r

N = length(r) / 2;  % Half the length

lb = zeros(length(r), 1);  % Initialize lower bounds
ub = zeros(length(r), 1);  % Initialize upper bounds

for i = 1:N
    % Assign lower bounds
    lb(i) = 0.01;                % Lower bound for inner radii
    lb(i + N) = 0.0125;          % Lower bound for outer radii

    % Assign upper bounds
    ub(i) = 0.0475;              % Upper bound for inner radii
    ub(i + N) = 0.05;            % Upper bound for outer radii
end

end