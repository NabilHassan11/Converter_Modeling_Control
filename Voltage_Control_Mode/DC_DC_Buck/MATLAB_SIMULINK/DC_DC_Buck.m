clear
clc

%% DC-DC Buck converter Parameters 

Vdc = 48;
Vout = 12;
Iout = 2;
fs = 100e3;          % Switching frequency
D = Vout / Vdc;
R = Vout / Iout;
L = 0.5e-3;
C = 0.5e-6;
wn = 1/sqrt(L*C);   % Natural frequency
Q = R * sqrt(C/L);   % Quality Factor
wz = inf;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%--------------- System Transfer Functions -------------%

G_vd =  tf([Vdc*wn^2],[1 wn/Q wn^2]);

G_vg =  tf([D],[1/(wn^2) 1/(wn*Q) 1]);

Z_out = tf([L 0],[L*C L/R 1]);

%--------------- Bode Plots -------------%

% figure(1)
% bodeplot(G_vg);
% title("Line to Output")
% hold on;
% 
% figure(2)
% bodeplot(G_vd);
% title("Control to Output")
% hold on;
% 
% figure(3)
% title("Output Impedance")
% bodeplot(Z_out);
% grid on;

%--------------- Controller Transfer Functions -------------%
 H_s = 1/10; % Sensor Transfer function

 G_m = 1/5;  % PWM Generator transfer function


 % T_s = G_vd*G_m*H_s*G_c*1 compensated loop gain
 G_uc = G_vd*G_m*H_s*1;  % Uncompensated loop Gain or open-loop transfer function

 sisotool(G_uc);