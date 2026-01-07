function [CL] = liftCoefficient(W,rho,v,S)
% Calculation of lift coefficient
CL = W./(0.5*rho.*v.^2.*S);
end