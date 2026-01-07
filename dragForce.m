function [D] = dragForce(rho, v, S, CD)
% Calculation of Drag Force
D = 0.5* rho .*v.^2.*S.*CD;
end