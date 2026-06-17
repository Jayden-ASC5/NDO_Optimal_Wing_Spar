% Constants
L = 7.5;           % Length of the spar
g = 9.81;          % Gravitational acceleration 
d = 1600;          % Density of the material in kg/m^3
E = 70 * 10^9;     % Young's Modulus in Pa
U = 600 * 10^6;    % Ultimate strength in Pa

% Fixed inner and outer radii
r_inner_fixed = 0.02;  % Static inner radius in meters
r_outer_fixed = 0.04;  % Static outer radius in meters

% Nelem values to test
Nelem_values = [5, 10, 20, 40, 60, 80, 100, 120, 140, 160, 180, 200]; 
stress_tip = zeros(length(Nelem_values), 1);  % initiate stress storage
norm_stress = zeros(length(Nelem_values), 1);  % initiate stress storage

% Loop through different element numbers for convergence study
for i = 1:length(Nelem_values)
    Nelem = Nelem_values(i);   % Current number of elements
    x = linspace(0, L, Nelem+1);  % Positions along the beam length
    
    % Distributed load
    q = linspace(1635, 0, Nelem+1);

    % Set static design radii for inner and outer sections
    r_static = [ones(Nelem+1, 1) * r_inner_fixed; ones(Nelem+1, 1) * r_outer_fixed];
    
    % Calculate the moment of inertia using the static radii
    Inertia = Iyy(r_static, Nelem);

    % Calculate beam displacement
    zmax = r_static(Nelem+2:2*(Nelem+1));  % Outer radii
    [u] = CalcBeamDisplacement(L, E, Inertia, q, Nelem);

    % Calculate stress at the spar tip
    [sigma] = CalcBeamStress(L, E, zmax, u, Nelem);
    
    % Store the tip stress for the current number of elements
    stress_tip(i) = sigma(end);  % Tip stress (last element)
    norm_stress(i) = stress_tip(i)/U;
    % Display progress
    disp(['Nelem: ', num2str(Nelem), ' - Stress at Tip: ', num2str(sigma(end)), ' Pa']);
end

% Plot convergence of stress at the tip
figure;
plot(Nelem_values, norm_stress, '-o', 'LineWidth', 2);
xlabel('Number of Elements (Nelem)');
ylabel('Normalized Stress at Tip');
title('Convergence of Stress at Wing Spar Tip');
grid on;

