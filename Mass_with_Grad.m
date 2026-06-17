function [min_mass, grad] = Mass_with_Grad(r,d,L,Nelem)
    % This function calculates the mass of the wing spar
    % Inputs:
    %   r = inner radius from 1 to Nelem +1 and outer radius from Nelem + 2 to
    %   2 * Nelem + 1 
    %   Nelem = Number of segments 
    %   d = density of the spar in kg/m^3
    
    % Outputs:
    %   mass = mass of the spar in kg
    %   grad =  the gradient of the mass of the wing spar 
    %   obtained through the complex step method


    %% Calculate the Mass
    min_mass = Calc_Mass(r,d,L,Nelem);  % Function to minimize
    
    %% Compute gradient using complex-step approximation
    epsilon = 1e-20;  % Small complex-step size
    grad = zeros(length(r), 1);  % Initialize gradient with zeroes

    for i = 1:length(r)
        r_step = r;  % Copy the original coefficients
        r_step(i) = r_step(i) + 1i * epsilon;  % Perturb with complex step
        mass_step = Calc_Mass(r_step,d,L,Nelem);  % Recalculate flux

        % Approximate the derivative with the complex-step
        grad(i) = imag(mass_step) / epsilon;
        
    end
    
end


