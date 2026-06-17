function [cineq,Jineq] = Constraints_and_Jacobians(r)
L = 7.5;
Nelem = 20;
E = 70 * 10^9; %Young's Modulus
U = 600 * 10^6; %Ultimate strength
force = (1635:L/Nelem:0);

zmax = r(Nelem+2:2*Nelem+1);

Inertia = Iyy(r, Nelem);
[u] = CalcBeamDisplacement(L, E, Inertia, force, Nelem);
[sigma] = CalcBeamStress(L, E, zmax, u, Nelem);

%% Constraints
cineq = zeros(6*(Nelem + 1),1);
Jineq = zeros(6*(Nelem + 1),1);

for i = 1:Nelem + 1
    % r_out constraints
    cineq(i) = r(i + Nelem + 1) - 0.05;
    cineq(i + Nelem + 1) = 0.0125 - r(i + Nelem + 1);
    % r_in constraints
    cineq(i + 2*(Nelem + 1)) = r(i) - 0.0475;
    cineq(i + 3*(Nelem + 1)) = 0.01 - r(i);
    % thickness constraints
    cineq(i + 4*(Nelem + 1)) = 0.0025 - r(i + Nelem + 1) + r(i);
    % Stress contraints
    cineq(i + 5*(Nelem + 1)) = (sigma(i)/U) - 1;
end

Jineq = Jac_Calc_Constraint()
end