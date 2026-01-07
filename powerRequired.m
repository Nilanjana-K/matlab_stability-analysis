function [P] = powerRequired(v,W,S,rho,CD0,AR,e)
% Power required vs speed
CL = liftCoefficient(W,rho,v,S);
CD = dragPolar(CL,CD0,AR,e);

D = 0.5*rho.*v.^2.*S.*CD;
P = D .* v;
end