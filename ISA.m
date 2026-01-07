function [rho,T,P] = ISA(h)
% This function is used to find the pressure, temperature
%& density
T0 = 288.15;
P0 = 101325;
g = 9.81;
R = 287;
L = 0.0065;

T = T0 - L * h;
P = P0 * (T/T0)^(g/(R*L));
rho = P/(R*T);
end