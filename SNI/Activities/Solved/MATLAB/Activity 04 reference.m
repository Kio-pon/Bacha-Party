%% Activity 04 - Estimating Parameters of the Gamma Distribution (reference)
% Compares three estimators of (alpha, lambda):
%   MoM  - Method of Moments (closed form)
%   ML   - Maximum Likelihood, alpha by Newton-Raphson
%   MLcf - closed-form ML from the generalized gamma (gamma = 1)
% Note: gamrnd takes SCALE, so we pass 1/lambda.
clear; clc;

params = [0.50 1.00;          % set 1: alpha, lambda
          1.00 0.50];         % set 2
ns = [1000 5000 22000 100000 500000];
T  = 50;
vn = {'n','MoM_mean','MoM_std','ML_mean','ML_std','MLcf_mean','MLcf_std'};

%% ---- Single run, n = 1000 (sections 2.1 - 2.5) ----
for p = 1:size(params,1)
    a_true = params(p,1); b_true = params(p,2);
    x = gamrnd(a_true, 1/b_true, 1000, 1);

    [a1, b1] = mom_est(x);
    [a2, b2] = ml_est(x, a1);      % MoM alpha is the Newton starting guess
    [a3, b3] = mlcf_est(x);

    fprintf('\n=== Single run: alpha = %.2f, lambda = %.2f, n = 1000 ===\n', a_true, b_true);
    fprintf('          alpha     lambda\n');
    fprintf('MoM    %8.4f   %8.4f\n', a1, b1);
    fprintf('ML     %8.4f   %8.4f\n', a2, b2);
    fprintf('MLcf   %8.4f   %8.4f\n', a3, b3);
end

%% ---- 50 trials x 5 sample sizes (sections 2.6 - 2.8) ----
for p = 1:size(params,1)
    a_true = params(p,1); b_true = params(p,2);

    A = zeros(numel(ns), T, 3);    % alpha estimates, 3rd dim = MoM, ML, MLcf
    B = zeros(numel(ns), T, 3);    % lambda estimates

    for i = 1:numel(ns)
        for t = 1:T
            x = gamrnd(a_true, 1/b_true, ns(i), 1);
            [A(i,t,1), B(i,t,1)] = mom_est(x);
            [A(i,t,2), B(i,t,2)] = ml_est(x, A(i,t,1));
            [A(i,t,3), B(i,t,3)] = mlcf_est(x);
        end
        fprintf('set %d, n = %d done\n', p, ns(i));
    end

    aM = squeeze(mean(A,2));  aS = squeeze(std(A,0,2));
    bM = squeeze(mean(B,2));  bS = squeeze(std(B,0,2));

    fprintf('\n===== Set %d: alpha = %.2f, lambda = %.2f =====\n', p, a_true, b_true);
    Table1_alpha  = table(ns', aM(:,1), aS(:,1), aM(:,2), aS(:,2), aM(:,3), aS(:,3), 'VariableNames', vn)
    Table2_lambda = table(ns', bM(:,1), bS(:,1), bM(:,2), bS(:,2), bM(:,3), bS(:,3), 'VariableNames', vn)
end

%% ---- Estimators ----
function [a, b] = mom_est(x)
% mean = a/b, var = a/b^2  ->  b = m/v, a = m^2/v
m = mean(x);
v = var(x);
b = m / v;
a = m * m / v;
end

function [a, b] = ml_est(x, a0)
% Solve log(a) - psi(a) = s by Newton-Raphson, then b = a / mean(x).
% s = log(mean(x)) - mean(log(x)). The handout's C has the opposite sign.
s = log(mean(x)) - mean(log(x));
a = a0;
for k = 1:100
    g  = log(a) - psi(a) - s;
    gp = 1/a - psi(1, a);          % psi(1,.) is trigamma
    a_new = a - g/gp;
    if abs(a_new - a) < 1e-12
        a = a_new;
        break
    end
    a = a_new;
end
b = a / mean(x);
end

function [a, b] = mlcf_est(x)
% alpha = n*S1 / (n*S3 - S1*S2),  lambda = n^2 / (n*S3 - S1*S2)
n  = numel(x);
S1 = sum(x);
S2 = sum(log(x));
S3 = sum(x .* log(x));
D  = n*S3 - S1*S2;
a  = n*S1 / D;
b  = n*n  / D;
end
