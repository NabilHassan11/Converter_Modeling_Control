%% Flyback Converter Specifications

% Input and output
Vin = 24;
Vin_min = 18;
Vin_max = 30;

Vo = 48;
Io = 100/48;
Po = 100;


% Transformer

% Switching
n = 2;
fs = 100e3;
Ts = 1/fs;

% Duty cycle
D = Vo/(Vo + n*Vin);
Dp = 1-D;

% Power stage (Calculated According to Design)
L = 360e-6; 
C = 100e-6;
R = Vo/Io;
I = n*Io/Dp;
% MOSFET
Ron = 50e-3;

% Canonical model parameters
Le = L*n^2/Dp^2;
Re = D*Ron*n^2/Dp^2;

% Display
fprintf('Duty cycle: %.4f\n',D);
fprintf('Load resistance: %.2f Ohm\n',R);
fprintf('Effective inductance: %.2f uH\n',Le*1e6);
fprintf('Effective resistance: %.4f Ohm\n',Re);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

wn = sqrt((1+Re/R)/(Le*C));   % Natural frequency
Q = sqrt((Le*C*(1+Re/R))/((Le/R) + Re*C));   % Quality Factor
zeta = 1/(2*Q);
wz = inf;

fprintf('Natural frequency w_n: %.2f rad/sec\n',wn);
fprintf('Quality Factor Q: %.4f\n',Q);
fprintf('damping ratio zeta: %.4f\n',zeta);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%--------------- System Transfer Functions -------------%

denom = [Le*C (Le/R)+Re*C (1+Re/R)];
a1 = -(n*I*L)/(Dp^2);
a2 = (n/Dp)*(Vin - I*Ron + Vo/n - (I*D*Ron)/Dp);

b = n*(D/Dp);

G_vd = tf([a1 a2],denom)
G_vg = tf([b],denom)
Z_out = tf([Le Re],denom)

%--------------- Bode Plots -------------%

% figure;
% bode(G_vd);
% grid on;
% title('Duty-to-Output Transfer Function');
% 
% figure;
% bode(G_vg);
% grid on;
% title('Input-to-Output Transfer Function');
% 
% figure;
% bode(Z_out);
% grid on;
% title('Output Impedance');

%--------------- Controller Design -------------%

 H_s = 1/10; % Sensor Transfer function

 G_m = 1/5;  % PWM Generator transfer function

 G_uc = G_vd*G_m*H_s*1;  % Uncompensated loop Gain or open-loop transfer function

sisotool(G_uc)