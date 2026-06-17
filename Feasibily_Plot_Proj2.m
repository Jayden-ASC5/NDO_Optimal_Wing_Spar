% First_Ord_Opt = [1.571e+01 1.104e+01 6.992e+00 8.858e+00 8.629e+00 ...
%                  1.867e+01 4.649e+00 4.909e-01 8.333e-03 3.713e-06];
% Feas = [2.720e+01 1.181e+01 4.998e+00 1.987e+00 6.819e-01 1.563e-01 ...
%         2.037e-02 4.458e-04 2.197e-07 2.768e-12];
% Iter = (0:1:9);

First_Ord_Opt = [1.257e+02, 1.256e+02, 1.256e+02, 1.256e+02, 1.256e+02, ...
                          1.256e+02, 1.241e+02, 5.281e+01, 2.253e+01, 1.972e+00, ...
                          1.337e-01, 2.403e-03, 7.508e-07];
Feas = [0.000e+00, 0.000e+00, 0.000e+00, 0.000e+00, 0.000e+00, ...
               0.000e+00, 1.235e+00, 6.432e-01, 1.481e-01, 1.268e-02, ...
               1.030e-04, 5.813e-09, 4.770e-18];
Iter = (0:1:13);

figure;
semilogy(Iter, Feas)
hold on 
semilogy(Iter, First_Ord_Opt)
xlabel('Number of Iterations');
ylabel('1st Order Optimality and Feasibility');
title('Optimization Convergence/History Plot');
legend('Feasibility', '1st Order Optimality')
