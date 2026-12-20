%% ========================================================================
%  CE 362 / MATH 322  -  STATISTICS & INFERENCING  -  EXAM SKELETON CODE
%  ========================================================================
%
%  HOW TO USE THIS FILE
%  --------------------
%  * The file is split into SECTIONS (each starts with "%%").
%  * Click inside the section you need and press  Ctrl+Enter  (Run Section).
%    Do NOT press the big Run button - that runs everything.
%  * Every section already has data from a past paper in it, so you can run
%    it straight away and compare with the "EXPECTED" line to check it works.
%  * In the exam: replace only the lines marked   >>> INSERT ... HERE <<<
%    and the settings marked   >>> SET ... <<<   then run the section.
%
%  WHICH SECTION DO I NEED?
%    S1  Load data (.mat / Excel / typed in)
%    S2  One mean  (z if sigma known, t if not)  + CI + critical xbar
%    S3  Type-II error beta, power, OC curve (mean)
%    S4  One proportion  + CI + beta
%    S5  One variance (chi-square) + CI
%    S6  Two independent means (pooled t) + CI
%    S7  Paired t (before/after on same units)
%    S8  Two proportions (pooled z)
%    S9  Two variances (F test)
%    S10 Simple linear regression: line, CIs, slope test, CI mean, PI
%    S11 ANY least-squares model (polynomial, 1/x, x^3 only, ...) + compare
%        models + residual mean/std/histogram + validation on new points
%    S12 Choose polynomial order: training vs testing error
%    S13 LMSE from data (a*, b*), vector LMSE, two-sensor fusion
%    S14 Confidence intervals only (all types), one-sided bounds, sample size
%    S15 Binomial / exact proportion test (small n) + binomial probabilities
%    S16 Two means: z test (sigmas known) and Welch t (unequal variances)
%    S17 Sample size for a required beta (power) + power curves
%    S18 Data checks: summary stats, histogram, normal probability plot, outliers
%    S19 MMSE from a joint pdf f(x,y) numerically (c, f_Y, Xhat(y), MMSE, LMSE)
%    S20 Exponential / power / log models via log transform
%    S21 Method of moments and maximum likelihood (closed form + numerical)
%    S22 ANOVA: one-way and randomized block design
%    S23 Monte Carlo: bias, variance, MSE of an estimator; CI coverage
%
%  TAIL RULE (from the wording):
%    "more than / increased / exceeds"         -> 'right'
%    "less than / decreased / below"           -> 'left'
%    "differs / changed / exactly / deviates"  -> 'both'
%
%  Needs the Statistics Toolbox (normcdf, tinv, chi2inv, finv ...).
%  ========================================================================


%% S1  LOAD DATA  ---------------------------------------------------------
%  Pick ONE of the three options and comment out the others.

% Option A: .mat file (must be in the Current Folder, or give full path)
%   >>> INSERT FILE NAME HERE <<<
% load('Q3_MATLAB_data_Fall2024.mat')
% whos                      % <- ALWAYS run this: it shows the variable names

% Option B: Excel / csv file
%   >>> INSERT FILE NAME HERE <<<
% M = readmatrix('data.xlsx');   % numbers only, header row is skipped
% x = M(:,1);  y = M(:,2);        % >>> SET which column is which <<<

% Option C: type the data in directly (rows are fine, we fix shape later)
%   >>> INSERT DATA HERE <<<
% x = [ ... ];

% After loading, ALWAYS make data column vectors:
% x = x(:);  y = y(:);


%% S2  ONE-SAMPLE TEST OF A MEAN  (+ CI, critical xbar, p-value) ----------
clear; clc;

% >>> INSERT DATA HERE <<<   (leave empty [] if only summary numbers given)
data = [83.06 83.11 83.20 82.34 83.07 83.55 82.90 83.46 83.30 83.19 83.25 ...
        82.76 83.18 83.65 83.23 83.21 82.99 83.19 83.27 83.32 83.09 83.13];

% >>> SET THESE <<<
mu0   = 83;        % value in H0
alpha = 0.01;      % significance level
tail  = 'right';   % 'right' (Ha: mu>mu0), 'left' (mu<mu0), 'both' (mu~=mu0)
sigma = [];        % population sigma if GIVEN (-> z test). Leave [] for t test.

% If NO raw data, only summary numbers: fill these and keep data = []
xbar_given = [];   % e.g. 32.25
s_given    = [];   % sample std S (not variance!)  e.g. sqrt(0.077)
n_given    = [];   % e.g. 16

% ---- nothing below needs changing ----
if ~isempty(data)
    data = data(:);  n = numel(data);  xbar = mean(data);  s = std(data);
else
    n = n_given;  xbar = xbar_given;  s = s_given;
end

if isempty(sigma)                     % t test: sigma unknown
    se = s/sqrt(n);  df = n-1;  useT = true;
    fprintf('t test (sigma unknown), df = %d\n', df);
else                                  % z test: sigma known
    se = sigma/sqrt(n);  useT = false;
    fprintf('z test (sigma known)\n');
end
stat = (xbar - mu0)/se;

% critical value(s) and p-value
switch tail
    case 'right'
        if useT, c = tinv(1-alpha, df); p = 1 - tcdf(stat, df);
        else,    c = norminv(1-alpha);  p = 1 - normcdf(stat);  end
        reject = stat > c;   xbar_c = mu0 + c*se;
    case 'left'
        if useT, c = tinv(alpha, df);   p = tcdf(stat, df);
        else,    c = norminv(alpha);    p = normcdf(stat);      end
        reject = stat < c;   xbar_c = mu0 + c*se;
    case 'both'
        if useT, c = tinv(1-alpha/2, df); p = 2*(1 - tcdf(abs(stat), df));
        else,    c = norminv(1-alpha/2);  p = 2*(1 - normcdf(abs(stat))); end
        reject = abs(stat) > c;  xbar_c = mu0 + [-1 1]*c*se;
end

% two-sided (1-alpha) confidence interval for mu
if useT, CI = xbar + [-1 1]*tinv(1-alpha/2, df)*se;
else,    CI = xbar + [-1 1]*norminv(1-alpha/2)*se;  end

fprintf('n = %d   xbar = %.4f   s = %.4f   SE = %.5f\n', n, xbar, s, se);
fprintf('statistic = %.4f   critical value = %.4f   p-value = %.4f\n', stat, c, p);
fprintf('critical xbar (data units) = %s\n', mat2str(xbar_c, 6));
fprintf('%d%% CI for mu = [%.4f, %.4f]\n', round(100*(1-alpha)), CI(1), CI(2));
if reject, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% EXPECTED (MT-II 2023 Q1, right tail): t = 2.739, crit = 2.518, p = 0.0061, reject
% Write the conclusion in words about the actual problem!

% Prediction interval for ONE new observation (only if asked):
% PI = xbar + [-1 1]*tinv(1-alpha/2, n-1)*s*sqrt(1 + 1/n)


%% S3  TYPE-II ERROR (beta), POWER, OC CURVE for a mean -------------------
clear; clc;

% >>> SET THESE <<<
mu0   = 30;          % H0 value
sigma = 5;           % sigma (if only S is given, put S here)
n     = 16;
alpha = 0.01;
tail  = 'both';      % 'right', 'left' or 'both'  (same as the test!)
mu_true = [29 28];   % >>> INSERT the true mean(s) mu' asked about <<<
useT  = false;       % true = use t areas (only when sigma is really S and
                     % the solution uses t tables, like MT-II 2023 Q2)

% ---- nothing below needs changing ----
se = sigma/sqrt(n);  df = n-1;
if useT, q = @(a) tinv(a, df); F = @(z) tcdf(z, df);
else,    q = @(a) norminv(a);  F = @(z) normcdf(z);    end

switch tail
    case 'right', c = q(1-alpha);   lo = -Inf;          hi = mu0 + c*se;
    case 'left',  c = q(1-alpha);   lo = mu0 - c*se;    hi = Inf;
    case 'both',  c = q(1-alpha/2); lo = mu0 - c*se;    hi = mu0 + c*se;
end
% beta = P(xbar lands in the NON-rejection region [lo, hi] when mu = mu')
beta  = F((hi - mu_true)/se) - F((lo - mu_true)/se);
power = 1 - beta;

fprintf('non-rejection region for xbar: [%.4f, %.4f]\n', lo, hi);
for k = 1:numel(mu_true)
    fprintf('mu'' = %-8g  beta = %.4f   power = %.4f\n', mu_true(k), beta(k), power(k));
end
% EXPECTED (MT-II 2024 Q1): beta(29) = 0.9617, beta(28) = 0.8354

% OC curve (beta against the true mean)
m = linspace(mu0 - 4*se, mu0 + 4*se, 200);   % >>> change range if asked <<<
figure; plot(m, F((hi-m)/se) - F((lo-m)/se), 'LineWidth', 1.5); grid on;
xlabel('true mean \mu'''); ylabel('\beta'); title('OC curve');


%% S4  ONE PROPORTION  (+ CI + beta) -------------------------------------
clear; clc;

% >>> SET THESE <<<
x     = 205;      % number of "successes"  (if only phat given: x = phat*n)
n     = 740;
p0    = 0.3;      % H0 value
alpha = 0.05;
tail  = 'both';   % 'right', 'left', 'both'
p_true = [];      % >>> INSERT true p' values for beta, e.g. [0.65 0.60] <<<

% ---- nothing below needs changing ----
phat = x/n;
fprintf('check n*p0 = %.1f and n*q0 = %.1f (both should be >= 5)\n', n*p0, n*(1-p0));
se0  = sqrt(p0*(1-p0)/n);          % test uses p0 (H0 assumed true)
z    = (phat - p0)/se0;
switch tail
    case 'right', c = norminv(1-alpha);   p = 1 - normcdf(z);   reject = z > c;
                  pc = p0 + c*se0;
    case 'left',  c = norminv(1-alpha);   p = normcdf(z);       reject = z < -c;
                  pc = p0 - c*se0;
    case 'both',  c = norminv(1-alpha/2); p = 2*(1-normcdf(abs(z))); reject = abs(z) > c;
                  pc = p0 + [-1 1]*c*se0;
end
CI = phat + [-1 1]*norminv(1-alpha/2)*sqrt(phat*(1-phat)/n);   % CI uses phat

fprintf('phat = %.4f   z = %.4f   critical z = %.4f   p-value = %.4f\n', phat, z, c, p);
fprintf('critical proportion(s) = %s\n', mat2str(pc, 5));
fprintf('CI for p = [%.4f, %.4f]\n', CI(1), CI(2));
if reject, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% EXPECTED (MT-I 2022 Q2): phat = 0.2770, z = -1.364, p = 0.1727, fail to reject

% beta: area of the TRUE distribution (std uses p') inside non-rejection region
if ~isempty(p_true)
    sd = sqrt(p_true.*(1-p_true)/n);
    switch tail
        case 'right', beta = normcdf((pc - p_true)./sd);
        case 'left',  beta = 1 - normcdf((pc - p_true)./sd);
        case 'both',  beta = normcdf((pc(2)-p_true)./sd) - normcdf((pc(1)-p_true)./sd);
    end
    for k = 1:numel(p_true), fprintf('p'' = %.3f  beta = %.4f\n', p_true(k), beta(k)); end
end
% EXPECTED (MT-II 2024 Q4: p0=0.7, n=360, alpha=0.05, 'left', p_true=[0.65 0.6]):
%          beta = 0.3414, 0.0098


%% S5  ONE VARIANCE (chi-square) + CI -------------------------------------
clear; clc;

% >>> INSERT DATA HERE <<<   (or leave [] and fill s2_given, n_given)
data = [95 135 115 70 45 105 130 140 130 110 95 70 85 100 120]*1000;
s2_given = [];  n_given = [];

% >>> SET THESE <<<
sigma0sq = 199996164;   % H0 variance (if sigma0 given, square it!)
alpha    = 0.10;
tail     = 'both';      % 'right', 'left', 'both'

% ---- nothing below needs changing ----
if ~isempty(data), data = data(:); n = numel(data); s2 = var(data);
else, n = n_given; s2 = s2_given; end
df  = n-1;
chi = df*s2/sigma0sq;
switch tail
    case 'right', c = chi2inv(1-alpha, df); p = 1 - chi2cdf(chi, df); reject = chi > c;
    case 'left',  c = chi2inv(alpha, df);   p = chi2cdf(chi, df);     reject = chi < c;
    case 'both',  c = [chi2inv(alpha/2, df) chi2inv(1-alpha/2, df)];
                  p = 2*min(chi2cdf(chi, df), 1 - chi2cdf(chi, df));
                  reject = chi < c(1) || chi > c(2);
end
CI = [df*s2/chi2inv(1-alpha/2, df), df*s2/chi2inv(alpha/2, df)];   % for sigma^2

fprintf('n = %d   S^2 = %.4f   chi2 = %.4f   df = %d\n', n, s2, chi, df);
fprintf('critical value(s) = %s   p-value = %.3g\n', mat2str(c, 6), p);
fprintf('CI for sigma^2 = [%.6g, %.6g]   CI for sigma = [%.6g, %.6g]\n', CI, sqrt(CI));
if reject, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% EXPECTED (MT-I 2022 Q3): chi2 = 51.70, crit = [6.571 23.685], reject


%% S6  TWO INDEPENDENT MEANS (pooled t) + CI ------------------------------
clear; clc;

% >>> INSERT DATA HERE <<<  (group 1 and group 2)
x1 = [16.97 16.38 17.51 18.55 18.47 19.20 15.68 17.04 18.37 16.08 16.88 16.27];
x2 = [16.23 15.58 17.34 16.04 14.93 17.25 17.38 17.02 15.12 17.21 16.98 17.55];

% If only summary numbers are given, fill these instead (and set x1 = x2 = [])
m1 = []; s1 = []; n1 = [];   m2 = []; s2 = []; n2 = [];   % s = std, not var

% >>> SET THESE <<<
D0    = 0;        % hypothesised difference mu1 - mu2 (usually 0)
alpha = 0.10;
tail  = 'both';   % 'right' (mu1>mu2), 'left', 'both'

% ---- nothing below needs changing ----
if ~isempty(x1)
    x1 = x1(:); x2 = x2(:);
    n1 = numel(x1); n2 = numel(x2); m1 = mean(x1); m2 = mean(x2);
    s1 = std(x1);   s2 = std(x2);
end
df  = n1 + n2 - 2;
sp2 = ((n1-1)*s1^2 + (n2-1)*s2^2)/df;        % pooled variance
se  = sqrt(sp2*(1/n1 + 1/n2));
t   = ((m1 - m2) - D0)/se;
switch tail
    case 'right', c = tinv(1-alpha, df);   p = 1 - tcdf(t, df);         reject = t > c;
    case 'left',  c = tinv(alpha, df);     p = tcdf(t, df);             reject = t < c;
    case 'both',  c = tinv(1-alpha/2, df); p = 2*(1 - tcdf(abs(t), df)); reject = abs(t) > c;
end
CI = (m1 - m2) + [-1 1]*tinv(1-alpha/2, df)*se;

fprintf('mean1 = %.4f  var1 = %.4f   mean2 = %.4f  var2 = %.4f\n', m1, s1^2, m2, s2^2);
fprintf('Sp^2 = %.4f   Sp = %.4f   SE = %.4f   df = %d\n', sp2, sqrt(sp2), se, df);
fprintf('t = %.4f   critical = %.4f   p-value = %.4f\n', t, c, p);
fprintf('%d%% CI for mu1-mu2 = [%.4f, %.4f]\n', round(100*(1-alpha)), CI(1), CI(2));
if reject, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% EXPECTED (MT-II 2022 Q1): t = 1.724, crit = 1.717, p = 0.0987, CI = [0.003, 1.459]


%% S7  PAIRED t (same units measured twice) ------------------------------
clear; clc;

% >>> INSERT DATA HERE <<<  (same order of units in both!)
before = [2 4 1 3 4 2 2 3 1];
after  = [4 5 3 3 3 5 6 4 5];

% >>> SET THESE <<<
alpha = 0.05;
tail  = 'right';   % 'right' means after > before (because d = after - before)

% ---- nothing below needs changing ----
d = after(:) - before(:);  n = numel(d);  df = n-1;
dbar = mean(d);  sd = std(d);  se = sd/sqrt(n);
t = dbar/se;
switch tail
    case 'right', c = tinv(1-alpha, df);   p = 1 - tcdf(t, df);         reject = t > c;
    case 'left',  c = tinv(alpha, df);     p = tcdf(t, df);             reject = t < c;
    case 'both',  c = tinv(1-alpha/2, df); p = 2*(1 - tcdf(abs(t), df)); reject = abs(t) > c;
end
CI = dbar + [-1 1]*tinv(1-alpha/2, df)*se;
fprintf('d = %s\n', mat2str(d'));
fprintf('dbar = %.4f   Sd = %.4f   t = %.4f   critical = %.4f   p = %.4f\n', dbar, sd, t, c, p);
fprintf('CI for mean difference = [%.4f, %.4f]\n', CI);
if reject, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% EXPECTED (MT-II 2022 Q2): dbar = 1.778, t = 3.108, crit = 1.860, p = 0.0072


%% S8  TWO PROPORTIONS (pooled z) ----------------------------------------
clear; clc;

% >>> SET THESE <<<  (if phat given instead of x: x = phat*n)
x1 = 160;  n1 = 350;
x2 = 190;  n2 = 410;
alpha = 0.05;
tail  = 'both';    % 'right' (p1>p2), 'left', 'both'

% ---- nothing below needs changing ----
p1 = x1/n1;  p2 = x2/n2;
pbar = (x1 + x2)/(n1 + n2);                     % pool ONLY for the test
z = (p1 - p2)/sqrt(pbar*(1-pbar)*(1/n1 + 1/n2));
switch tail
    case 'right', c = norminv(1-alpha);   p = 1 - normcdf(z);         reject = z > c;
    case 'left',  c = norminv(1-alpha);   p = normcdf(z);             reject = z < -c;
    case 'both',  c = norminv(1-alpha/2); p = 2*(1 - normcdf(abs(z))); reject = abs(z) > c;
end
CI = (p1 - p2) + [-1 1]*norminv(1-alpha/2)*sqrt(p1*(1-p1)/n1 + p2*(1-p2)/n2);
fprintf('p1 = %.4f  p2 = %.4f  pbar = %.4f  z = %.4f  crit = %.4f  p = %.4g\n', ...
        p1, p2, pbar, z, c, p);
fprintf('CI for p1-p2 = [%.4f, %.4f]\n', CI);
if reject, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% EXPECTED (MT-II 2022 Q3a): z = -0.173, p = 0.863, fail to reject


%% S9  TWO VARIANCES (F test) --------------------------------------------
clear; clc;

% >>> INSERT DATA HERE <<<
x1 = [132 138 131 127 99 126 134 126 94 161 133 119 88];
x2 = [118 85 113 81 94 93 56 69 67 54 137];
% summary only? set x1 = x2 = [] and fill:
v1 = []; n1 = [];  v2 = []; n2 = [];   % v = sample VARIANCE

% >>> SET THESE <<<
alpha = 0.01;
tail  = 'both';    % 'right' (sigma1^2 > sigma2^2), 'left', 'both'

% ---- nothing below needs changing ----
if ~isempty(x1), n1 = numel(x1); n2 = numel(x2); v1 = var(x1(:)); v2 = var(x2(:)); end
d1 = n1-1;  d2 = n2-1;
F = v1/v2;
switch tail
    case 'right', c = finv(1-alpha, d1, d2); p = 1 - fcdf(F, d1, d2); reject = F > c;
    case 'left',  c = finv(alpha, d1, d2);   p = fcdf(F, d1, d2);     reject = F < c;
    case 'both',  c = [finv(alpha/2, d1, d2) finv(1-alpha/2, d1, d2)];
                  p = 2*min(fcdf(F, d1, d2), 1 - fcdf(F, d1, d2));
                  reject = F < c(1) || F > c(2);
end
fprintf('S1^2 = %.4f  S2^2 = %.4f  F = %.4f  df = (%d, %d)\n', v1, v2, F, d1, d2);
fprintf('critical value(s) = %s   p-value = %.4f\n', mat2str(c, 5), p);
if reject, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% EXPECTED (MT-II 2022 Q4): F = 0.560, crit = [0.197 5.661], p = 0.339


%% S10  SIMPLE LINEAR REGRESSION: line, CIs, slope test, CI mean, PI -----
clear; clc;

% >>> INSERT DATA HERE <<<   x = predictor, y = response
x = [4.9176 5.0208 4.5429 4.5573 5.0597 3.8910 5.8980 5.6039 5.8282 5.3003 ...
     6.2712 5.9592 5.0500 8.2464 6.6969 7.7841 9.0384 5.9894 7.5422 8.7951 ...
     6.0831 8.3607 8.1400 9.1416];
y = [25.9 29.5 27.9 25.9 29.9 29.9 30.9 28.9 35.9 31.5 31.0 30.9 30.0 36.9 ...
     41.9 40.5 43.9 37.5 37.9 44.5 37.9 38.9 36.9 45.8];

% >>> SET THESE <<<
alpha = 0.05;
x0    = 8;     % point for CI on mean response and prediction interval
b1_0  = 0;     % H0 value for the slope test (usually 0)

% ---- nothing below needs changing ----
x = x(:); y = y(:); n = numel(x); df = n-2;
Sxx = sum((x - mean(x)).^2);
Sxy = sum((x - mean(x)).*(y - mean(y)));
b1  = Sxy/Sxx;
b0  = mean(y) - b1*mean(x);
yhat = b0 + b1*x;   e = y - yhat;
SSE = sum(e.^2);    s2 = SSE/df;   tc = tinv(1-alpha/2, df);

se_b1 = sqrt(s2/Sxx);
se_b0 = sqrt(s2*(1/n + mean(x)^2/Sxx));
CI_b1 = b1 + [-1 1]*tc*se_b1;
CI_b0 = b0 + [-1 1]*tc*se_b0;
t_b1  = (b1 - b1_0)/se_b1;   p_b1 = 2*(1 - tcdf(abs(t_b1), df));

y0 = b0 + b1*x0;
CI_mean = y0 + [-1 1]*tc*sqrt(s2*(1/n + (x0 - mean(x))^2/Sxx));
PI      = y0 + [-1 1]*tc*sqrt(s2*(1 + 1/n + (x0 - mean(x))^2/Sxx));
R2 = 1 - SSE/sum((y - mean(y)).^2);

fprintf('n = %d  xbar = %.4f  ybar = %.4f  Sxx = %.4f  Sxy = %.4f\n', n, mean(x), mean(y), Sxx, Sxy);
fprintf('LINE: yhat = %.4f + %.4f x      (R^2 = %.4f)\n', b0, b1, R2);
fprintf('SSE = %.4f   sigma^2 hat = %.4f   t crit = %.4f\n', SSE, s2, tc);
fprintf('CI beta0 = [%.4f, %.4f]\nCI beta1 = [%.4f, %.4f]\n', CI_b0, CI_b1);
fprintf('slope test: t = %.4f  p = %.4g  (reject H0: beta1=%g if p < alpha)\n', t_b1, p_b1, b1_0);
fprintf('at x0 = %g: yhat = %.4f\n  CI mean response = [%.4f, %.4f]\n  PI new obs      = [%.4f, %.4f]\n', ...
        x0, y0, CI_mean, PI);
% EXPECTED (Final 2023 Q1): b0 = 13.3202, b1 = 3.3244, CI b0 = [7.987 18.654],
%   CI b1 = [2.515 4.134], CI mean = [38.12 41.71], PI = [33.52 46.31]

figure; scatter(x, y, 'filled'); hold on; grid on;
xs = linspace(min(x), max(x), 100)';
plot(xs, b0 + b1*xs, 'r', 'LineWidth', 1.5);
xlabel('x'); ylabel('y'); legend('data', 'fitted line', 'Location', 'best');


%% S11  ANY LEAST-SQUARES MODEL (polynomial, 1/x, y^3 only ...) + COMPARE -
%  Works for:  Xhat = c0 + c1*Y + c2*Y^2 ...   (estimate X from Y)
%         or:  Yhat = b0 + b1*x + b2*x^2 ...   (regression of Y on x)
%  The ONLY thing that changes between models is the list of COLUMNS of H.
clear; clc;

% ---- 1) DATA ----
% >>> INSERT DATA HERE <<<   (or load a .mat file, see S1, then run "whos")
%  inp = the variable you have / measure   (Y in estimation questions, x in regression)
%  out = the variable you want to predict  (X in estimation questions, y in regression)
inp = [5.00 6.00 3.40 2.70 10.00 9.70 9.55 3.05 8.15 6.20 2.90 6.35 4.60 ...
       5.80 7.40 3.60 7.85 8.80 7.00 5.45 9.10 10.20 4.10 3.95 2.45];
out = [1.582 1.822 1.057 0.500 2.236 2.386 2.294 0.558 2.166 1.866 0.653 ...
       1.930 1.562 1.737 2.088 1.137 2.179 2.112 1.800 1.501 2.303 2.310 ...
       1.194 1.144 0.123];
% e.g. for the .mat file of Final 2024 Q3:
%   load('Q3_MATLAB_data_Fall2024.mat');  inp = Y;  out = X;
inp = inp(:);  out = out(:);  N = numel(inp);

% ---- 2) MODELS ----  >>> EDIT: one cell entry per model asked <<<
%  Each model = a function that builds the columns of H from v.
%  ALWAYS use .^ and ./  (element-wise).  ones(size(v)) = the constant c0.
models = { ...
   @(v) [ones(size(v)) v v.^2], ...          % Model 1: c0 + c1 v + c2 v^2
   @(v) [ones(size(v)) 1./v]  ...            % Model 2: c0 + c1 (1/v)
};
names = {'quadratic', 'reciprocal 1/x'};     % >>> EDIT labels (same order) <<<
%  More examples you can paste in:
%   @(v) [ones(size(v)) v]                   straight line
%   @(v) [ones(size(v)) v v.^3]              c0 + c1 v + c3 v^3  (no v^2!)
%   @(v) [ones(size(v)) v v.^2 v.^3]         full cubic
%   @(v) [ones(size(v)) log(v)]              c0 + c1 ln v
%   @(v) v.^(p:-1:0)                         full polynomial of order p

% ---- 3) VALIDATION POINTS (optional) ----
% >>> INSERT new points not used in fitting, or leave [] <<<
inp_val = [7.0175 4.1186 2.6674];
out_val = [1.9609 1.3025 0.3578];
inp_val = inp_val(:);  out_val = out_val(:);

% ---- 4) FIT + REPORT (nothing to change) ----
nm = numel(models);  W = cell(nm,1);  SSE = zeros(nm,1);  SAE_val = nan(nm,1);
for k = 1:nm
    H    = models{k}(inp);
    W{k} = H \ out;                 % least squares  = inv(H'*H)*H'*out
    err  = H*W{k} - out;            % error = estimate - true
    SSE(k) = sum(err.^2);
    fprintf('\n--- Model %d: %s ---\n', k, names{k});
    fprintf('coefficients (same order as the columns of H):\n'); disp(W{k}');
    fprintf('SSE = %.4f   MSE = SSE/N = %.4f   error mean = %.2e   error std = %.4f\n', ...
            SSE(k), SSE(k)/N, mean(err), std(err));
    figure; subplot(1,2,1); plot(inp, err, 'o'); grid on; hold on; plot(xlim, [0 0], 'k-');
    xlabel('input'); ylabel('error'); title(['error vs input: ' names{k}]);
    subplot(1,2,2); hist(err, 8); title(['error histogram: ' names{k}]);
    if ~isempty(inp_val)
        ev = models{k}(inp_val)*W{k} - out_val;
        SAE_val(k) = sum(abs(ev));
        fprintf('validation errors: %s   sum|e| = %.4f   sum e^2 = %.4g\n', ...
                mat2str(ev', 4), SAE_val(k), sum(ev.^2));
    end
end
[~, best] = min(SSE);
fprintf('\nSmallest SSE on fitting data: Model %d (%s)\n', best, names{best});
if ~isempty(inp_val)
    [~, bestv] = min(SAE_val);
    fprintf('Smallest validation error:    Model %d (%s)\n', bestv, names{bestv});
end
% EXPECTED (windmill): quadratic [-1.1559 0.7229 -0.0381], reciprocal [2.9789 -6.9345]
%           validation sum|e| = 0.3501 vs 0.0585 -> reciprocal better
% REMEMBER when writing the answer:
%  - error mean is always ~0 when the model has a constant column
%  - "Gaussian?" -> look at histogram (bell shape) + no pattern vs input
%  - a bigger model always has smaller/equal SSE on fitting data; prefer the
%    simpler model if the gain is tiny

% Plot data + all fitted curves
[vs, idx] = sort(inp);
figure; plot(inp, out, '.', 'Color', [0.6 0.6 0.6], 'MarkerSize', 12); hold on; grid on;
for k = 1:nm, plot(vs, models{k}(vs)*W{k}, 'LineWidth', 1.5); end
legend(['data', names], 'Location', 'best'); xlabel('input'); ylabel('output');

% Transformed scatter (e.g. "plot Y against z = 1/x")  >>> EDIT transform <<<
figure; plot(1./inp, out, 'o'); grid on; xlabel('z = 1/x'); ylabel('Y');


%% S12  CHOOSE POLYNOMIAL ORDER: training vs testing error ---------------
clear; clc;

% >>> INSERT DATA HERE <<<  (inp = Y measured, out = X to estimate)
%  If the question gives separate training/testing sets, fill the 4 vectors
%  directly and set splitMe = false.
rng(3);                                  % demo data only - DELETE in exam
Xall = 100*rand(60,1);  Yall = 0.01*Xall.^3 + Xall + 10 + 500*randn(60,1);
inp = Yall;  out = Xall;

splitMe = true;      % true = split inp/out randomly
Ntr     = 30;        % >>> SET number of training samples <<<
pmax    = 7;         % >>> SET highest order to try <<<

% ---- nothing below needs changing ----
if splitMe
    idx = randperm(numel(inp));
    tr = idx(1:Ntr);  te = idx(Ntr+1:end);
    inp_tr = inp(tr); out_tr = out(tr); inp_te = inp(te); out_te = out(te);
end
inp_tr = inp_tr(:); out_tr = out_tr(:); inp_te = inp_te(:); out_te = out_te(:);
% scale input to avoid badly conditioned H for high orders (does not change fits)
sc = max(abs(inp_tr));
MSEtr = zeros(pmax,1); MSEte = zeros(pmax,1);
for p = 1:pmax
    Htr = (inp_tr/sc).^(p:-1:0);   Hte = (inp_te/sc).^(p:-1:0);
    Wp  = Htr \ out_tr;                       % fit on TRAINING data only
    MSEtr(p) = mean((out_tr - Htr*Wp).^2);
    MSEte(p) = mean((out_te - Hte*Wp).^2);
end
disp('   order    MSE_train    MSE_test');
disp([(1:pmax)' MSEtr MSEte]);
[~, p_opt] = min(MSEte);
fprintf('Optimal order (smallest testing error): p = %d\n', p_opt);
figure; plot(1:pmax, MSEtr, '-o', 1:pmax, MSEte, '-s', 'LineWidth', 1.5); grid on;
xlabel('order p'); ylabel('MSE'); legend('training', 'testing');
% Explain: training error always falls; testing error falls then rises
% (overfitting); optimal order = minimum testing error.


%% S13  LMSE FROM DATA (a*, b*), VECTOR LMSE, TWO-SENSOR FUSION -----------
clear; clc;

% ---- (a) scalar LMSE  Xhat = a*Y + b  from data or moments ----
% >>> INSERT DATA HERE <<<  (X = quantity to estimate, Y = observation)
rng(2);  X = 2 + 2*randn(10000,1);  Y = X + randn(10000,1);   % demo: sigmaX^2=4, sigmaV^2=1
X = X(:); Y = Y(:);
varX  = var(X);  varY = var(Y);                         % sample variances
covXY = sum((X-mean(X)).*(Y-mean(Y)))/(numel(X)-1);      % sample covariance
a = covXY/varY;
b = mean(X) - a*mean(Y);
lmmse = varX - covXY^2/varY;
fprintf('a* = %.4f   b* = %.4f   LMMSE (theory form) = %.4f   empirical MSE = %.4f\n', ...
        a, b, lmmse, mean((X - (a*Y + b)).^2));
% EXPECTED (demo): a ~ 0.8, b ~ 0.4, LMMSE ~ 0.8
% If MOMENTS are given instead of data, just type them:
%   muX=..; muY=..; varX=..; varY=..; covXY=..;
%   a = covXY/varY;  b = muX - a*muY;  lmmse = varX - covXY^2/varY;

% ---- (b) vector LMSE  Xhat = A*Y + b ----
% >>> INSERT covariance matrices / means <<<  (here: X scalar, Y = [Y1;Y2])
varX = 4;  s1 = 1;  s2 = 4;                % sensor noise variances
CXY  = [varX varX];                        % cov(X, [Y1 Y2])
CYY  = [varX+s1 varX; varX varX+s2];       % cov of [Y1;Y2]
muX = 2;  muY = [2; 2];
A  = CXY/CYY;                              % = CXY*inv(CYY)
bv = muX - A*muY;
Cerr = varX - CXY/CYY*CXY';
fprintf('A = %s   b = %.4f   error variance = %.4f\n', mat2str(A, 4), bv, Cerr);
y_obs = [10; 12];                          % >>> INSERT readings <<<
fprintf('estimate for readings %s : %.4f\n', mat2str(y_obs'), A*y_obs + bv);

% ---- (c) two-sensor fusion with no prior (inverse-variance weights) ----
w = (1./[s1 s2]) / sum(1./[s1 s2]);
fprintf('fusion weights = %s   Xhat = %.4f   error var = %.4f\n', ...
        mat2str(w, 4), w*y_obs, 1/sum(1./[s1 s2]));
% EXPECTED: weights [0.8 0.2], Xhat = 10.4, error var = 0.8


%% S14  CONFIDENCE INTERVALS ONLY (all types) + one-sided bounds + sample size
clear; clc;

% >>> INSERT DATA HERE <<<  (or leave [] and fill the summary numbers)
data  = [48.81 44.16 46.67 41.39 52.10 34.31 48.84 38.41 42.52 49.62 ...
         55.29 50.48 44.66 43.64 43.46 42.78 45.38 45.61 53.51 36.26];
xbar_given = [];  s_given = [];  n_given = [];

% >>> SET THESE <<<
conf  = 0.95;     % confidence level (0.90, 0.95, 0.99)
sigma = [];       % population sigma if GIVEN, else []

% ---- nothing below needs changing ----
alpha = 1 - conf;
if ~isempty(data), data = data(:); n = numel(data); xbar = mean(data); s = std(data);
else, n = n_given; xbar = xbar_given; s = s_given; end

if isempty(sigma)
    c2 = tinv(1-alpha/2, n-1);  c1 = tinv(1-alpha, n-1);  se = s/sqrt(n);
    fprintf('t intervals, df = %d\n', n-1);
else
    c2 = norminv(1-alpha/2);    c1 = norminv(1-alpha);    se = sigma/sqrt(n);
    fprintf('z intervals (sigma known)\n');
end
fprintf('xbar = %.4f   s = %.4f   n = %d   SE = %.5f\n', xbar, s, n, se);
fprintf('two-sided CI for mu      : [%.4f, %.4f]\n', xbar - c2*se, xbar + c2*se);
fprintf('lower bound (mu >= ...)  : %.4f\n', xbar - c1*se);
fprintf('upper bound (mu <= ...)  : %.4f\n', xbar + c1*se);
fprintf('CI for sigma^2           : [%.4f, %.4f]\n', ...
        (n-1)*s^2/chi2inv(1-alpha/2, n-1), (n-1)*s^2/chi2inv(alpha/2, n-1));
fprintf('prediction interval (1 new value): [%.4f, %.4f]\n', ...
        xbar - tinv(1-alpha/2, n-1)*s*sqrt(1+1/n), xbar + tinv(1-alpha/2, n-1)*s*sqrt(1+1/n));
% EXPECTED (Lahore n=20, 95%): CI mu = [42.825, 47.965]

% ---- sample size for a given margin of error E ----
E   = 1;          % >>> SET margin of error for the MEAN (same units as data) <<<
sig_for_n = 5;    % >>> SET sigma (or S) <<<
E_p = 0.03;       % >>> SET margin of error for a PROPORTION (e.g. 0.03) <<<
p_guess = 0.5;    % >>> SET p guess (0.5 if unknown) <<<
fprintf('n for mean       = %d\n', ceil((norminv(1-alpha/2)*sig_for_n/E)^2));
fprintf('n for proportion = %d\n', ceil(norminv(1-alpha/2)^2*p_guess*(1-p_guess)/E_p^2));
% EXPECTED: n for mean = 97 (sigma 5, E 1, 95%)


%% S15  BINOMIAL / EXACT PROPORTION TEST (small n) + binomial probabilities
clear; clc;

% >>> SET THESE <<<
x     = 3;        % successes
n     = 20;       % trials
p0    = 0.3;      % H0 value
alpha = 0.05;
tail  = 'left';   % 'right' (p>p0), 'left' (p<p0), 'both'

% ---- nothing below needs changing ----
fprintf('n*p0 = %.1f, n*(1-p0) = %.1f  -> if either < 5 use THIS exact test\n', n*p0, n*(1-p0));
switch tail
    case 'right', p = 1 - binocdf(x-1, n, p0);           % P(X >= x)
    case 'left',  p = binocdf(x, n, p0);                 % P(X <= x)
    case 'both',  p = min(1, 2*min(binocdf(x, n, p0), 1 - binocdf(x-1, n, p0)));
end
fprintf('phat = %.4f   exact binomial p-value = %.4f\n', x/n, p);
if p < alpha, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% normal approximation for comparison
z = (x - n*p0)/sqrt(n*p0*(1-p0));
fprintf('normal approx: z = %.4f\n', z);

% binomial probabilities you may be asked for
k = 5;            % >>> SET k <<<
fprintf('P(X = %d) = %.4f   P(X <= %d) = %.4f   P(X >= %d) = %.4f\n', ...
        k, binopdf(k, n, p0), k, binocdf(k, n, p0), k, 1 - binocdf(k-1, n, p0));
fprintf('mean = n p = %.3f   variance = n p (1-p) = %.3f\n', n*p0, n*p0*(1-p0));
% EXPECTED: p-value = P(X<=3 | n=20, p=0.3) = 0.1071, fail to reject


%% S16  TWO MEANS: z test (sigmas known) and Welch t (variances NOT equal) -
clear; clc;

% >>> INSERT DATA HERE <<<  (or summary numbers below)
x1 = [16.97 16.38 17.51 18.55 18.47 19.20 15.68 17.04 18.37 16.08 16.88 16.27];
x2 = [16.23 15.58 17.34 16.04 14.93 17.25 17.38 17.02 15.12 17.21 16.98 17.55];
m1 = []; s1 = []; n1 = [];  m2 = []; s2 = []; n2 = [];   % s = std

% >>> SET THESE <<<
sig1 = [];  sig2 = [];   % population sigmas if GIVEN (-> z test), else []
D0 = 0;  alpha = 0.10;  tail = 'both';

% ---- nothing below needs changing ----
if ~isempty(x1)
    x1 = x1(:); x2 = x2(:); n1 = numel(x1); n2 = numel(x2);
    m1 = mean(x1); m2 = mean(x2); s1 = std(x1); s2 = std(x2);
end
if ~isempty(sig1)                                   % z test
    se = sqrt(sig1^2/n1 + sig2^2/n2);  stat = (m1-m2-D0)/se;
    F = @(v) normcdf(v);  Q = @(a) norminv(a);  disp('z test (sigmas known)');
else                                                % Welch t
    se = sqrt(s1^2/n1 + s2^2/n2);  stat = (m1-m2-D0)/se;
    df = (s1^2/n1 + s2^2/n2)^2 / ((s1^2/n1)^2/(n1-1) + (s2^2/n2)^2/(n2-1));
    F = @(v) tcdf(v, df);  Q = @(a) tinv(a, df);
    fprintf('Welch t test, df = %.2f\n', df);
end
switch tail
    case 'right', c = Q(1-alpha);   p = 1 - F(stat);
    case 'left',  c = Q(alpha);     p = F(stat);
    case 'both',  c = Q(1-alpha/2); p = 2*(1 - F(abs(stat)));
end
CI = (m1-m2) + [-1 1]*Q(1-alpha/2)*se;
fprintf('stat = %.4f   critical = %.4f   p = %.4f   CI = [%.4f, %.4f]\n', stat, c, p, CI);
if p < alpha, disp('DECISION: Reject H0'), else, disp('DECISION: Fail to reject H0'), end
% EXPECTED (wages, Welch): t = 1.724, df = 21.24, p = 0.0992


%% S17  SAMPLE SIZE FOR A GIVEN beta (power), and power curve -------------
clear; clc;

% >>> SET THESE <<<
mu0 = 30;  mu1 = 28;  sigma = 5;  alpha = 0.01;
beta_target = 0.10;     % want beta <= this (power >= 1 - beta)
tail = 'both';          % 'both' or one-sided ('right'/'left')

% ---- nothing below needs changing ----
d = abs(mu1 - mu0);
if strcmp(tail, 'both'), za = norminv(1-alpha/2); else, za = norminv(1-alpha); end
zb = norminv(1-beta_target);
n_req = ceil(((za + zb)*sigma/d)^2);
fprintf('required n = %d   (formula n = ((z_a + z_b) sigma / |mu1-mu0|)^2)\n', n_req);
% power curve for several n
ns = [10 16 25 50 100];  m = linspace(mu0-3, mu0+3, 200);
figure; hold on; grid on;
for k = 1:numel(ns)
    se = sigma/sqrt(ns(k));
    if strcmp(tail,'both')
        b = normcdf(za - (m-mu0)/se) - normcdf(-za - (m-mu0)/se);
    elseif strcmp(tail,'right'), b = normcdf(za - (m-mu0)/se);
    else, b = 1 - normcdf(-za - (m-mu0)/se); end
    plot(m, 1-b, 'LineWidth', 1.3);
end
xlabel('true mean'); ylabel('power = 1 - \beta'); legend(strcat('n=', strtrim(cellstr(num2str(ns'))))');
% EXPECTED: n = 93 for mu0=30, mu1=28, sigma=5, alpha=0.01 two-tailed, beta=0.10


%% S18  DATA CHECKS: summary, histogram, normal probability plot, outliers
clear; clc;

% >>> INSERT DATA HERE <<<
data = [59.37 61.56 61.66 58.57 55.45 61.02 58.02 57.52 62.15 62.82 ...
        54.04 50.74 54.74 61.99 59.74 58.39 52.86 52.40 62.43 54.60];

% ---- nothing below needs changing ----
data = data(:); n = numel(data); s = sort(data);
q = @(pp) interp1((1:n)'/n - 0.5/n, s, pp, 'linear', 'extrap');   % simple quantiles
Q1 = q(0.25); Q3 = q(0.75); IQR = Q3 - Q1;
fprintf('n=%d mean=%.4f median=%.4f std=%.4f var=%.4f min=%.4f max=%.4f\n', ...
        n, mean(data), median(data), std(data), var(data), min(data), max(data));
fprintf('Q1=%.4f Q3=%.4f IQR=%.4f\n', Q1, Q3, IQR);
out = data(data < Q1 - 1.5*IQR | data > Q3 + 1.5*IQR);
fprintf('outliers (1.5 IQR rule): %s\n', mat2str(out', 5));
figure; subplot(1,2,1); hist(data, 8); title('histogram');
% normal probability plot: straight line => data look normal
subplot(1,2,2); plot(norminv(((1:n)'-0.5)/n), s, 'o'); grid on;
xlabel('standard normal quantile'); ylabel('sorted data'); title('normal probability plot');
% Write: "points lie close to a straight line, so normality is reasonable".


%% S19  MMSE FROM A JOINT PDF (numerical) + Monte Carlo check -------------
%  Use when the question gives f_XY(x,y) (or f_X and f_Y|X) and asks for
%  Xhat = E[X|Y=y], the MMSE, sigma_Xhat^2 etc. Works for ANY region.
clear; clc;

% >>> SET THE JOINT PDF (without the constant c) AND ITS REGION <<<
g    = @(x,y) 2*ones(size(x));            % joint pdf shape (here f = 2)
inR  = @(x,y) (y >= 0) & (y <= x) & (x <= 1);   % region where f > 0
xlim_ = [0 1];   ylim_ = [0 1];          % box that contains the region
y_query = 0.4;                           % >>> y value(s) where Xhat is wanted <<<

% ---- nothing below needs changing ----
Ng = 1001;
xv = linspace(xlim_(1), xlim_(2), Ng);  yv = linspace(ylim_(1), ylim_(2), Ng);
[XX, YY] = meshgrid(xv, yv);              % rows = y, columns = x
Fv = g(XX, YY).*inR(XX, YY);
c  = 1/trapz(yv, trapz(xv, Fv, 2));       % normalising constant
Fv = c*Fv;
fY = trapz(xv, Fv, 2);                    % f_Y(y) (column, one per y)
fX = trapz(yv, Fv, 1);                    % f_X(x)
EXgY = trapz(xv, Fv.*XX, 2)./fY;          % Xhat(y) = E[X|Y=y]
muX  = trapz(xv, xv.*fX);   varX = trapz(xv, xv.^2.*fX) - muX^2;
ok   = fY > 1e-9;
varXh = trapz(yv(ok), (EXgY(ok)'.^2).*fY(ok)') - muX^2;
fprintf('c = %.4f   E[X] = %.4f   var X = %.4f\n', c, muX, varX);
fprintf('var(Xhat) = %.4f   MMSE = var X - var Xhat = %.4f\n', varXh, varX - varXh);
for k = 1:numel(y_query)
    fprintf('Xhat(y = %.3f) = %.4f\n', y_query(k), interp1(yv(ok), EXgY(ok), y_query(k)));
end
figure; plot(yv(ok), EXgY(ok), 'LineWidth', 1.5); grid on; xlabel('y'); ylabel('E[X|Y=y]');
% EXPECTED (f = 2 on 0<=y<=x<=1): c = 1, Xhat(0.4) = 0.7, MMSE = 1/24 = 0.0417
% (numerical integration, so expect tiny differences like 0.999 or 0.6998)

% LMSE for the same pdf (compare with MMSE)
muY = trapz(yv, yv'.*fY);  varY = trapz(yv, (yv'.^2).*fY) - muY^2;
EXY = trapz(yv, trapz(xv, Fv.*XX.*YY, 2));
covXY = EXY - muX*muY;  a = covXY/varY;  b = muX - a*muY;
fprintf('LMSE: a* = %.4f  b* = %.4f  LMMSE = %.4f\n', a, b, varX - covXY^2/varY);


%% S20  EXPONENTIAL / POWER / LOG MODELS via log transform ---------------
clear; clc;

% >>> INSERT DATA HERE <<<  (all y > 0 for log; all x > 0 for power)
x = [1 2 3 4 5 6 7 8];
y = [2.9 4.4 6.8 9.9 15.1 22.0 33.5 49.0];
model = 'exp';    % >>> 'exp'  : y = a e^(b x)    (fit ln y = ln a + b x)
                  %     'power': y = a x^b        (fit ln y = ln a + b ln x)
                  %     'log'  : y = a + b ln x   (fit y on ln x)

% ---- nothing below needs changing ----
x = x(:); y = y(:); n = numel(x);
switch model
    case 'exp',   H = [ones(n,1) x];      t = log(y);
    case 'power', H = [ones(n,1) log(x)]; t = log(y);
    case 'log',   H = [ones(n,1) log(x)]; t = y;
end
w = H \ t;
if any(strcmp(model, {'exp','power'})), a = exp(w(1)); else, a = w(1); end
b = w(2);
switch model
    case 'exp',   yh = a*exp(b*x);  fprintf('y = %.4f e^(%.4f x)\n', a, b);
    case 'power', yh = a*x.^b;      fprintf('y = %.4f x^%.4f\n', a, b);
    case 'log',   yh = a + b*log(x); fprintf('y = %.4f + %.4f ln x\n', a, b);
end
fprintf('SSE (original scale) = %.4f   R^2 = %.4f\n', sum((y-yh).^2), 1 - sum((y-yh).^2)/sum((y-mean(y)).^2));
figure; plot(x, y, 'o', x, yh, '-', 'LineWidth', 1.3); grid on; legend('data', 'fit');
% EXPECTED (demo, exp): y ~ 1.99 e^(0.40 x)


%% S21  METHOD OF MOMENTS and MAXIMUM LIKELIHOOD -------------------------
clear; clc;

% >>> INSERT DATA HERE <<<
x = [5 6 8 8 12 12 13 14 18 18];
x = x(:); n = numel(x);
m1 = mean(x);  m2 = mean(x.^2);  sd = sqrt(m2 - m1^2);   % NOTE: 1/n moments
fprintf('mu1hat = %.4f   mu2hat = %.4f   sigmahat(1/n) = %.4f\n', m1, m2, sd);

% --- Method of moments (match E[X], E[X^2]) ---
fprintf('\nMoM:\n');
fprintf(' Uniform(a,b):  a = %.4f  b = %.4f\n', m1 - sqrt(3)*sd, m1 + sqrt(3)*sd);
fprintf(' Normal:        mu = %.4f  sigma^2 = %.4f\n', m1, sd^2);
fprintf(' Exponential:   lambda = %.4f\n', 1/m1);
fprintf(' Gamma(k,theta): k = %.4f  theta = %.4f\n', m1^2/sd^2, sd^2/m1);
fprintf(' Poisson:       lambda = %.4f\n', m1);

% --- Maximum likelihood (closed forms) ---
fprintf('\nML:\n');
fprintf(' Uniform(a,b):  a = min = %.4f  b = max = %.4f\n', min(x), max(x));
fprintf('   (if the paper GIVES other ML formulas, e.g. b = (n+1)/n * max = %.4f, use those)\n', (n+1)/n*max(x));
fprintf(' Normal:        mu = %.4f  sigma^2 (1/n) = %.4f\n', m1, mean((x-m1).^2));
fprintf(' Exponential:   lambda = 1/mean = %.4f\n', 1/m1);
if all(x > 0)
    L = log(x);
    fprintf(' Lognormal:     mu = mean(ln x) = %.4f  sigma^2 = %.4f\n', mean(L), mean((L-mean(L)).^2));
    fprintf('   var(mu_hat) ~ sigma^2/n = %.4f   var(sigma2_hat) ~ 2 sigma^4/n = %.4f\n', ...
            mean((L-mean(L)).^2)/n, 2*mean((L-mean(L)).^2)^2/n);
end

% --- Numerical ML for ANY pdf (when no closed form) ---
%  >>> WRITE the log-likelihood of ONE observation as a function of theta <<<
%  example: gamma(k, theta):  log f = (k-1)ln x - x/theta - ln Gamma(k) - k ln theta
logf = @(th, x) (th(1)-1)*log(x) - x/th(2) - gammaln(th(1)) - th(1)*log(th(2));
th0  = [m1^2/sd^2, sd^2/m1];                 % start from MoM values
negLL = @(th) -sum(logf(th, x)) + 1e10*any(th <= 0);
th_ml = fminsearch(negLL, th0);
fprintf('\nNumerical ML (gamma): k = %.4f  theta = %.4f   logL = %.4f\n', th_ml, -negLL(th_ml));
% EXPECTED (Final 2024 Q1 data): MoM uniform a = 3.84, b = 18.96


%% S22  ANOVA: one-way and randomized block design -----------------------
clear; clc;

% >>> INSERT DATA HERE <<<  rows = blocks (e.g. travellers), columns = treatments
Y = [80 76 79 82; 83 81 85 80; 70 72 75 78; 90 88 86 89; 76 78 81 75];
alpha = 0.05;
design = 'block';   % 'oneway' (ignore rows) or 'block' (rows are blocks)

% ---- nothing below needs changing ----
[b, k] = size(Y);  N = b*k;  G = mean(Y(:));
SST  = sum((Y(:) - G).^2);
SSTr = b*sum((mean(Y,1) - G).^2);              % treatments (columns)
SSB  = k*sum((mean(Y,2) - G).^2);              % blocks (rows)
if strcmp(design, 'block')
    SSE = SST - SSTr - SSB;  dfE = (k-1)*(b-1);
else
    SSE = SST - SSTr;        dfE = N - k;  SSB = NaN;
end
MSTr = SSTr/(k-1);  MSE = SSE/dfE;  F = MSTr/MSE;
p = 1 - fcdf(F, k-1, dfE);  Fc = finv(1-alpha, k-1, dfE);
fprintf('Source      SS        df    MS        F\n');
fprintf('Treatment %9.4f %4d %9.4f %8.4f\n', SSTr, k-1, MSTr, F);
if strcmp(design,'block'), fprintf('Blocks    %9.4f %4d %9.4f %8.4f\n', SSB, b-1, SSB/(b-1), (SSB/(b-1))/MSE); end
fprintf('Error     %9.4f %4d %9.4f\n', SSE, dfE, MSE);
fprintf('Total     %9.4f %4d\n', SST, N-1);
fprintf('F crit = %.4f   p-value = %.4f\n', Fc, p);
if p < alpha, disp('DECISION: Reject H0 (treatment means differ)'), else, disp('DECISION: Fail to reject H0'), end
% (unequal group sizes for one-way: use anova1(values, groups) in MATLAB)


%% S23  MONTE CARLO: bias, variance, MSE of an estimator; CI coverage -----
clear; clc;

% >>> SET THESE <<<
M = 10000;  n = 20;          % number of experiments, sample size
mu = 5;  sigma = 2;          % true parameters
gen = @(n) mu + sigma*randn(n,1);       % >>> data generator (edit distribution) <<<
est = @(x) mean(x);                     % >>> estimator to study <<<
true_val = mu;                          % >>> true value of what it estimates <<<

% ---- nothing below needs changing ----
th = zeros(M,1);  cover = 0;
for m = 1:M
    x = gen(n);  th(m) = est(x);
    ci = mean(x) + [-1 1]*tinv(0.975, n-1)*std(x)/sqrt(n);
    cover = cover + (ci(1) <= mu && mu <= ci(2));
end
fprintf('mean of estimates = %.4f  bias = %.4f  variance = %.5f  MSE = %.5f\n', ...
        mean(th), mean(th) - true_val, var(th), mean((th - true_val).^2));
fprintf('95%% t-CI coverage = %.3f (should be close to 0.95)\n', cover/M);
figure; hist(th, 40); title('sampling distribution of the estimator');
