function J = Jac_Calc_Constraint(r)
% This function calculates the Jacobian of the nonlinear constraints
% using the complex-step derivative approximation.
% Inputs:
%   r = array of inner and outer radii, or any variable vector the constraints depend on
% Outputs:
%   J = Jacobian matrix of the constraints
Nelem = (length(r) / 2) - 1;

epsilon = 1e-20;  % Small complex-step size
J = zeros((Nelem + 1),2*(Nelem + 1)); % Initialize the Jacobian matrix

for j = 1:2*(Nelem + 1)
    r_step = r;  % Copy the original coefficients
    r_step(j) = r_step(j) + 1i * epsilon;  % Perturb with complex step
    
    % Recalculate the nonlinear constraints with the perturbed r
    noncon_step = Nonlinear_Constraints(r_step);  

    % Approximate the derivative with the complex-step
    J(:,j) = imag(noncon_step) / epsilon;  % Take the imaginary part to compute derivative
end
end