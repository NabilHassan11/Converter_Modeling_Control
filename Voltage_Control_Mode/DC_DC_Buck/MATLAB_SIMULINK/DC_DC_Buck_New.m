clear
clc

%% DC-DC Buck converter Parameters 

Vdc = 48;
Vout = 12;
Iout = 2;
fs = 100e3;          % Switching frequency
D = Vout / Vdc;
R = Vout / Iout;
L = 2.25e-3;
C = 1.25e-6;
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
 % H_s = 1/10; % Sensor Transfer function
 % 
 % G_m = 1/5;  % PWM Generator transfer function
 % 
 % 
 % % T_s = G_vd*G_m*H_s*G_c*1 compensated loop gain
 % G_uc = G_vd*G_m*H_s*1;  % Uncompensated loop Gain or open-loop transfer function
 % 
 % sisotool(G_uc);

%--------------- Type III Compensator Analog  -------------%

A = 40000;
wz1 = 3e4;
wz2 = 2e4;
wp1 = 4e5;
wp2 = 8e5;

R1 = 1e3% assumption

C3 = wz1 / (A * wp2 * R1)
R3 = (wz2 * R1) / (wp1 - wz2)
C1 = (1 / (R1 * A)) - C3
R2 = 1 / (wz1 * C1)
C2 = 1/ (wz2 * (R1 + R3))


%--------------- Type III Compensator Analog  -------------%

wf = 2 * pi * 10000;
Lf = 1e-6
Cf = ((1/wf)^2) / Lf
rf = 50e-3


Zn = tf([R/(D^2)],[1]);
Zd = 1/(D^2) * tf([L*R*C L R],[R*C 1])

Zf = tf([rf*Lf*Cf Lf 0],[Lf*Cf rf*Cf 1])

figure(4)
bodeplot(Zf);
hold on 
bodeplot(Zn);
hold on 
bodeplot(Zd);
grid on;