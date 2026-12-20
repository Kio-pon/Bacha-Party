%% CE 362 / MATH 322 Statistics & Inferencing: Final Exam Function Template
% Top part = how to call each function (with past-paper data). Bottom part = the functions.
% No toolbox needed. Normal, t, chi-square, F and binomial use base MATLAB only.
% HOW TO USE
% 1. Keep this file in the Current Folder. Click inside a section, press Ctrl+Enter. Not F5.
% 2. Change only the numbers on the call line, then run. Every function prints its working.
% 3. Want a number back? Put names on the left: [stat, crit, pval, CI] = test_one_mean(...)
% 4. Raw data? Pass mean(data), std(data), numel(data). Only summary numbers? Type them in.
% 5. Leave an input as [] when it does not apply (e.g. sigma = [] means "not given").
% TAIL RULE (from the wording)
% "more than / increased / exceeds"         -> 'right'
% "less than / decreased / below"           -> 'left'
% "differs / changed / exactly / deviates"  -> 'both'
% FUNCTION INDEX
% S1  load / readmatrix (built into MATLAB, see section S1)
% S2  [stat, crit, pval, CI] = test_one_mean(xbar, s, n, mu0, alpha, tail, sigma)
% S3  [beta, power] = beta_one_mean(mu0, sigma, n, alpha, tail, mu_true, useT)
% S4  [z, pval, CI, beta] = test_one_prop(x, n, p0, alpha, tail, p_true)
% S5  [chi2, pval, CI] = test_one_var(s2, n, sigma0sq, alpha, tail)
% S6  [t, pval, CI] = test_two_means_pooled(m1, s1, n1, m2, s2, n2, D0, alpha, tail)
% S7  [t, pval, CI] = test_paired(before, after, alpha, tail)
% S8  [z, pval, CI] = test_two_props(x1, n1, x2, n2, alpha, tail)
% S9  [F, pval, CI] = test_two_vars(v1, n1, v2, n2, alpha, tail)
% S10 [b0, b1, CI_mean, PI] = regress_line(x, y, alpha, x0, b1_0)
% S11 [coeffs, SSE, val_err] = fit_models(inp, out, models, names, inp_val, out_val)
% S12 [inp_tr, out_tr, inp_te, out_te] = split_data(inp, out, n_train)
%     best_order = choose_poly_order(inp_tr, out_tr, inp_te, out_te, max_order)
% S13 [a, b, lmmse] = lmse_from_data(X, Y)
%     [a, b, lmmse] = lmse_from_moments(muX, muY, varX, varY, covXY)
%     [A, b, err_var] = lmse_vector(muX, muY, varX, CXY, CYY)
%     [weights, xhat, err_var] = fuse_sensors(noise_vars, readings)
% S14 [CI, lower, upper] = ci_one_mean(xbar, s, n, conf, sigma)
%     n = n_for_mean_ci(E, sigma, conf)      n = n_for_prop_ci(E, conf, p_guess)
% S15 pval = test_binomial(x, n, p0, alpha, tail)    also binom_pdf(k, n, p), binom_cdf(k, n, p)
% S16 [stat, pval, CI] = test_two_means_welch(m1, s1, n1, m2, s2, n2, D0, alpha, tail, sig1, sig2)
% S17 n = n_for_beta(mu0, mu1, sigma, alpha, beta_target, tail)
% S18 outliers = check_data(data)
% S19 [xhat, mmse, lmmse] = mmse_from_pdf(f, region, x_range, y_range, y_query)
% S20 [a, b] = fit_exp_power_log(x, y, model)
% S21 mom_and_ml(x)      theta = ml_numeric(logf, theta0, x)
% S22 [F, pval] = anova_table(Y, alpha, design)
% S23 [bias, variance, mse] = monte_carlo(make_sample, estimator, true_value, n, M)
% S24 f0 = find_f0(t, y, f_grid, harmonics)      [amp, phase] = fit_sinusoid(t, y, f0, harmonics)
% S25 [x_clean, y_clean] = remove_outliers(x, y, order, threshold)
% S26 b = fit_nonlinear(model, b0, x, y)
% S27 [xhat, mmse, lmse] = mmse_from_table(P, xv, yv)

%% S0 Setup (run first)
clc; close all; format short g;

%% S1 Load data
% load('Q3_MATLAB_data_Fall2024.mat');  whos     % whos lists the variable names
% M = readmatrix('data.xlsx');  x = M(:,1);  y = M(:,2);   % Excel/csv, header row skipped
% x = x(:);  y = y(:);                             % make them columns

%% S2 One mean (z if sigma given, else t) + CI + critical xbar + PI
data = [83.06 83.11 83.20 82.34 83.07 83.55 82.90 83.46 83.30 83.19 83.25 ...
        82.76 83.18 83.65 83.23 83.21 82.99 83.19 83.27 83.32 83.09 83.13];
test_one_mean(mean(data), std(data), numel(data), 83, 0.01, 'right', []);   % last input = sigma if GIVEN
% EXPECTED (MT-II 2023 Q1): t = 2.739, crit = 2.518, p = 0.0061, reject
% summary only: test_one_mean(32.25, sqrt(0.077), 16, 32, 0.05, 'right', []);

%% S3 Type II error beta, power, OC curve (mean)
beta_one_mean(30, 5, 16, 0.01, 'both', [29 28], false);
% EXPECTED (MT-II 2024 Q1): beta(29) = 0.9617, beta(28) = 0.8354

%% S4 One proportion + CI + beta
test_one_prop(205, 740, 0.3, 0.05, 'both', []);
% EXPECTED (MT-I 2022 Q2): phat = 0.2770, z = -1.364, p = 0.1727, fail to reject
test_one_prop(252, 360, 0.7, 0.05, 'left', [0.65 0.6]);   % last input = true p values for beta
% EXPECTED (MT-II 2024 Q4): beta = 0.3414, 0.0098

%% S5 One variance (chi-square) + CI
data = [95 135 115 70 45 105 130 140 130 110 95 70 85 100 120]*1000;
test_one_var(var(data), numel(data), 199996164, 0.10, 'both');   % sigma0 given? square it
% EXPECTED (MT-I 2022 Q3): chi2 = 51.70, crit = [6.571 23.685], reject

%% S6 Two independent means, pooled t + CI
x1 = [16.97 16.38 17.51 18.55 18.47 19.20 15.68 17.04 18.37 16.08 16.88 16.27];
x2 = [16.23 15.58 17.34 16.04 14.93 17.25 17.38 17.02 15.12 17.21 16.98 17.55];
test_two_means_pooled(mean(x1), std(x1), numel(x1), mean(x2), std(x2), numel(x2), 0, 0.10, 'both');
% EXPECTED (MT-II 2022 Q1): t = 1.724, crit = 1.717, p = 0.0987, CI = [0.003, 1.459]

%% S7 Paired t (same units measured twice)
test_paired([2 4 1 3 4 2 2 3 1], [4 5 3 3 3 5 6 4 5], 0.05, 'right');   % 'right' = after > before
% EXPECTED (MT-II 2022 Q2): dbar = 1.778, t = 3.108, crit = 1.860, p = 0.0072

%% S8 Two proportions (pooled z)
test_two_props(160, 350, 190, 410, 0.05, 'both');
% EXPECTED (MT-II 2022 Q3a): z = -0.173, p = 0.863, fail to reject

%% S9 Two variances (F test)
x1 = [132 138 131 127 99 126 134 126 94 161 133 119 88];
x2 = [118 85 113 81 94 93 56 69 67 54 137];
test_two_vars(var(x1), numel(x1), var(x2), numel(x2), 0.01, 'both');
% EXPECTED (MT-II 2022 Q4): F = 0.560, crit = [0.197 5.661], p = 0.339

%% S10 Simple linear regression: line, CIs, slope test, CI mean, PI
x = [4.9176 5.0208 4.5429 4.5573 5.0597 3.8910 5.8980 5.6039 5.8282 5.3003 ...
     6.2712 5.9592 5.0500 8.2464 6.6969 7.7841 9.0384 5.9894 7.5422 8.7951 ...
     6.0831 8.3607 8.1400 9.1416];
y = [25.9 29.5 27.9 25.9 29.9 29.9 30.9 28.9 35.9 31.5 31.0 30.9 30.0 36.9 ...
     41.9 40.5 43.9 37.5 37.9 44.5 37.9 38.9 36.9 45.8];
regress_line(x, y, 0.05, 8, 0);                    % x0 = 8, slope H0 value = 0
% EXPECTED (Final 2023 Q1): b0 = 13.3202, b1 = 3.3244, CI b0 = [7.987 18.654],
%   CI b1 = [2.515 4.134], CI mean = [38.12 41.71], PI = [33.52 46.31]

%% S11 Any least-squares model (polynomial, 1/x, x^3 only ...) + compare + validation
% inp = what you measure (Y in estimation, x in regression). out = what you predict.
inp = [5.00 6.00 3.40 2.70 10.00 9.70 9.55 3.05 8.15 6.20 2.90 6.35 4.60 ...
       5.80 7.40 3.60 7.85 8.80 7.00 5.45 9.10 10.20 4.10 3.95 2.45];
out = [1.582 1.822 1.057 0.500 2.236 2.386 2.294 0.558 2.166 1.866 0.653 ...
       1.930 1.562 1.737 2.088 1.137 2.179 2.112 1.800 1.501 2.303 2.310 ...
       1.194 1.144 0.123];
models = { @(v) [ones(size(v)) v v.^2], ...       % c0 + c1 v + c2 v^2
           @(v) [ones(size(v)) 1./v] };           % c0 + c1/v
names  = {'quadratic', 'reciprocal 1/x'};
fit_models(inp, out, models, names, [7.0175 4.1186 2.6674], [1.9609 1.3025 0.3578]);   % no validation? pass [], []
% EXPECTED (windmill): quadratic [-1.1559 0.7229 -0.0381], reciprocal [2.9789 -6.9345]
%   validation sum|e| = 0.3501 vs 0.0585 -> reciprocal better
% More model columns:  @(v) [ones(size(v)) v]  line   |  @(v) [ones(size(v)) v v.^3]  no v^2
%                      @(v) [ones(size(v)) log(v)]    |  @(v) v.^(3:-1:0)  full cubic

%% S12 Choose polynomial order: training vs testing error
rng(3); Xall = 100*rand(60,1); Yall = 0.01*Xall.^3 + Xall + 10 + 500*randn(60,1);   % demo data, delete in exam
[inp_tr, out_tr, inp_te, out_te] = split_data(Yall, Xall, 30);   % skip if train/test sets are given
choose_poly_order(inp_tr, out_tr, inp_te, out_te, 7);
% Training error always falls. Testing error falls then rises (overfitting). Pick min testing error.

%% S13 LMSE: from data, from moments, vector LMSE, two-sensor fusion
rng(2); X = 2 + 2*randn(10000,1); Y = X + randn(10000,1);   % demo: varX = 4, noise var = 1
lmse_from_data(X, Y);
% EXPECTED (demo): a ~ 0.8, b ~ 0.4, LMMSE ~ 0.8
lmse_from_moments(2, 2, 4, 5, 4);                  % muX, muY, varX, varY, covXY
lmse_vector(2, [2; 2], 4, [4 4], [5 4; 4 8]);      % muX, muY, varX, cov(X,Y), cov(Y)
fuse_sensors([1 4], [10 12]);                      % noise variances, readings
% EXPECTED: weights [0.8 0.2], Xhat = 10.4, error var = 0.8

%% S14 Confidence intervals only + one-sided bounds + sample size
data = [48.81 44.16 46.67 41.39 52.10 34.31 48.84 38.41 42.52 49.62 ...
        55.29 50.48 44.66 43.64 43.46 42.78 45.38 45.61 53.51 36.26];
ci_one_mean(mean(data), std(data), numel(data), 0.95, []);   % last input = sigma if GIVEN
% EXPECTED (Lahore n=20, 95%): CI mu = [42.825, 47.965]
n_for_mean_ci(1, 5, 0.95);                         % E, sigma, conf.  EXPECTED: 97
n_for_prop_ci(0.03, 0.95, 0.5);                    % E, conf, p guess

%% S15 Exact binomial test (small n) + binomial probabilities
test_binomial(3, 20, 0.3, 0.05, 'left');
% EXPECTED: p-value = P(X<=3 | n=20, p=0.3) = 0.1071, fail to reject
fprintf('P(X=5) = %.4f   P(X<=5) = %.4f   P(X>=5) = %.4f\n', ...
        binom_pdf(5, 20, 0.3), binom_cdf(5, 20, 0.3), 1 - binom_cdf(4, 20, 0.3));

%% S16 Two means: z (sigmas known) or Welch t (variances not equal)
x1 = [16.97 16.38 17.51 18.55 18.47 19.20 15.68 17.04 18.37 16.08 16.88 16.27];
x2 = [16.23 15.58 17.34 16.04 14.93 17.25 17.38 17.02 15.12 17.21 16.98 17.55];
test_two_means_welch(mean(x1), std(x1), numel(x1), mean(x2), std(x2), numel(x2), 0, 0.10, 'both', [], []);
% last two inputs = sigma1, sigma2 if GIVEN -> z test
% EXPECTED (wages, Welch): t = 1.724, df = 21.24, p = 0.0992

%% S17 Sample size for a required beta + power curves
n_for_beta(30, 28, 5, 0.01, 0.10, 'both');
% EXPECTED: n = 93

%% S18 Data checks: summary, histogram, normal probability plot, outliers
data = [59.37 61.56 61.66 58.57 55.45 61.02 58.02 57.52 62.15 62.82 ...
        54.04 50.74 54.74 61.99 59.74 58.39 52.86 52.40 62.43 54.60];
check_data(data);
% Write: "points lie close to a straight line, so normality is reasonable".

%% S19 MMSE from a joint pdf f(x,y) (numerical) + LMSE
f      = @(x,y) 2*ones(size(x));                   % pdf shape (constant c found for you)
region = @(x,y) (y >= 0) & (y <= x) & (x <= 1);    % where f > 0
mmse_from_pdf(f, region, [0 1], [0 1], 0.4);       % x range, y range, y value(s) for Xhat
% EXPECTED: c = 1, Xhat(0.4) = 0.7, MMSE = 1/24 = 0.0417 (tiny numerical differences are fine)

%% S20 Exponential / power / log models via log transform
fit_exp_power_log([1 2 3 4 5 6 7 8], [2.9 4.4 6.8 9.9 15.1 22.0 33.5 49.0], 'exp');
% EXPECTED: y ~ 1.99 e^(0.40 x).   Other models: 'power' (y = a x^b), 'log' (y = a + b ln x)

%% S21 Method of moments and maximum likelihood
x = [5 6 8 8 12 12 13 14 18 18];
mom_and_ml(x);
% EXPECTED (Final 2024 Q1): MoM uniform a = 3.84, b = 18.96
% numerical ML for any pdf: write log f of ONE observation. th = parameter vector.
logf = @(th, x) (th(1)-1)*log(x) - x/th(2) - gammaln(th(1)) - th(1)*log(th(2));   % gamma(k, theta)
theta0 = [mean(x)^2/var(x,1), var(x,1)/mean(x)];   % start from the MoM values
ml_numeric(logf, theta0, x);

%% S22 ANOVA: one-way and randomized block design
Y = [80 76 79 82; 83 81 85 80; 70 72 75 78; 90 88 86 89; 76 78 81 75];   % rows = blocks, cols = treatments
anova_table(Y, 0.05, 'block');                     % or 'oneway'

%% S23 Monte Carlo: bias, variance, MSE of an estimator; CI coverage
make_sample = @(n) 5 + 2*randn(n,1);               % true mu = 5, sigma = 2
monte_carlo(make_sample, @(x) mean(x), 5, 20, 10000);
% Coverage should be close to 0.95.

%% S24 Sinusoid + harmonics (CompAct Task 4 style)
t = (0:0.0005:0.1)';  rng(5);
y = 1 + 2*cos(2*pi*50*t - 0.5) + 0.3*cos(2*pi*150*t) + 0.05*randn(size(t));   % demo, delete in exam
f0 = find_f0(t, y, 45:0.1:55, 1:3);                % EXPECTED: 50
fit_sinusoid(t, y, f0, 1:3);                       % EXPECTED: A1 ~ 2, A3 ~ 0.3, DC ~ 1

%% S25 Outlier removal with standardized residuals (CompAct Task 1)
x = (1:20)';  y = 3 + 2*x + 0.3*sin(x);  y(7) = y(7) + 8;   % demo with one outlier at x = 7
remove_outliers(x, y, 1, 2.5);                     % order 1 = straight line. EXPECTED: removes x = 7

%% S26 Nonlinear least squares (fminsearch)
V = linspace(0.3, 0.7, 15)';  I = 1e-9*(exp(V/0.05) - 1);   % demo diode data
fit_nonlinear(@(b, v) b(1)*(exp(v/b(2)) - 1), [2e-9 0.06], V, I);   % EXPECTED: ~[1e-9 0.05]

%% S27 MMSE / LMSE from a discrete joint pmf table
P = [0.1 0.2; 0.3 0.4];                            % rows = values of X, cols = values of Y
mmse_from_table(P, [0 1], [0 1]);

%% LOCAL FUNCTIONS (do not edit below this line)
% Each function prints its working. Outputs are plain numbers or vectors.

% =====================================================================
% A. HELPERS: distributions (base MATLAB only) and the test decision
% =====================================================================
function p = normal_cdf(z)
    p = 0.5 * erfc(-z ./ sqrt(2));
end

function z = normal_inv(p)
    z = -sqrt(2) .* erfcinv(2 .* p);
end

function p = t_cdf(t, df)
    p = 0.5 * betainc(df ./ (df + t.^2), df/2, 0.5);
    p(t > 0) = 1 - p(t > 0);
end

function t = t_inv(p, df)
    x = betaincinv(2*min(p, 1 - p), df/2, 0.5);
    t = sign(p - 0.5) * sqrt(df*(1 - x)/x);
end

function p = chi2_cdf(x, df)
    p = gammainc(x/2, df/2);
end

function x = chi2_inv(p, df)
    x = 2 * gammaincinv(p, df/2);
end

function p = f_cdf(x, d1, d2)
    p = betainc(d1*x ./ (d1*x + d2), d1/2, d2/2);
end

function x = f_inv(p, d1, d2)
    y = betaincinv(p, d1/2, d2/2);
    x = d2*y ./ (d1*(1 - y));
end

function p = binom_pdf(k, n, prob)
% P(X = k). k can be a vector.
    p = exp(gammaln(n+1) - gammaln(k+1) - gammaln(n-k+1)) .* prob.^k .* (1-prob).^(n-k);
end

function p = binom_cdf(k, n, prob)
% P(X <= k).
    p = sum(binom_pdf(0:k, n, prob));
end

function [crit, pval, reject] = test_decision(stat, alpha, tail, cdf, inv, symmetric)
% Critical value(s), p-value, decision. symmetric = true for z and t, false for chi-square and F.
    switch tail
        case 'right', crit = inv(1-alpha); pval = 1 - cdf(stat); reject = stat > crit;
        case 'left',  crit = inv(alpha);   pval = cdf(stat);     reject = stat < crit;
        case 'both'
            if symmetric
                crit = inv(1-alpha/2); pval = 2*(1 - cdf(abs(stat))); reject = abs(stat) > crit;
            else
                crit = [inv(alpha/2) inv(1-alpha/2)];
                pval = 2*min(cdf(stat), 1 - cdf(stat)); reject = stat < crit(1) || stat > crit(2);
            end
    end
end

function print_decision(reject)
    if reject, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
end

% =====================================================================
% B. ONE-SAMPLE TESTS AND TYPE II ERROR
% =====================================================================
function [stat, crit, pval, CI] = test_one_mean(xbar, s, n, mu0, alpha, tail, sigma)
% sigma = [] -> t test with s. sigma given -> z test.
    if isempty(sigma)
        df = n - 1; se = s/sqrt(n);
        cdf = @(v) t_cdf(v, df); inv = @(a) t_inv(a, df);
        fprintf('t test (sigma unknown), df = %d\n', df);
    else
        se = sigma/sqrt(n); cdf = @normal_cdf; inv = @normal_inv;
        fprintf('z test (sigma known)\n');
    end
    stat = (xbar - mu0)/se;
    [crit, pval, reject] = test_decision(stat, alpha, tail, cdf, inv, true);
    if strcmp(tail, 'both'), xbar_crit = mu0 + [-1 1]*crit*se; else, xbar_crit = mu0 + crit*se; end
    CI = xbar + [-1 1]*inv(1-alpha/2)*se;
    fprintf('n = %d   xbar = %.4f   SE = %.5f\n', n, xbar, se);
    fprintf('statistic = %.4f   critical value = %.4f   p-value = %.4f\n', stat, crit, pval);
    fprintf('critical xbar (data units) = %s\n', mat2str(xbar_crit, 6));
    fprintf('%g%% CI for mu = [%.4f, %.4f]\n', 100*(1-alpha), CI);
    if isempty(sigma)
        fprintf('PI for one new value = [%.4f, %.4f]\n', xbar + [-1 1]*inv(1-alpha/2)*s*sqrt(1 + 1/n));
    end
    print_decision(reject);
end

function [beta, power] = beta_one_mean(mu0, sigma, n, alpha, tail, mu_true, useT)
% beta = P(fail to reject H0 | true mean = mu_true). useT = true only if the solution uses t tables.
    se = sigma/sqrt(n);
    if useT, cdf = @(z) t_cdf(z, n-1); inv = @(a) t_inv(a, n-1);
    else,    cdf = @normal_cdf;        inv = @normal_inv; end
    switch tail
        case 'right', c = inv(1-alpha);   lo = -Inf;       hi = mu0 + c*se;
        case 'left',  c = inv(1-alpha);   lo = mu0 - c*se; hi = Inf;
        case 'both',  c = inv(1-alpha/2); lo = mu0 - c*se; hi = mu0 + c*se;
    end
    beta  = cdf((hi - mu_true)/se) - cdf((lo - mu_true)/se);
    power = 1 - beta;
    fprintf('non-rejection region for xbar: [%.4f, %.4f]\n', lo, hi);
    for k = 1:numel(mu_true)
        fprintf('mu'' = %-8g  beta = %.4f   power = %.4f\n', mu_true(k), beta(k), power(k));
    end
    m = linspace(mu0 - 4*se, mu0 + 4*se, 200);
    figure; plot(m, cdf((hi-m)/se) - cdf((lo-m)/se), 'LineWidth', 1.5); grid on;
    xlabel('true mean \mu'''); ylabel('\beta'); title('OC curve');
end

function [z, pval, CI, beta] = test_one_prop(x, n, p0, alpha, tail, p_true)
% Test uses p0, CI uses phat. p_true = [] or true p values for beta.
    phat = x/n;
    fprintf('check n*p0 = %.1f and n*(1-p0) = %.1f (both >= 5, else use test_binomial)\n', n*p0, n*(1-p0));
    se0 = sqrt(p0*(1-p0)/n);
    z = (phat - p0)/se0;
    [crit, pval, reject] = test_decision(z, alpha, tail, @normal_cdf, @normal_inv, true);
    if strcmp(tail, 'both'), p_crit = p0 + [-1 1]*crit*se0; else, p_crit = p0 + crit*se0; end
    CI = phat + [-1 1]*normal_inv(1-alpha/2)*sqrt(phat*(1-phat)/n);
    fprintf('phat = %.4f   z = %.4f   critical z = %.4f   p-value = %.4f\n', phat, z, crit, pval);
    fprintf('critical proportion(s) = %s\n', mat2str(p_crit, 5));
    fprintf('CI for p = [%.4f, %.4f]\n', CI);
    print_decision(reject);
    sd = sqrt(p_true.*(1-p_true)/n);
    switch tail
        case 'right', beta = normal_cdf((p_crit - p_true)./sd);
        case 'left',  beta = 1 - normal_cdf((p_crit - p_true)./sd);
        case 'both',  beta = normal_cdf((p_crit(2)-p_true)./sd) - normal_cdf((p_crit(1)-p_true)./sd);
    end
    for k = 1:numel(p_true), fprintf('p'' = %.3f  beta = %.4f\n', p_true(k), beta(k)); end
end

function [chi2, pval, CI] = test_one_var(s2, n, sigma0sq, alpha, tail)
% s2 = sample VARIANCE. CI is for sigma^2.
    df = n - 1;
    chi2 = df*s2/sigma0sq;
    [crit, pval, reject] = test_decision(chi2, alpha, tail, @(v) chi2_cdf(v, df), @(a) chi2_inv(a, df), false);
    CI = [df*s2/chi2_inv(1-alpha/2, df), df*s2/chi2_inv(alpha/2, df)];
    fprintf('n = %d   S^2 = %.6g   chi2 = %.4f   df = %d\n', n, s2, chi2, df);
    fprintf('critical value(s) = %s   p-value = %.4g\n', mat2str(crit, 6), pval);
    fprintf('CI for sigma^2 = [%.6g, %.6g]   CI for sigma = [%.6g, %.6g]\n', CI, sqrt(CI));
    print_decision(reject);
end

function pval = test_binomial(x, n, p0, alpha, tail)
% Exact binomial test for small n.
    fprintf('n*p0 = %.1f, n*(1-p0) = %.1f  -> if either < 5 use this exact test\n', n*p0, n*(1-p0));
    switch tail
        case 'right', pval = 1 - binom_cdf(x-1, n, p0);
        case 'left',  pval = binom_cdf(x, n, p0);
        case 'both',  pval = min(1, 2*min(binom_cdf(x, n, p0), 1 - binom_cdf(x-1, n, p0)));
    end
    fprintf('phat = %.4f   exact binomial p-value = %.4f\n', x/n, pval);
    print_decision(pval < alpha);
    fprintf('mean = n p = %.3f   variance = n p (1-p) = %.3f\n', n*p0, n*p0*(1-p0));
end

% =====================================================================
% C. TWO-SAMPLE TESTS
% =====================================================================
function [t, pval, CI] = test_two_means_pooled(m1, s1, n1, m2, s2, n2, D0, alpha, tail)
% Equal variances. s1, s2 = sample STDs. D0 = hypothesised mu1 - mu2.
    df  = n1 + n2 - 2;
    sp2 = ((n1-1)*s1^2 + (n2-1)*s2^2)/df;
    se  = sqrt(sp2*(1/n1 + 1/n2));
    t   = ((m1 - m2) - D0)/se;
    [crit, pval, reject] = test_decision(t, alpha, tail, @(v) t_cdf(v, df), @(a) t_inv(a, df), true);
    CI = (m1 - m2) + [-1 1]*t_inv(1-alpha/2, df)*se;
    fprintf('mean1 = %.4f  var1 = %.4f   mean2 = %.4f  var2 = %.4f\n', m1, s1^2, m2, s2^2);
    fprintf('Sp^2 = %.4f   Sp = %.4f   SE = %.4f   df = %d\n', sp2, sqrt(sp2), se, df);
    fprintf('t = %.4f   critical = %.4f   p-value = %.4f\n', t, crit, pval);
    fprintf('%g%% CI for mu1-mu2 = [%.4f, %.4f]\n', 100*(1-alpha), CI);
    print_decision(reject);
end

function [stat, pval, CI] = test_two_means_welch(m1, s1, n1, m2, s2, n2, D0, alpha, tail, sig1, sig2)
% sig1 = sig2 = [] -> Welch t. Sigmas given -> z test.
    if isempty(sig1)
        se = sqrt(s1^2/n1 + s2^2/n2);
        df = (s1^2/n1 + s2^2/n2)^2 / ((s1^2/n1)^2/(n1-1) + (s2^2/n2)^2/(n2-1));
        cdf = @(v) t_cdf(v, df); inv = @(a) t_inv(a, df);
        fprintf('Welch t test, df = %.2f\n', df);
    else
        se = sqrt(sig1^2/n1 + sig2^2/n2);
        cdf = @normal_cdf; inv = @normal_inv; disp('z test (sigmas known)');
    end
    stat = (m1 - m2 - D0)/se;
    [crit, pval, reject] = test_decision(stat, alpha, tail, cdf, inv, true);
    CI = (m1 - m2) + [-1 1]*inv(1-alpha/2)*se;
    fprintf('stat = %.4f   critical = %.4f   p = %.4f   CI = [%.4f, %.4f]\n', stat, crit, pval, CI);
    print_decision(reject);
end

function [t, pval, CI] = test_paired(before, after, alpha, tail)
% d = after - before. 'right' means after > before.
    d = after(:) - before(:); n = numel(d); df = n - 1;
    dbar = mean(d); sd = std(d); se = sd/sqrt(n);
    t = dbar/se;
    [crit, pval, reject] = test_decision(t, alpha, tail, @(v) t_cdf(v, df), @(a) t_inv(a, df), true);
    CI = dbar + [-1 1]*t_inv(1-alpha/2, df)*se;
    fprintf('d = %s\n', mat2str(d', 5));
    fprintf('dbar = %.4f   Sd = %.4f   t = %.4f   critical = %.4f   p = %.4f\n', dbar, sd, t, crit, pval);
    fprintf('CI for mean difference = [%.4f, %.4f]\n', CI);
    print_decision(reject);
end

function [z, pval, CI] = test_two_props(x1, n1, x2, n2, alpha, tail)
% Pooled p for the test, unpooled for the CI.
    p1 = x1/n1; p2 = x2/n2;
    pbar = (x1 + x2)/(n1 + n2);
    z = (p1 - p2)/sqrt(pbar*(1-pbar)*(1/n1 + 1/n2));
    [crit, pval, reject] = test_decision(z, alpha, tail, @normal_cdf, @normal_inv, true);
    CI = (p1 - p2) + [-1 1]*normal_inv(1-alpha/2)*sqrt(p1*(1-p1)/n1 + p2*(1-p2)/n2);
    fprintf('p1 = %.4f  p2 = %.4f  pbar = %.4f  z = %.4f  crit = %.4f  p = %.4g\n', p1, p2, pbar, z, crit, pval);
    fprintf('CI for p1-p2 = [%.4f, %.4f]\n', CI);
    print_decision(reject);
end

function [F, pval, CI] = test_two_vars(v1, n1, v2, n2, alpha, tail)
% v1, v2 = sample VARIANCES. CI is for sigma1^2/sigma2^2.
    d1 = n1 - 1; d2 = n2 - 1;
    F = v1/v2;
    [crit, pval, reject] = test_decision(F, alpha, tail, @(v) f_cdf(v, d1, d2), @(a) f_inv(a, d1, d2), false);
    CI = [F/f_inv(1-alpha/2, d1, d2), F/f_inv(alpha/2, d1, d2)];
    fprintf('S1^2 = %.4f  S2^2 = %.4f  F = %.4f  df = (%d, %d)\n', v1, v2, F, d1, d2);
    fprintf('critical value(s) = %s   p-value = %.4f\n', mat2str(crit, 5), pval);
    fprintf('CI for sigma1^2/sigma2^2 = [%.4f, %.4f]\n', CI);
    print_decision(reject);
end

% =====================================================================
% D. REGRESSION AND LEAST-SQUARES MODELS
% =====================================================================
function [b0, b1, CI_mean, PI] = regress_line(x, y, alpha, x0, b1_0)
% y = b0 + b1 x. CIs for b0, b1, slope test against b1_0, CI mean response and PI at x0.
    x = x(:); y = y(:); n = numel(x); df = n - 2;
    Sxx = sum((x - mean(x)).^2);
    Sxy = sum((x - mean(x)).*(y - mean(y)));
    b1 = Sxy/Sxx; b0 = mean(y) - b1*mean(x);
    SSE = sum((y - b0 - b1*x).^2); s2 = SSE/df; tc = t_inv(1-alpha/2, df);
    se_b1 = sqrt(s2/Sxx); se_b0 = sqrt(s2*(1/n + mean(x)^2/Sxx));
    t_b1 = (b1 - b1_0)/se_b1; p_b1 = 2*(1 - t_cdf(abs(t_b1), df));
    y0 = b0 + b1*x0;
    CI_mean = y0 + [-1 1]*tc*sqrt(s2*(1/n + (x0 - mean(x))^2/Sxx));
    PI      = y0 + [-1 1]*tc*sqrt(s2*(1 + 1/n + (x0 - mean(x))^2/Sxx));
    fprintf('n = %d  xbar = %.4f  ybar = %.4f  Sxx = %.4f  Sxy = %.4f\n', n, mean(x), mean(y), Sxx, Sxy);
    fprintf('LINE: yhat = %.4f + %.4f x      (R^2 = %.4f)\n', b0, b1, 1 - SSE/sum((y - mean(y)).^2));
    fprintf('SSE = %.4f   sigma^2 hat = %.4f   t crit = %.4f\n', SSE, s2, tc);
    fprintf('CI beta0 = [%.4f, %.4f]\nCI beta1 = [%.4f, %.4f]\n', b0 + [-1 1]*tc*se_b0, b1 + [-1 1]*tc*se_b1);
    fprintf('slope test: t = %.4f  p = %.4g  (reject H0: beta1 = %g if p < alpha)\n', t_b1, p_b1, b1_0);
    fprintf('at x0 = %g: yhat = %.4f\n  CI mean response = [%.4f, %.4f]\n  PI new obs      = [%.4f, %.4f]\n', ...
            x0, y0, CI_mean, PI);
    figure; scatter(x, y, 'filled'); hold on; grid on;
    xs = linspace(min(x), max(x), 100);
    plot(xs, b0 + b1*xs, 'r', 'LineWidth', 1.5);
    xlabel('x'); ylabel('y'); legend('data', 'fitted line', 'Location', 'best');
end

function [coeffs, SSE, val_err] = fit_models(inp, out, models, names, inp_val, out_val)
% Each model is a function that builds the columns of H. Fits by least squares, compares SSE,
% shows error mean/std/histogram, and sum|error| on validation points (pass [] to skip).
    inp = inp(:); out = out(:); inp_val = inp_val(:); out_val = out_val(:); N = numel(inp);
    nm = numel(models); coeffs = cell(nm, 1); SSE = zeros(nm, 1); val_err = nan(nm, 1);
    for k = 1:nm
        H = models{k}(inp);
        coeffs{k} = H \ out;
        err = H*coeffs{k} - out;
        SSE(k) = sum(err.^2);
        fprintf('\n--- Model %d: %s ---\n', k, names{k});
        fprintf('coefficients (same order as the columns of H): %s\n', mat2str(coeffs{k}', 5));
        fprintf('SSE = %.4f   MSE = SSE/N = %.4f   error mean = %.2e   error std = %.4f\n', ...
                SSE(k), SSE(k)/N, mean(err), std(err));
        figure; subplot(1,2,1); plot(inp, err, 'o'); grid on; yline(0);
        xlabel('input'); ylabel('error'); title(['error vs input: ' names{k}]);
        subplot(1,2,2); histogram(err, 8); title(['error histogram: ' names{k}]);
        if ~isempty(inp_val)
            ev = models{k}(inp_val)*coeffs{k} - out_val;
            val_err(k) = sum(abs(ev));
            fprintf('validation errors: %s   sum|e| = %.4f   sum e^2 = %.4g\n', mat2str(ev', 4), val_err(k), sum(ev.^2));
        end
    end
    [~, best] = min(SSE);
    fprintf('\nSmallest SSE on fitting data: Model %d (%s)\n', best, names{best});
    if ~isempty(inp_val)
        [~, best] = min(val_err);
        fprintf('Smallest validation error:    Model %d (%s)\n', best, names{best});
    end
    disp('Notes: error mean ~ 0 when the model has a constant column. Gaussian? -> bell-shaped');
    disp('histogram and no pattern vs input. Bigger model always has SSE <= smaller one on fit data.');
    vs = sort(inp);
    figure; plot(inp, out, '.', 'MarkerSize', 12); hold on; grid on;
    for k = 1:nm, plot(vs, models{k}(vs)*coeffs{k}, 'LineWidth', 1.5); end
    legend(['data', names], 'Location', 'best'); xlabel('input'); ylabel('output');
end

function [inp_tr, out_tr, inp_te, out_te] = split_data(inp, out, n_train)
% Random split: n_train samples for training, the rest for testing.
    idx = randperm(numel(inp));
    tr = idx(1:n_train); te = idx(n_train+1:end);
    inp_tr = inp(tr); out_tr = out(tr); inp_te = inp(te); out_te = out(te);
end

function best_order = choose_poly_order(inp_tr, out_tr, inp_te, out_te, max_order)
% Fits orders 1..max_order on training data. Best order = smallest testing MSE.
    inp_tr = inp_tr(:); out_tr = out_tr(:); inp_te = inp_te(:); out_te = out_te(:);
    sc = max(abs(inp_tr));                     % scaling only avoids round-off, fits are the same
    mse_train = zeros(max_order, 1); mse_test = zeros(max_order, 1);
    for p = 1:max_order
        Htr = (inp_tr/sc).^(p:-1:0); Hte = (inp_te/sc).^(p:-1:0);
        w = Htr \ out_tr;
        mse_train(p) = mean((out_tr - Htr*w).^2);
        mse_test(p)  = mean((out_te - Hte*w).^2);
    end
    fprintf('%7s %14s %14s\n', 'order', 'MSE_train', 'MSE_test');
    fprintf('%7d %14.6g %14.6g\n', [(1:max_order)' mse_train mse_test]');
    [~, best_order] = min(mse_test);
    fprintf('Optimal order (smallest testing error): p = %d\n', best_order);
    figure; plot(1:max_order, mse_train, '-o', 1:max_order, mse_test, '-s', 'LineWidth', 1.5); grid on;
    xlabel('order p'); ylabel('MSE'); legend('training', 'testing');
end

function [a, b] = fit_exp_power_log(x, y, model)
% 'exp': y = a e^(b x).  'power': y = a x^b.  'log': y = a + b ln x.
    x = x(:); y = y(:); n = numel(x);
    switch model
        case 'exp',   H = [ones(n,1) x];      w = H \ log(y); a = exp(w(1)); b = w(2); yh = a*exp(b*x);
                      fprintf('y = %.4f e^(%.4f x)\n', a, b);
        case 'power', H = [ones(n,1) log(x)]; w = H \ log(y); a = exp(w(1)); b = w(2); yh = a*x.^b;
                      fprintf('y = %.4f x^%.4f\n', a, b);
        case 'log',   H = [ones(n,1) log(x)]; w = H \ y;      a = w(1);      b = w(2); yh = a + b*log(x);
                      fprintf('y = %.4f + %.4f ln x\n', a, b);
    end
    SSE = sum((y - yh).^2);
    fprintf('SSE (original scale) = %.4f   R^2 = %.4f\n', SSE, 1 - SSE/sum((y - mean(y)).^2));
    figure; plot(x, y, 'o', x, yh, '-', 'LineWidth', 1.3); grid on; legend('data', 'fit');
end

function [x_clean, y_clean] = remove_outliers(x, y, order, threshold)
% Fit polynomial, drop the point with the largest |error/std(error)| if above threshold, refit, repeat.
    x_clean = x(:); y_clean = y(:);
    while true
        H = x_clean.^(order:-1:0); w = H \ y_clean; e = y_clean - H*w;
        r = e/std(e);
        [biggest, i] = max(abs(r));
        if biggest <= threshold, break; end
        fprintf('removing x = %.4g, y = %.4g (standardized residual r = %.3f)\n', x_clean(i), y_clean(i), r(i));
        x_clean(i) = []; y_clean(i) = [];
    end
    fprintf('final coefficients (highest power first): %s   RMSE = %.4f\n', mat2str(w', 5), sqrt(mean(e.^2)));
end

function f0 = find_f0(t, y, f_grid, harmonics)
% Try every f in f_grid: fit DC + harmonics, keep the f with the smallest SSE.
    t = t(:); y = y(:); sse = zeros(size(f_grid));
    for i = 1:numel(f_grid)
        H = sin_columns(t, f_grid(i), harmonics);
        sse(i) = sum((y - H*(H \ y)).^2);
    end
    [~, i] = min(sse); f0 = f_grid(i);
    fprintf('best fundamental frequency f0 = %g Hz\n', f0);
end

function [amp, phase] = fit_sinusoid(t, y, f0, harmonics)
% y = DC + sum_k [a_k cos(2 pi k f0 t) + b_k sin(2 pi k f0 t)]. Prints amplitude, phase, THD.
    t = t(:); y = y(:);
    H = sin_columns(t, f0, harmonics); w = H \ y; e = y - H*w;
    a = w(2:2:end); b = w(3:2:end);
    amp = hypot(a, b); phase = atan2(b, a);
    fprintf('DC = %.5g\n%4s %10s %12s %12s\n', w(1), 'k', 'freq (Hz)', 'amplitude', 'phase (deg)');
    fprintf('%4d %10.4g %12.5g %12.3f\n', [harmonics(:) harmonics(:)*f0 amp phase*180/pi]');
    disp('(each term = A_k cos(2 pi k f0 t - phase_k))');
    if numel(harmonics) > 1
        fprintf('THD = sqrt(A2^2 + A3^2 + ...)/A1 = %.4f\n', sqrt(sum(amp(2:end).^2))/amp(1));
    end
    fprintf('SSE = %.5g   MSE = %.5g\n', sum(e.^2), mean(e.^2));
end

function H = sin_columns(t, f0, harmonics)
% Columns: 1, cos(2 pi k f0 t), sin(2 pi k f0 t) for each harmonic k.
    H = ones(numel(t), 1);
    for k = harmonics
        H = [H cos(2*pi*k*f0*t) sin(2*pi*k*f0*t)];
    end
end

function b = fit_nonlinear(model, b0, x, y)
% Minimise sum (y - model(b, x))^2 with fminsearch, starting at b0.
    x = x(:); y = y(:);
    opts = optimset('MaxFunEvals', 2e5, 'MaxIter', 2e5, 'TolX', 1e-12, 'TolFun', 1e-14);
    b = fminsearch(@(b) sum((y - model(b, x)).^2), b0, opts);
    e = y - model(b, x);
    fprintf('parameters b = %s\n', mat2str(b, 5));
    fprintf('SSE = %.5g   R^2 = %.5f\n', sum(e.^2), 1 - sum(e.^2)/sum((y - mean(y)).^2));
end

% =====================================================================
% E. ESTIMATION: LMSE, MMSE
% =====================================================================
function [a, b, lmmse] = lmse_from_data(X, Y)
% Xhat = a Y + b from samples. X = thing to estimate, Y = observation.
    X = X(:); Y = Y(:);
    c = cov(X, Y);                            % [varX covXY; covXY varY]
    a = c(1,2)/c(2,2); b = mean(X) - a*mean(Y); lmmse = c(1,1) - c(1,2)^2/c(2,2);
    fprintf('a* = %.4f   b* = %.4f   LMMSE (theory form) = %.4f   empirical MSE = %.4f\n', ...
            a, b, lmmse, mean((X - (a*Y + b)).^2));
end

function [a, b, lmmse] = lmse_from_moments(muX, muY, varX, varY, covXY)
    a = covXY/varY; b = muX - a*muY; lmmse = varX - covXY^2/varY;
    fprintf('a* = cov/varY = %.4f   b* = muX - a muY = %.4f   LMMSE = varX - cov^2/varY = %.4f\n', a, b, lmmse);
end

function [A, b, err_var] = lmse_vector(muX, muY, varX, CXY, CYY)
% Xhat = A Y + b. CXY = cov(X, Y) as a row, CYY = covariance matrix of Y.
    A = CXY/CYY; b = muX - A*muY(:); err_var = varX - A*CXY';
    fprintf('A = %s   b = %.4f   error variance = %.4f\n', mat2str(A, 4), b, err_var);
    disp('estimate for readings y: Xhat = A*y + b');
end

function [weights, xhat, err_var] = fuse_sensors(noise_vars, readings)
% No prior: inverse-variance weights.
    weights = (1./noise_vars) / sum(1./noise_vars);
    xhat = sum(weights.*readings); err_var = 1/sum(1./noise_vars);
    fprintf('fusion weights = %s   Xhat = %.4f   error var = %.4f\n', mat2str(weights, 4), xhat, err_var);
end

function [xhat, mmse, lmmse] = mmse_from_pdf(f, region, x_range, y_range, y_query)
% E[X|Y=y] from a joint pdf shape f(x,y) on region, by numerical integration on a grid.
    xv = linspace(x_range(1), x_range(2), 1001); yv = linspace(y_range(1), y_range(2), 1001)';
    [XX, YY] = meshgrid(xv, yv);              % rows = y, columns = x
    pdf = f(XX, YY).*region(XX, YY);
    c = 1/trapz(yv, trapz(xv, pdf, 2));
    pdf = c*pdf;
    fY = trapz(xv, pdf, 2); fX = trapz(yv, pdf, 1);
    ok = fY > 1e-9;
    EXgY = trapz(xv, pdf.*XX, 2)./fY;
    muX = trapz(xv, xv.*fX); varX = trapz(xv, xv.^2.*fX) - muX^2;
    mmse = varX - (trapz(yv(ok), EXgY(ok).^2.*fY(ok)) - muX^2);
    xhat = interp1(yv(ok), EXgY(ok), y_query);
    fprintf('c = %.4f   E[X] = %.4f   var X = %.4f   MMSE = %.4f\n', c, muX, varX, mmse);
    fprintf('Xhat(y = %.3f) = %.4f\n', [y_query(:) xhat(:)]');
    muY = trapz(yv, yv.*fY); varY = trapz(yv, yv.^2.*fY) - muY^2;
    covXY = trapz(yv, trapz(xv, pdf.*XX.*YY, 2)) - muX*muY;
    a = covXY/varY; lmmse = varX - covXY^2/varY;
    fprintf('LMSE: a* = %.4f  b* = %.4f  LMMSE = %.4f\n', a, muX - a*muY, lmmse);
    figure; plot(yv(ok), EXgY(ok), 'LineWidth', 1.5); grid on; xlabel('y'); ylabel('E[X|Y=y]');
end

function [xhat, mmse, lmse] = mmse_from_table(P, xv, yv)
% Discrete joint pmf table P: rows = values of X, columns = values of Y.
    P = P/sum(P(:)); xv = xv(:); yv = yv(:)';
    pY = sum(P, 1); pX = sum(P, 2);
    xhat = (xv'*P)./pY;
    fprintf('P(Y) = %s\n', mat2str(pY, 4));
    fprintf('E[X | Y = %g] = %.4f\n', [yv; xhat]);
    EX = sum(xv.*pX); EX2 = sum(xv.^2.*pX);
    mmse = EX2 - sum(xhat.^2.*pY);
    EY = sum(yv.*pY); EXY = xv'*P*yv';
    varX = EX2 - EX^2; varY = sum(yv.^2.*pY) - EY^2; covXY = EXY - EX*EY;
    lmse = varX - covXY^2/varY;
    fprintf('MMSE = E[X^2] - E[Xhat^2] = %.4f\n', mmse);
    fprintf('LMSE: a = %.4f  b = %.4f  MSE = %.4f\n', covXY/varY, EX - covXY/varY*EY, lmse);
end

% =====================================================================
% F. CONFIDENCE INTERVALS AND SAMPLE SIZE
% =====================================================================
function [CI, lower, upper] = ci_one_mean(xbar, s, n, conf, sigma)
% Two-sided CI, one-sided bounds, CI for sigma^2, PI. sigma = [] -> t, given -> z.
    alpha = 1 - conf;
    if isempty(sigma)
        c2 = t_inv(1-alpha/2, n-1); c1 = t_inv(1-alpha, n-1); se = s/sqrt(n);
        fprintf('t intervals, df = %d\n', n-1);
    else
        c2 = normal_inv(1-alpha/2); c1 = normal_inv(1-alpha); se = sigma/sqrt(n);
        fprintf('z intervals (sigma known)\n');
    end
    CI = xbar + [-1 1]*c2*se; lower = xbar - c1*se; upper = xbar + c1*se;
    fprintf('xbar = %.4f   s = %.4f   n = %d   SE = %.5f\n', xbar, s, n, se);
    fprintf('two-sided CI for mu      : [%.4f, %.4f]\n', CI);
    fprintf('lower bound (mu >= ...)  : %.4f\n', lower);
    fprintf('upper bound (mu <= ...)  : %.4f\n', upper);
    fprintf('CI for sigma^2           : [%.4f, %.4f]\n', ...
            (n-1)*s^2/chi2_inv(1-alpha/2, n-1), (n-1)*s^2/chi2_inv(alpha/2, n-1));
    fprintf('prediction interval (1 new value): [%.4f, %.4f]\n', xbar + [-1 1]*t_inv(1-alpha/2, n-1)*s*sqrt(1 + 1/n));
end

function n = n_for_mean_ci(E, sigma, conf)
% Smallest n so the CI half-width on the mean is <= E.
    n = ceil((normal_inv(1-(1-conf)/2)*sigma/E)^2);
    fprintf('n for mean = %d   (n = (z sigma / E)^2, rounded up)\n', n);
end

function n = n_for_prop_ci(E, conf, p_guess)
% Smallest n so the proportion CI half-width is <= E. p_guess = 0.5 if unknown.
    n = ceil(normal_inv(1-(1-conf)/2)^2*p_guess*(1-p_guess)/E^2);
    fprintf('n for proportion = %d   (n = z^2 p(1-p)/E^2, rounded up)\n', n);
end

function n = n_for_beta(mu0, mu1, sigma, alpha, beta_target, tail)
% Smallest n so beta <= beta_target when the true mean is mu1 (z test). Draws power curves.
    if strcmp(tail, 'both'), za = normal_inv(1-alpha/2); else, za = normal_inv(1-alpha); end
    zb = normal_inv(1 - beta_target);
    n = ceil(((za + zb)*sigma/abs(mu1 - mu0))^2);
    fprintf('required n = %d   (n = ((z_a + z_b) sigma / |mu1-mu0|)^2)\n', n);
    ns = [10 16 25 50 100]; m = linspace(mu0 - 1.5*sigma, mu0 + 1.5*sigma, 200);
    figure; hold on; grid on;
    for k = 1:numel(ns)
        shift = (m - mu0)/(sigma/sqrt(ns(k)));
        switch tail
            case 'both',  beta = normal_cdf(za - shift) - normal_cdf(-za - shift);
            case 'right', beta = normal_cdf(za - shift);
            case 'left',  beta = 1 - normal_cdf(-za - shift);
        end
        plot(m, 1 - beta, 'LineWidth', 1.3, 'DisplayName', sprintf('n=%d', ns(k)));
    end
    xlabel('true mean'); ylabel('power = 1 - \beta'); legend('Location', 'best');
end

% =====================================================================
% G. DATA CHECKS, POINT ESTIMATION, ANOVA, MONTE CARLO
% =====================================================================
function outliers = check_data(data)
% Summary stats, quartiles, 1.5 IQR outliers, histogram, normal probability plot.
    data = data(:); n = numel(data); s = sort(data);
    q = @(pp) interp1((1:n)'/n - 0.5/n, s, pp, 'linear', 'extrap');
    Q1 = q(0.25); Q3 = q(0.75); IQR = Q3 - Q1;
    fprintf('n=%d mean=%.4f median=%.4f std=%.4f var=%.4f min=%.4f max=%.4f\n', ...
            n, mean(data), median(data), std(data), var(data), min(data), max(data));
    fprintf('Q1=%.4f Q3=%.4f IQR=%.4f\n', Q1, Q3, IQR);
    outliers = data(data < Q1 - 1.5*IQR | data > Q3 + 1.5*IQR);
    fprintf('outliers (1.5 IQR rule): %s\n', mat2str(outliers', 5));
    figure; subplot(1,2,1); histogram(data, 8); title('histogram');
    subplot(1,2,2); plot(normal_inv(((1:n)' - 0.5)/n), s, 'o'); grid on;
    xlabel('standard normal quantile'); ylabel('sorted data'); title('normal probability plot');
end

function mom_and_ml(x)
% Method of moments and closed-form ML for common distributions. Moments use 1/n.
    x = x(:); n = numel(x);
    m1 = mean(x); m2 = mean(x.^2); sd = sqrt(m2 - m1^2);
    fprintf('mu1hat = %.4f   mu2hat = %.4f   sigmahat(1/n) = %.4f\n', m1, m2, sd);
    fprintf('\nMoM:\n');
    fprintf(' Uniform(a,b):   a = %.4f  b = %.4f\n', m1 - sqrt(3)*sd, m1 + sqrt(3)*sd);
    fprintf(' Normal:         mu = %.4f  sigma^2 = %.4f\n', m1, sd^2);
    fprintf(' Exponential:    lambda = %.4f\n', 1/m1);
    fprintf(' Gamma(k,theta): k = %.4f  theta = %.4f\n', m1^2/sd^2, sd^2/m1);
    fprintf(' Poisson:        lambda = %.4f\n', m1);
    fprintf('\nML:\n');
    fprintf(' Uniform(a,b):   a = min = %.4f  b = max = %.4f\n', min(x), max(x));
    fprintf('   (if the paper GIVES other ML formulas, e.g. b = (n+1)/n * max = %.4f, use those)\n', (n+1)/n*max(x));
    fprintf(' Normal:         mu = %.4f  sigma^2 (1/n) = %.4f\n', m1, mean((x - m1).^2));
    fprintf(' Exponential:    lambda = 1/mean = %.4f\n', 1/m1);
    L = log(x); vL = mean((L - mean(L)).^2);  % lognormal: only meaningful when all x > 0
    fprintf(' Lognormal:      mu = mean(ln x) = %.4f  sigma^2 = %.4f\n', mean(L), vL);
    fprintf('   var(mu_hat) ~ sigma^2/n = %.4f   var(sigma2_hat) ~ 2 sigma^4/n = %.4f\n', vL/n, 2*vL^2/n);
end

function theta = ml_numeric(logf, theta0, x)
% Maximise sum log f(theta, x_i) with fminsearch. Start theta0 from the MoM values.
    x = x(:);
    negLL = @(th) -sum(logf(th, x)) + 1e10*any(th <= 0);
    theta = fminsearch(negLL, theta0);
    fprintf('Numerical ML: theta = %s   logL = %.4f\n', mat2str(theta, 5), -negLL(theta));
end

function [F, pval] = anova_table(Y, alpha, design)
% Y: rows = blocks, columns = treatments. design = 'oneway' or 'block'.
    [b, k] = size(Y); N = b*k; G = mean(Y(:));
    SST  = sum((Y(:) - G).^2);
    SSTr = b*sum((mean(Y, 1) - G).^2);
    SSB  = k*sum((mean(Y, 2) - G).^2);
    if strcmp(design, 'block')
        SSE = SST - SSTr - SSB; dfE = (k-1)*(b-1);
    else
        SSE = SST - SSTr; dfE = N - k;
    end
    MSTr = SSTr/(k-1); MSE = SSE/dfE; F = MSTr/MSE;
    pval = 1 - f_cdf(F, k-1, dfE);
    fprintf('Source      SS        df    MS        F\n');
    fprintf('Treatment %9.4f %4d %9.4f %8.4f\n', SSTr, k-1, MSTr, F);
    if strcmp(design, 'block')
        fprintf('Blocks    %9.4f %4d %9.4f %8.4f\n', SSB, b-1, SSB/(b-1), (SSB/(b-1))/MSE);
    end
    fprintf('Error     %9.4f %4d %9.4f\n', SSE, dfE, MSE);
    fprintf('Total     %9.4f %4d\n', SST, N-1);
    fprintf('F crit = %.4f   p-value = %.4f\n', f_inv(1-alpha, k-1, dfE), pval);
    print_decision(pval < alpha);
end

function [bias, variance, mse] = monte_carlo(make_sample, estimator, true_value, n, M)
% M experiments of size n. Bias, variance, MSE of the estimator.
% Also the coverage of the 95% t-CI for the mean (meaningful when true_value is the mean).
    est = zeros(M, 1); covered = 0; tc = t_inv(0.975, n-1);
    for m = 1:M
        x = make_sample(n); est(m) = estimator(x);
        ci = mean(x) + [-1 1]*tc*std(x)/sqrt(n);
        covered = covered + (ci(1) <= true_value && true_value <= ci(2));
    end
    bias = mean(est) - true_value; variance = var(est); mse = mean((est - true_value).^2);
    fprintf('mean of estimates = %.4f  bias = %.4f  variance = %.5f  MSE = %.5f\n', mean(est), bias, variance, mse);
    fprintf('95%% t-CI coverage = %.3f (should be close to 0.95)\n', covered/M);
end
