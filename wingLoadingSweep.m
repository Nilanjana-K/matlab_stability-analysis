function [v_stall] = wingLoadingSweep(WS,CLmax,rho)
% Wing loading vs Stall Speed
v_stall = sqrt((2 .* WS) ./ (rho * CLmax));
end