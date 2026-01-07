m = 0.9;
W = m*9.81;
S = 0.18;
AR = 9;
e = 0.8;
CD0 = 0.035;
CLmax = 1.2;

% Atmosphere 
[rho,~,~] = ISA(0);

% Stall speed 1
v_stall1 = stallSpeed(W,S,CLmax,rho);

% Speed range
v = linspace(6,25,300);

% Power required
P = powerRequired(v,W,S,rho,CD0,AR,e);

% Wing Loading Range 
WS = linspace(30,120,100);

% Stall speed 2
v_stall2 = wingLoadingSweep(WS,CLmax,rho);

% Plot
subplot(1,2,1)
plot(v,P,'LineWidth',3)
xlabel('Velocity (m/s)')
ylabel('Power Required (W)')
title('Aircraft Power Required Curve')
grid on
fprintf('Stall Speed = %.3f m/s \n',v_stall1)
subplot(1,2,2)
plot(WS, v_stall2, 'LineWidth', 3)
xlabel('Wing Loading (N/m^2)')
ylabel('Stall Speed (m/s)')
title('Wing Loading Trade')
grid on
