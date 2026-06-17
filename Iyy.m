function Inertia = Iyy(r, Nelem)
% This function calculates the moment of inertia (Iyy) of a hollow circular
% cross-section for each segment.
% Inputs:
%   r = array of inner and outer radii, with length 2 * Nelem + 2
%       First Nelem + 1 values for inner radii, next Nelem + 1 for outer radii.
%   Nelem = Number of segments 
% Outputs:
%   Inertia = vector of moments of inertia for each segment

% Initialize the moment of inertia for each segment
Inertia = zeros(Nelem+1,1);

for n = 1:Nelem+1
    % Calculate moment of inertia for each segment
    r_in = r(n);              % inner radius
    r_out = r(n + Nelem + 1);  % outer radius
    Inertia(n) = (pi/4) * (r_out^4 - r_in^4);
end
end
