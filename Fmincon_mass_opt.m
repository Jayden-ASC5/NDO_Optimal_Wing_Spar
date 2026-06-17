%% Constants
L = 7.5;           % Length of the spar
g = 9.81;          % Gravitational acceleration 
d = 1600;          % Density of the material in kg/m^3
Nelem = 60;        % Number of elements
E = 70 * 10^9;     % Young's Modulus
U = 600 * 10^6;    % Ultimate strength
q = linspace(1635, 0, Nelem+1); % Distributed load

%% Function to minimize
mass = @(r) Mass_with_Grad(r, d, L, Nelem);

x = (0:L/Nelem:L).';   % Define x values as a column vector
nvar = 2 * (Nelem + 1); % Number of design variables (inner and outer radii)

%% Initial guess for the optimization
r0 = ones(nvar, 1) * 0.01;  % Initial guess for radii

%% Constraints
nonlincon = @(r) noncon(r);   % Define the nonlinear constraint function
[Aineq, bineq] = Ineq_Constraints([], Nelem);  % Define inequality constraints
[lb, ub] = Bound_Constraints(r0);  % Define the lower and upper bounds

%% Optimization
% Set optimization options for fmincon
options = optimoptions(@fmincon, 'Algorithm', 'sqp', ...
    'SpecifyObjectiveGradient', true, 'SpecifyConstraintGradient', true, ...
    'Display', 'iter', 'Diagnostics', 'on');

% Call fmincon to minimize the mass
[r_opt, fval] = fmincon(mass, r0, Aineq, bineq, [], [], lb, ub, nonlincon, options);

% 'r_opt' will be the optimized design variables (radii)
% 'fval' will be the minimized mass

%% Displaying Results
x = linspace(0, L, Nelem+1);  % Generate the positions along the beam length

% Extract inner and outer radii from r_opt
r_inner = r_opt(1:Nelem+1);
r_outer = r_opt(Nelem+2:end);

% Plotting the radii
figure(1);
plot(x, r_inner, '-', 'LineWidth', 2, 'DisplayName', 'Inner Radius');
hold on;
plot(x, r_outer, '-', 'LineWidth', 2, 'DisplayName', 'Outer Radius');
xlabel('Length along the Spar (m)');
ylabel('Radius (m)');
title('Optimized Inner and Outer Radii Along the Spar');
legend('show');
grid on;
hold off;

% Calculate the moment of inertia using the optimized radii
Inertia = Iyy(r_opt, Nelem);  % Call your Iyy function to get the moment of inertia

% Plotting the moment of inertia
figure(2);
plot(x(1:end), Inertia, '--', 'LineWidth', 2, 'DisplayName', 'Moment of Inertia');
xlabel('Length along the Spar (m)');
ylabel('Moment of Inertia (m^4)');
title('Moment of Inertia Along the Spar');
legend('show');
grid on;

% Assuming your Mass_with_Grad function returns the total mass
total_mass = Mass_with_Grad(r_opt, d, L, Nelem);  % Total mass from optimization
disp(['Total Optimized Mass: ', num2str(total_mass), ' kg']);


zmax = r_opt(Nelem+2:2*(Nelem+1));
Inertia = Iyy(r_opt, Nelem);
[u] = CalcBeamDisplacement(L, E, Inertia, q, Nelem);
[sigma] = CalcBeamStress(L, E, zmax, u, Nelem);

figure(3);
plot(x,sigma,'LineWidth', 2)
xlabel('Length along the Spar (m)');
ylabel('Stress along the Spar (Pa)');
title('Stress Along the Spar');
grid on;

figure(4);
plot(x,q,'LineWidth', 2)
xlabel('Length along the Spar (m)');
ylabel('Force along the Spar');
title('Distributed Load Along the Spar');
grid on;
