function [noncon] = Nonlinear_Constraints(r)
% This function produces the nonlinear constraint vector and the Jacobian of the nonlinear constraints
% using the complex-step derivative approximation.
% Inputs:
%   r = array of inner and outer radii, or any variable vector the constraints depend on
% Outputs:
%   noncon = Nonlinear constraint vector
%   J = Jacobian matrix of the constraints

%% Constants
L = 7.5;
Nelem = (length(r) / 2) - 1;  % Half the length
E = 70 * 10^9; %Young's Modulus
U = 600 * 10^6; %Ultimate strength
q = linspace(1635, 0, Nelem+1);
force = q.';
zmax = r(Nelem+2:2*(Nelem+1));

%% Calculating the Stress at each node
Inertia = Iyy(r, Nelem);
[u] = CalcBeamDisplacement(L, E, Inertia, force, Nelem);
[sigma] = CalcBeamStress(L, E, zmax, u, Nelem);

%% Constraints
noncon = zeros((Nelem + 1),1);

for i = 1:Nelem + 1
    % Stress contraints
    noncon(i) = (sigma(i)/U) - 1;
end

end