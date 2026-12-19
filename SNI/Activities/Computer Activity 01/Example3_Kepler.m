%% Example 3: Kepler's third law from planetary data (log-log transformation)
clc; clear; close all

planet = {'Mercury','Venus','Earth','Mars','Jupiter','Saturn','Uranus','Neptune'};
a = [0.387 0.723 1.000 1.524 5.203 9.537 19.19 30.07]';            % orbit size (AU)
T = [0.2408 0.6152 1.0000 1.8808 11.862 29.457 84.01 164.8]';      % period (years)

% Model: T = alpha*a^beta  ->  log(T) = beta*log(a) + log(alpha)
H = [log(a) ones(size(a))];
w = H \ log(T);
beta  = w(1);
alpha = exp(w(2));
fprintf('beta = %.4f (Kepler: 1.5), alpha = %.4f\n', beta, alpha);

% Predict the period of the dwarf planet Ceres (a = 2.77 AU)
Tceres = alpha*2.77^beta;
fprintf('Predicted period of Ceres: %.2f years (observed: 4.60)\n', Tceres);

% Relative errors of the fit, in percent
relerr = 100*(T - alpha*a.^beta)./T;
for k = 1:numel(a)
    fprintf('%-8s  %7.3f %%\n', planet{k}, relerr(k));
end

aa = logspace(log10(0.3), log10(40), 100)';
figure;
loglog(a, T, 'o', aa, alpha*aa.^beta, '-', 'LineWidth', 1.2); grid on
xlabel('$a$ (AU)','Interpreter','latex'); ylabel('$T$ (years)','Interpreter','latex'); title('A power law is a straight line on log-log axes');
