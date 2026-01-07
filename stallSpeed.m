function [v_stall] = stallSpeed(W,S,CLmax,rho)
% This function is used to calculate the stall speed.
v_stall = sqrt((2*W)/(rho*S*CLmax));
end