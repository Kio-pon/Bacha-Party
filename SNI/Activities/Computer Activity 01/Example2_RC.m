%% Example 2: Time constant of an RC discharge (semi-log transformation)
clc; clear; close all

t = (0:0.5:6)';                                            % time (ms)
v = [9.991 7.961 6.373 5.130 4.000 3.264 2.508 ...
     2.044 1.576 1.347 1.064 0.866 0.619]';                % voltage (V)

% Model: v = V0*exp(-t/tau)  ->  log(v) = log(V0) - (1/tau)*t
z = log(v);                      % transformed target
H = [t ones(size(t))];           % columns t and 1
w = H \ z;                       % w = [-1/tau; log(V0)]
tau = -1/w(1);
V0  = exp(w(2));
fprintf('Log-linear fit: V0 = %.3f V, tau = %.3f ms\n', V0, tau);

% Error measured in volts (the original units)
vhat = V0*exp(-t/tau);
RMSE_log = sqrt(mean((v - vhat).^2));

% Optional: direct nonlinear fit, started from the log-linear answer
J = @(p) sum((v - p(1)*exp(-t/p(2))).^2);    % p = [V0 tau]
p = fminsearch(J, [V0 tau]);
RMSE_nl = sqrt(J(p)/numel(v));
fprintf('Direct fit:     V0 = %.3f V, tau = %.3f ms\n', p(1), p(2));
fprintf('RMSE (V): log-linear %.4f, direct %.4f\n', RMSE_log, RMSE_nl);

% Plots: original axes and semi-log axes
tt = linspace(0, 6, 200)';
figure;
subplot(1,2,1);
plot(t, v, 'o', tt, V0*exp(-tt/tau), '-', 'LineWidth', 1.2); grid on
xlabel('t (ms)'); ylabel('$\nu(V)$','Interpreter','latex'); title('Linear axes');
subplot(1,2,2);
semilogy(t, v, 'o', tt, V0*exp(-tt/tau), '-', 'LineWidth', 1.2); grid on
xlabel('t (ms)'); ylabel('$\log\nu (V)$','Interpreter','latex'); title('Semi-log axes: a straight line');
