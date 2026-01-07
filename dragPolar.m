function [CD] = dragPolar(CL, CD0, AR, e)
% Calculation of Drag Polar
k = 1/(pi*e*AR);
CD = CD0 + k.*CL.^2;
end