%% S&I Activity 06: MMSE, bias^2 and variance of polynomial estimators
clear; clc; close all;
rng(0);

k      = 12;          % chosen in part (c): 10 < k < 15
orders = 1:2:15;      % odd orders suffice, g(y) is odd
L      = 500;         % number of chunks
Ntest  = 50000;       % test set, never used for fitting

%% Step 2: test set and MMSE of the optimal estimator g(y)
[x_test, y_test] = sample_xy(Ntest, k);
xhat_opt = g_opt(y_test, k);
MMSE = mean((x_test - xhat_opt).^2);

%% Steps 3 to 7 with N_l = 120
R120 = bias_variance(120, L, k, orders, x_test, y_test, xhat_opt, MMSE);
print_table(R120, 120);
plot_results(R120, 120, k);

%% Question (iv): repeat with N_l = 40, L = 500
R40 = bias_variance(40, L, k, orders, x_test, y_test, xhat_opt, MMSE);
print_table(R40, 40);
plot_results(R40, 40, k);

%% ---------------- local functions ----------------
function [X, Y] = sample_xy(N, k)
% Step 1: N samples from f_XY using the inverse conditional CDF, eq. (5)
    Y = 2*rand(N,1) - 1;                   % Y ~ U(-1,1)
    U = rand(N,1);                         % U ~ U(0,1)
    s = k*abs(Y);                          % work with |s|, negate later
    X = 1 + log(U + (1-U).*exp(-2*s))./s;  % eq. (5), stable for s > 0
    small = s < 1e-8;                      % s ~ 0: X ~ 2U - 1
    X(small) = 2*U(small) - 1;
    neg = Y < 0;                           % s < 0: generate for |s|, negate
    X(neg) = -X(neg);
end

function xhat = g_opt(y, k)
% Optimal MSE estimator, eq. (3)
    xhat = coth(k*y) - 1./(k*y);
    xhat(y == 0) = 0;                      % limit as y -> 0
end

function R = bias_variance(Nl, L, k, orders, x_test, y_test, xhat_opt, MMSE)
% Steps 3 to 5
    [x_pool, y_pool] = sample_xy(Nl*L, k);
    Xc = reshape(x_pool, Nl, L);           % column l holds chunk l
    Yc = reshape(y_pool, Nl, L);
    Ntest = numel(x_test);
    nP = numel(orders);
    R.p = orders(:);
    R.MMSE  = MMSE*ones(nP,1);
    R.bias2 = zeros(nP,1);
    R.var   = zeros(nP,1);
    R.mse   = zeros(nP,1);
    for i = 1:nP
        p  = orders(i);
        XH = zeros(Ntest, L);              % column l = predictions of model l
        for l = 1:L
            [P, S, mu] = polyfit(Yc(:,l), Xc(:,l), p);
            XH(:,l) = polyval(P, y_test, S, mu);
        end
        xmean = mean(XH, 2);               % approx E_D[c_D(y_n)]
        R.mse(i)   = mean((x_test - XH).^2, 'all');
        R.bias2(i) = mean((xhat_opt - xmean).^2);   % against g(y_n), not x_n
        R.var(i)   = mean((XH - xmean).^2, 'all');
    end
    R.sum = R.MMSE + R.bias2 + R.var;
end

function print_table(R, Nl)
% Step 6
    fprintf('\nN_l = %d\n', Nl);
    fprintf('%8s %12s %12s %12s %12s %12s\n', 'Order p', 'MMSE', 'bias2', ...
            'variance', 'sum', 'mse');
    for i = 1:numel(R.p)
        fprintf('%8d %12.5f %12.5f %12.5f %12.5f %12.5f\n', R.p(i), R.MMSE(i), ...
                R.bias2(i), R.var(i), R.sum(i), R.mse(i));
    end
    [~, ib] = min(R.mse);
    fprintf('Smallest mse at p = %d\n', R.p(ib));
end

function plot_results(R, Nl, k)
% Step 7
    figure;
    semilogy(R.p, R.bias2, 'o-', 'LineWidth', 1.5); hold on;
    semilogy(R.p, R.var,   's-', 'LineWidth', 1.5);
    semilogy(R.p, R.mse,   'd-', 'LineWidth', 1.5);
    yline(R.MMSE(1), '--k', 'MMSE', 'LineWidth', 1.2);
    grid on; xticks(R.p);
    xlabel('Polynomial order p'); ylabel('Error');
    legend('bias^2', 'variance', 'mse', 'MMSE', 'Location', 'best');
    title(sprintf('k = %g, N_\\ell = %d, L = 500', k, Nl));
end
