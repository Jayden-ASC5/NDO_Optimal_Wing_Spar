function mass = Calc_Mass(r, d, L, Nelem)
%   This function calculates the mass of the wing spar
%   Inputs:
%   r = inner radius from 1 to Nelem +1 and outer radius from Nelem + 2 to
%   2 * Nelem + 2 
%   Nelem = Number of segments 
%   d = density of the spar in kg/m^3
%   L = total length of the spar

% Outputs:
%   mass = mass of the spar in kg

dx = L / Nelem;  % length of each segment
mass = 0;        % initialize mass

for n = 1:Nelem
    % Inner and outer radii for the current segment
    r_in1 = r(n);            % inner radius at the start of segment
    r_in2 = r(n + 1);        % inner radius at the end of segment
    r_out1 = r(n + Nelem + 1);   % outer radius at the start of segment
    r_out2 = r(n + Nelem + 2); % outer radius at the end of segment
    
    % Volume of the inner truncated cone
    In_trunc_cone = (pi * dx / 3) * (r_in1^2 + r_in1 * r_in2 + r_in2^2);
    
    % Volume of the outer truncated cone
    Out_trunc_cone = (pi * dx / 3) * (r_out1^2 + r_out1 * r_out2 + r_out2^2);
    
    % Hollow section volume (outer - inner)
    Hollow_Trunc = Out_trunc_cone - In_trunc_cone;
    
    % Mass of the current segment
    mass = mass + (d * Hollow_Trunc);
end
end
