%% Example 1: Calibrating a Pt100 temperature sensor with a straight line
clc; clear; close all

% Data: x = temperature (target), y = resistance (observation)
T = [0 10 20 30 40 50 60 70 80 90 100]';                   % deg C
R = [99.90 103.88 107.47 111.72 115.48 119.21 ...
     123.06 126.99 130.77 134.62 138.59]';                 % ohm
n = numel(R);

% Route 1: sample statistics (Section 3 of the notes)
a = (mean(T.*R) - mean(T)*mean(R)) / (mean(R.^2) - mean(R)^2);
b = mean(T) - a*mean(R);

% Route 2: the matrix H and the backslash operator (Section 4)
H = [R ones(n,1)];
w = H \ T;                       % w = [a; b]

% Route 3: built-in check
c = polyfit(R, T, 1);            % returns [a b]
fprintf('Route 1: a = %.4f, b = %.4f\n', a, b);
fprintf('Route 2: a = %.4f, b = %.4f\n', w(1), w(2));
fprintf('Route 3: a = %.4f, b = %.4f\n', c(1), c(2));

% How good is the fit?
That = H*w;                      % estimates
e    = T - That;                 % residuals (errors)
MSE  = mean(e.^2);
RMSE = sqrt(MSE);
R2   = 1 - sum(e.^2)/sum((T - mean(T)).^2);
fprintf('RMSE = %.3f deg C,  R^2 = %.5f\n', RMSE, R2);

% Use the estimator on a new reading
Rnew = 125;
Tnew = [Rnew 1]*w;
fprintf('R = %.1f ohm  ->  T = %.2f deg C\n', Rnew, Tnew);

% Plots: data with the fitted line, and the residuals
figure;
subplot(2,1,1);
plot(R, T, 'o', R, That, '-', 'LineWidth', 1.2); grid on
xlabel('Resistance R (\Omega)'); ylabel('Temperature T (^\circC)');
legend('data', 'fitted line', 'Location', 'northwest');
subplot(2,1,2);
stem(R, e, 'filled'); grid on
xlabel('Resistance R (\Omega)'); ylabel('Residual (^\circC)');
