function [ceqin,ceq,J_trans,ceqgrad] = noncon(r)

[ceqin] = Nonlinear_Constraints(r);
J = Jac_Calc_Constraint(r);
J_trans = J.';
ceq = [];
ceqgrad = [];