%% Stoppie stabilisation - parameters, initial conditions and controller settings
% Run this script before opening or simulating the Simulink models in ../models.
% Values follow the final report (report/final_report.pdf, Sections 3-6).

%% Model parameters (report Section 3.1)
m   = 250;      % Mass of motorcycle + rider (kg)
C_D = 0.7;      % Aerodynamic drag coefficient
C_l = 0.05;     % Lift coefficient
C_p = 0.2;      % Pitch coefficient
p   = 1.5;      % Horizontal distance between front and rear tyres (m)
b   = 0.6;      % Horizontal distance between CoG and front tyre (m)
r   = 1;        % Distance between CoG and front contact point D (m)
rho = 1.2;      % Air density (kg/m^3)
A_f = 0.6;      % Frontal area (m^2)
g   = 9.81;     % Gravitational acceleration (m/s^2)

I = m * r^2;    % Mass moment of inertia about the front contact point (kg*m^2)

%% Initial conditions (report Section 3.2)
% For reference only: the models set these directly in their Integrator blocks
% (theta: acos(0.6), x_D_dot: -4).
theta_0     = acos(b/r);  % Initial angle between point D and the CoG (rad)
theta_dot_0 = 0;          % Initial angular velocity of the CoG (rad/s)
x_D_0       = 0;          % Initial horizontal position of point D (m)
x_D_dot_0   = -4;         % Initial horizontal velocity of point D (m/s), about -15 km/h
theta_ref   = pi/2;       % Desired final angle of the CoG (rad), step reference

%% Actuator limit (report Section 3.3)
F_max = 3000;   % Maximum magnitude of the front-wheel force (N), PID output saturation

%% Controller design (report Sections 4-6)
% Specifications: overshoot <= 20 %, 2 % settling time <= 4 s, zero steady-state error
OS_max = 0.20;
Ts_max = 4;

% Root-locus PID (K = 1900), used in models/stoppie_pid_root_locus.slx
pid_rl.P = 8151;
pid_rl.I = 3600;
pid_rl.D = 1900;
pid_rl.N = 100;     % derivative filter coefficient

% PID tuned with the PID Tuner App, used in models/stoppie_pid_tuner.slx
pid_tuner.P = 25979.6839710629;
pid_tuner.I = 22281.9743897963;
pid_tuner.D = 5219.72519137502;
pid_tuner.N = 14.2613108292088;

fprintf('Stoppie parameters loaded: m = %.0f kg, theta_0 = %.3f rad, theta_ref = %.3f rad\n', ...
        m, theta_0, theta_ref);
