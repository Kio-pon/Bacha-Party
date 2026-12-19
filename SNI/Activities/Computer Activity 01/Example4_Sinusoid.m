%% Example 4: Amplitude and phase of a 50 Hz voltage (linear in the parameters)
clc; clear; close all
rng(1);                                   % reproducible noise

fs = 5000;  f0 = 50;                       % sampling rate and grid frequency (Hz)
t  = (0:199)'/fs;                          % 200 samples = 2 cycles
v  = 325*cos(2*pi*f0*t + 0.6) + 5 + 10*randn(size(t));   % true: A=325, phi=0.6, dc=5

% A*cos(wt+phi) = (A cos phi) cos(wt) - (A sin phi) sin(wt): linear in two unknowns
H = [cos(2*pi*f0*t) sin(2*pi*f0*t) ones(size(t))];
w = H \ v;                                 % w = [A cos(phi); -A sin(phi); dc]
A   = hypot(w(1), w(2));
phi = atan2(-w(2), w(1));
dc  = w(3);
fprintf('A = %.2f V, phi = %.4f rad, dc = %.2f V\n', A, phi, dc);

vhat = H*w;
RMSE = sqrt(mean((v - vhat).^2));
fprintf('RMSE of the residual = %.2f V (noise std is 10 V)\n', RMSE);

figure;
plot(1000*t, v, '.', 1000*t, vhat, '-', 'LineWidth', 1.2); grid on
xlabel('$t$ (ms)','Interpreter','latex'); ylabel('$v$ (V)','Interpreter','latex'); legend('samples', 'fitted sinusoid');
