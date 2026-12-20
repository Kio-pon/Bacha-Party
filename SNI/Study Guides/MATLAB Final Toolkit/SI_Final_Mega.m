%% CE 362 Statistics and Inferencing: Final Exam Mega Toolkit (Fall 2026)
% One file for the whole exam: data handling, regression and model fitting, confidence intervals, hypothesis tests with Type II error, LMSE/MMSE. Method of moments and ML are kept in Section 14 for reference only: Sir said on 11 Dec they are not coming.
% Every function prints a numbered, step-by-step solution and the conclusion in words (Sir marks the explanation). No toolbox is needed. The .mlx and the .m hold the same code, so open either one.
%
% HOW TO USE THIS FILE
% 1. Put this file and the exam data file (.mat, .csv or .xlsx) in the same folder. In MATLAB, make that folder the Current Folder.
% 2. Click inside Section 0 and press Ctrl+Enter (Run Section). Do not press Run (F5): it runs every worked example and floods the output.
% 3. Find your question type in the list below and jump to that section (Ctrl+F the section title, for example "11. One-sample").
% 4. Change only the data lines: the x = [...], y = [...] vectors or the numbers in the function call. Keep the function names as they are.
%    Or go to Section 16, uncomment the line you need, fill in the numbers and run that section instead.
% 5. Press Ctrl+Enter in that section. Each function prints Step 1, Step 2, ... then "Observations" or a conclusion sentence.
% 6. Copy the steps, the numbers and the observation sentences into your answer. Sir marks the reasoning, not just the final number.
%
% WHICH SECTION FOR WHICH QUESTION
% - Section 0, not sure which test statistic to use: testSelector, criticalTable.
% - Section 1, a data file to load, clean and describe: loadData, showData, dropMissing, describeData, dataObservations.
% - Section 2, fit given models and compare MSE (Final 2024 Q3): fitTerms, compareModels, plotFits, residualAnalysis.
% - Section 3, simple linear regression with intervals: regress_simple.
% - Section 4, two models plus validation data (Final 2023 Q2): fitPoly, fitReciprocal, validateModels.
% - Section 5, outliers by standardized residuals: removeOutliers.
% - Section 6, line vs exponential vs power law, MSE split into bias and variance: fitPoly, fitExp, fitPower, biasVariance, compareModels.
% - Section 7, sinusoid and harmonics: fitSinusoid, estimateF0.
% - Section 8, model order by training and testing error: splitData, chooseOrder.
% - Section 9, nonlinear least squares: fitNonlinear.
% - Section 10, confidence intervals and sample size: ci_mean_z, ci_mean_t, ci_var_chi2, ci_prop, n_for_ci_mean.
% - Section 11, one-sample tests and Type II error beta: ztest_mean, ttest_mean_data, chi2test_var, ztest_prop, beta_prop.
% - Section 12, two-sample tests: ztest_2mean, ttest_2pooled_data, ttest_paired_data, ftest_2var_data.
% - Section 13, LMSE, vector LMSE, MMSE: lmse_moments, lmse_vector, mmse_numeric.
% - Section 15, ANOVA, only if a design question appears: anova_rbd, anova_oneway.
% - Section 16, blank exam template with one line per function.
%
% GOOD TO KNOW
% - "MSE" in Sir's solutions is SSE/N. compareModels and biasVariance both use SSE/N.
% - Tails are written 'two', 'upper' or 'lower'. alpha is a decimal (0.05), confidence is a decimal (0.95).
% - Every function also returns a struct, e.g. R = ztest_mean(...); R.pval. Type the variable name to see every field.
% - Variable names in the examples (x, y, M1, ...) are reused across sections. Run a section on its own, not halfway through another.

%% 0. Setup (run this first)
% Clears the workspace and shows the quick decision table. Run testSelector any time you are unsure which statistic to use.
clc; clear; close all;
format short g
testSelector();

%% 1. Load a data file, look at it, clean it, reason about it
% loadData reads .mat, .csv, .xlsx and lists every variable. showData prints the first rows. describeData gives mean, median, std, quartiles, skewness and outliers with sentences. dropMissing removes NaN rows. dataObservations compares straight-line, polynomial and transformed models and writes observations with if/else logic.
% Example: the Final 2024 Q3 file (X = pickup-loop voltage, Y = loop width, N = 1000).
if exist('Q3_MATLAB_data_Fall2024.mat', 'file')
    S = loadData('Q3_MATLAB_data_Fall2024.mat');
    X = double(S.X); Y = double(S.Y);
else
    fprintf('Q3_MATLAB_data_Fall2024.mat not found, using simulated data with the same shape.\n');
    rng(1); Y = sort(3 * rand(1000, 1)); X = 5.2 + 9.95 * Y - 0.0992 * Y.^3 + 3.85 * randn(1000, 1);
end
showData(Y, X);
[Y, X] = dropMissing(Y, X);
describeData(X, 'X (voltage)');
describeData(Y, 'Y (loop width)');
O = dataObservations(Y, X, 'Y (loop width)', 'X (voltage)');

%% 2. Final 2024 Q3: fit three constructed models and compare them
% Model 1: Xhat = c0 + c1 Y + c2 Y^2.  Model 2: Xhat = c0 + c1 Y + c3 Y^3.  Model 3: Xhat = c0 + c1 Y + c2 Y^2 + c3 Y^3.
% Predictor = Y (what we know), response = X (what we predict), so the call is fitTerms(Y, X, powers).
% Sir's solution: Model 1 c0 = 0.3419, c1 = 15.875, c2 = -1.485, M.S.E. = 18.3747. Model 2 c0 = 5.2219, c1 = 9.953, c3 = -0.0992, M.S.E. = 14.8309. Model 3 c0 = 5.246, c1 = 9.9257, c2 = 0.0066, c3 = -0.0996, M.S.E. = 14.8309. His M.S.E. is SSE/N.
M1 = fitTerms(Y, X, [0 1 2], 'Model 1: c0 + c1 Y + c2 Y^2');
M2 = fitTerms(Y, X, [0 1 3], 'Model 2: c0 + c1 Y + c3 Y^3');
M3 = fitTerms(Y, X, [0 1 2 3], 'Model 3: c0 + c1 Y + c2 Y^2 + c3 Y^3');
best = compareModels({M1, M2, M3});
plotFits(Y, X, {M1, M2, M3}, 'loop width Y', 'voltage X');
residualAnalysis(M2);

%% 3. Final 2023 Q1: simple linear regression with every interval
% House selling price y against taxes paid x (Montgomery data). Fit the line, 95% CIs on beta0 and beta1, CI on the mean response at x0 = 8 and the prediction interval at x0 = 8.
% Expected: b1 = 3.3244, b0 = 13.3202, CI(beta0) = [7.99, 18.65], CI(beta1) = [2.51, 4.13], CI(mean) = [38.12, 41.71], PI = [33.52, 46.31].
x = [4.9176 5.0208 4.5429 4.5573 5.0597 3.8910 5.8980 5.6039 5.8282 5.3003 ...
     6.2712 5.9592 5.0500 8.2464 6.6969 7.7841 9.0384 5.9894 7.5422 8.7951 ...
     6.0831 8.3607 8.1400 9.1416]';
y = [25.9 29.5 27.9 25.9 29.9 29.9 30.9 28.9 35.9 31.5 31.0 30.9 30.0 36.9 ...
     41.9 40.5 43.9 37.5 37.9 44.5 37.9 38.9 36.9 45.8]';
Rhouse = regress_simple(x, y, 0.05, 8, 'selling price on taxes');
Mh = fitPoly(x, y, 1, 'house price line', true);
residualAnalysis(Mh);

%% 4. Final 2023 Q2: windmill, quadratic model vs reciprocal model, then validation
% (a) scatter plot, (b) quadratic Y = b0 + b1 x + b2 x^2, (c) residuals of the quadratic, (d)-(e) intrinsically linear model in z = 1/x, (f) its residuals, (g) three validation points: sum of absolute errors for both models.
% Expected: quadratic b = [-1.1559, 0.7229, -0.0381], reciprocal a0 = 2.9789, a1 = -6.9345, validation sum|e| = 0.3501 (quadratic) and 0.0585 (reciprocal).
x = [5.00 6.00 3.40 2.70 10.00 9.70 9.55 3.05 8.15 6.20 2.90 6.35 4.60 ...
     5.80 7.40 3.60 7.85 8.80 7.00 5.45 9.10 10.20 4.10 3.95 2.45]';
y = [1.582 1.822 1.057 0.500 2.236 2.386 2.294 0.558 2.166 1.866 0.653 ...
     1.930 1.562 1.737 2.088 1.137 2.179 2.112 1.800 1.501 2.303 2.310 ...
     1.194 1.144 0.123]';
xv = [7.0175 4.1186 2.6674]'; yv = [1.9609 1.3025 0.3578]';
figure; plot(x, y, 'o'); grid on; xlabel('wind velocity x'); ylabel('DC output Y'); title('(a) cluster plot');
Mq = fitPoly(x, y, 2, 'Quadratic Y = b0 + b1 x + b2 x^2');
residualAnalysis(Mq);
figure; plot(1 ./ x, y, 'o'); grid on; xlabel('z = 1/x'); ylabel('Y'); title('(d) Y versus z = 1/x is a straight line');
Mr = fitReciprocal(x, y, 'Reciprocal Y = a0 + a1 (1/x)');
residualAnalysis(Mr);
compareModels({Mq, Mr});
validateModels({Mq, Mr}, xv, yv);
plotFits(x, y, {Mq, Mr}, 'wind velocity x', 'DC output Y');

%% 5. CompAct Task 1: outlier removal with standardized residuals (load cell)
% Fit m = aV + b, compute r = e/std(e), remove points with |r| > 2.5, refit. Expected: the reading at m = 14 kg (V = 31.34 mV) has r = -2.904. After removal a = 0.5004, b = -0.1768.
m = (0:2:20)';
V = [0.39 4.34 8.34 12.36 16.30 20.32 24.39 31.34 32.24 36.31 40.40]';
Mall = fitPoly(V, m, 1, 'm = b0 + b1 V (all points)');
[Vc, mc, Mclean] = removeOutliers(V, m, 1, 2.5);

%% 6. Linearising: power law, exponential law, transformed models
% Power law y = a x^b: take ln of both sides (pendulum T = c L^p, CompAct Task 3, expected p = 0.4832, c = 2.0042, g = 4 pi^2/c^2).
% Exponential y = a e^(bx): diode current I = Is e^(V/(n VT)) (CompAct Task 2, expected n = 1.7929, Is = 3.8638e-09).
L  = (0.20:0.10:1.20)';
Tp = [0.923 1.130 1.285 1.427 1.547 1.688 1.790 1.903 2.003 2.107 2.210]';
Mpow = fitPower(L, Tp, 'Pendulum T = c L^p');
g = 4 * pi^2 / Mpow.w(1)^2;
fprintf('g = 4 pi^2 / c^2 = %.4f m/s^2\n', g);
VT = 25.85e-3;
Vd = (0.400:0.025:0.700)';
Id = [0.02225 0.03629 0.06227 0.1107 0.1924 0.3205 0.5305 0.9007 1.688 2.792 4.802 8.714 13.23]' * 1e-3;
Mexp = fitExp(Vd, Id, 'Diode I = Is e^(b V)');
nIdeal = 1 / (Mexp.w(2) * VT);
fprintf('Is = %.4e A, ideality factor n = 1/(b VT) = %.4f\n', Mexp.w(1), nIdeal);
Mt = fitTransformed(Vd, Id, @(v) v, @(i) log(i), @(u) exp(u), 'same model through fitTransformed');
% Sir's hint for the final: fit a straight line, then transform to an exponential and a power law, split each MSE into bias^2 + variance, say which model is better.
% Same data as the website example (practice pr-r5). Expected MSE: line 5.2222 (bias 0), exponential 50.5682 (bias -1.1331), power law 1.0206 (bias 0.0398). Power law wins.
xs = (1:8)'; ys = [2.2 6.5 11.7 16.3 26.0 33.2 39.5 51.5]';
Ml = fitPoly(xs, ys, 1, 'Line y = b0 + b1 x');
Me = fitExp(xs, ys, 'Exponential y = a e^(bx)');
Mw = fitPower(xs, ys, 'Power law y = a x^b');
BV = biasVariance({Ml, Me, Mw});
compareModels({Ml, Me, Mw});
plotFits(xs, ys, {Ml, Me, Mw}, 'x', 'y');

%% 7. Sinusoid and harmonics (CompAct Task 4 style)
% Regress on cos and sin columns. A_k = sqrt(a_k^2 + b_k^2), THD = sqrt(sum A_k^2, k > 1)/A_1. If the frequency is unknown, estimateF0 scans a grid.
if exist('current_waveform2.csv', 'file')
    W = loadData('current_waveform2.csv');
    fn = fieldnames(W); t = W.(fn{1}); i_t = W.(fn{2});
else
    t = (0:199)' * 2e-4; i_t = 10*cos(2*pi*50*t) + 3*cos(2*pi*150*t + 0.4) + 1.5*cos(2*pi*250*t) + 0.5*randn(200, 1);
end
f0 = estimateF0(t, i_t, 45:0.1:55, [1 3 5 7 9 11]);
Ms1 = fitSinusoid(t, i_t, 50, 1, true, 'fundamental only');
Ms6 = fitSinusoid(t, i_t, 50, [1 3 5 7 9 11], true, 'odd harmonics 1 to 11');
compareModels({Ms1, Ms6});
residualAnalysis(Ms6);

%% 8. Choosing the model order with training and testing error (CompAct Task 5, Activity 06)
% Fit on training data only, measure RMSE on testing data, pick the order with the lowest testing error. Thermistor: temperature T from resistance R.
Ttr = [-20.03 -9.95 -0.01 9.95 19.98 30.10 39.90 50.11 60.15 70.00 80.03 89.86 100.24]';
Rtr = [71419 44164 27851 18063 12045 8152 5624 3947 2830 2064 1523 1141 867]';
Tte = [-14.70 -4.92 5.03 15.00 24.90 35.11 45.16 55.01 65.17 74.99 84.82 94.93]';
Rte = [56155 35031 22447 14740 9864 6763 4705 3349 2411 1772 1315 991]';
T_A = chooseOrder(Rtr, Ttr, Rte, Tte, 1:6, true);
T_B = chooseOrder(log(Rtr), Ttr, log(Rte), Tte, 1:5, true);
Msh = fitBasis(Rtr, 1 ./ (Ttr + 273.15), {@(r) ones(size(r)), @(r) log(r), @(r) log(r).^3}, {'A', 'B (ln R)', 'C (ln R)^3'}, 'Steinhart-Hart 1/T = A + B lnR + C (lnR)^3');
Tpred = 1 ./ Msh.predict(Rte) - 273.15;
fprintf('Steinhart-Hart test RMSE = %.4f deg C\n', sqrt(mean((Tte - Tpred).^2)));

%% 9. Nonlinear least squares with fminsearch
% When the model is not linear in its parameters, minimise the SSE directly. Diode again: I = Is (e^(V/(n VT)) - 1).
Mnl = fitNonlinear(@(b, v) b(1) * (exp(v / (b(2) * VT)) - 1), [4e-9 1.8], Vd, Id, {'Is', 'n'}, 'Diode, direct nonlinear fit');

%% 10. Confidence intervals (Montgomery Ch 8): Z, t, chi-square, proportion, prediction, sample size
% Quiz 4 rule: wrong CI formula = 100% loss, wrong statistic = 80-100% loss. Z when sigma is known, t when it is estimated by s, chi-square for a variance.
ci_mean_z(32.25, 5, 16, 0.95);                    % porosity (MT-II 2024): sigma = 5 known
ci_mean_z(32, 5.5, 95, 0.95, 'lower');            % one-sided lower bound
ci_mean_t(45.395, 5.4906, 20, 0.95);              % t interval from summary numbers
d1 = [83.06 83.11 83.20 82.34 83.07 83.55 82.90 83.46 83.30 83.19 83.25 ...
      82.76 83.18 83.65 83.23 83.21 82.99 83.19 83.27 83.32 83.09 83.13];
ci_mean_t_data(d1, 0.99);                          % t interval straight from data
ci_var_chi2(0.0153, 20, 0.95);                    % CI on sigma^2 and sigma
ci_prop(207, 740, 0.95);                          % Wald and the more accurate interval
pi_mean(45.395, 5.4906, 20, 0.95);                % prediction interval for one new value
n_for_ci_mean(1.5, 5, 0.95);                      % sample size for a mean
n_for_ci_prop(0.03, 0.95);                        % sample size for a proportion (p unknown)
ci_2mean_z(121, 112, 8, 8, 10, 10, 0.95);         % two means, variances known
co = [16.97 16.38 17.51 18.55 18.47 19.20 15.68 17.04 18.37 16.08 16.88 16.27];
in = [16.23 15.58 17.34 16.04 14.93 17.25 17.38 17.02 15.12 17.21 16.98 17.55];
ci_2mean_pooled(mean(co), mean(in), std(co), std(in), 12, 12, 0.90);
criticalTable();

%% 11. One-sample hypothesis tests and Type II error (Montgomery Ch 9)
% Type II error and power are asked only for Z tests (Sir, 7 Dec). t tests and the chi-square variance test are asked without beta.
% Final 2024 Q4: n = 95, xbar = 32, sigma = 5.5, alpha = 0.05, H1: mu ~= 31; beta at mu = 33. Sir: z = 1.772, p = 0.0768 (exact 0.0764), beta(33) = 0.056.
ztest_mean(32, 31, 5.5, 95, 0.05, 'two', 33, 'the mean rent per square foot');
% MT-II 2024 Q1: porosity, n = 16, sigma = 5, xbar = 32.25, H1: mu ~= 30, alpha = 0.01, beta at 29 and 28. Expected z = 1.80, p = 0.0719, beta(29) = 0.9617, beta(28) = 0.8354.
ztest_mean(32.25, 30, 5, 16, 0.01, 'two', [29 28]);
% One-sided Z test with beta and the sample size for a target beta.
ztest_mean(10.3, 10, 0.8, 25, 0.05, 'upper', 10.5, 'the mean fill volume');
n_for_beta_z(10, 10.5, 0.8, 0.05, 0.10, 'upper');
ocCurve_z(10, 0.8, 25, 0.05, 'upper');
% t tests from data (MT-II 2023 Q1: right-tailed p = 0.0061, two-tailed p = 0.0123).
ttest_mean_data(d1, 83, 0.01, 'upper');
ttest_mean_data(d1, 83, 0.01, 'two');
% Chi-square test on a variance: H0: sigma^2 = 0.01 vs H1: sigma^2 > 0.01, n = 20, s^2 = 0.0153.
chi2test_var(0.0153, 0.01, 20, 0.05, 'upper', 'the variance of fill volume');
% Proportions (MT-II 2024 Q3 and Q4).
ztest_prop(207, 740, 0.3, 0.05, 'two');
beta_prop(0.7, [0.65 0.60], 360, 0.05, 'lower');

%% 12. Two-sample tests (Montgomery Ch 10)
% Two-sample Z with beta (variances known), pooled t (Case 1, equal variances), Welch, paired, F test.
% Paint drying (Montgomery Ex 10-1 style): n1 = n2 = 10, sigma1 = sigma2 = 8, xbar1 = 121, xbar2 = 112, H1: mu1 > mu2, alpha = 0.05, beta when the true difference is 10.
ztest_2mean(121, 112, 8, 8, 10, 10, 0, 0.05, 'upper', 10, 'the drop in mean drying time');
n_for_beta_z2(0, 10, 8, 8, 0.05, 0.10, 'upper');
% Final 2024 Q5 = MT-II 2022 Q1: co-op vs intern wages, alpha = 0.10. Expected t = 1.724, p = 0.0987, 90% CI [0.003, 1.459].
ttest_2pooled_data(co, in, 0, 0.10, 'two', 'the difference in mean hourly wage (co-op minus intern)');
ttest_2welch(mean(co), mean(in), std(co), std(in), 12, 12, 0, 0.10, 'two');
% Paired: before/after on the same units, right-tailed. Expected t = 3.108, p = 0.0072.
before = [2 4 1 3 4 2 2 3 1]; after = [4 5 3 3 3 5 6 4 5];
ttest_paired_data(after, before, 0, 0.05, 'upper', 'the mean increase (after minus before)');
% F test on two variances. Expected F = 0.560, p = 0.339.
hou = [132 138 131 127 99 126 134 126 94 161 133 119 88];
chi = [118 85 113 81 94 93 56 69 67 54 137];
ftest_2var_data(hou, chi, 0.01, 'two');

%% 13. MSE estimation: LMSE, vector LMSE, MMSE (Lectures 12 to 15, problem sessions)
% LMSE: a* = sigma_XY/sigma_Y^2, b* = mu_X - a* mu_Y, minimum MSE = sigma_X^2 (1 - rho^2). MMSE: Xhat = E[X | Y = y].
% Signal in noise: Y = X + V, mu_X = 2, sigma_X^2 = 4, sigma_V^2 = 1. Expected a = 0.8, b = 0.4, MSE = 0.8.
lmse_moments(2, 2, 4, 5, 4, 3);
% Two sensors with variances 1 and 4 read 10 and 12 (diffuse prior). Expected Xhat = 10.4, error variance 0.8.
sx2 = 1e8;
lmse_vector(0, [0; 0], sx2, [sx2 sx2], sx2 * ones(2) + diag([1 4]), [10; 12]);
% Nov 9 problem session: f(x,y) = c(x + y), 0 <= y <= 2, y <= x <= y + 1. Expected c = 1/5, Xhat = (12y^2 + 9y + 2)/(3(4y + 1)), sigma_X^2 = 0.3267, sigma_Xhat^2 = 0.2449, error variance = 0.0818.
Rm = mmse_numeric(@(x, y) x + y, [0 2], @(y) y, @(y) y + 1, [0 0.5 1 1.5 2]);
yy = [0 0.5 1 1.5 2];
fprintf('Closed form check (12y^2 + 9y + 2)/(3(4y + 1)) = %s\n', mat2str((12*yy.^2 + 9*yy + 2) ./ (3*(4*yy + 1)), 6));
% Triangle f = 2 on 0 <= y <= x <= 1: Xhat = (1 + y)/2, MMSE = 1/24 = 0.0417, LMSE gives the same line.
mmse_numeric(@(x, y) 2 + 0*x, [0 1], @(y) y, @(y) 1 + 0*y, [0 0.4 0.8]);
% Discrete joint pmf table.
mmse_discrete([0.1 0.2; 0.3 0.4], [0 1], [0 1]);
% Data-driven LMSE (same as least squares).
rng(2); Xs = 2 + 2*randn(500, 1); Ys = Xs + randn(500, 1);
lmse_data(Xs, Ys, 3);

%% 14. Point estimation: method of moments and maximum likelihood (Final 2024 Q1, Q2)
% NOT COMING: Sir said on 11 Dec that method of moments and ML are out of the final. Kept for reference only.
% Q1: n = 10 samples from U(a, b). Expected MoM a = 3.84, b = 18.96; ML a = 5, b = 18 (Sir's (n+1)/n max = 19.8). True values 5 and 20.
xu = [5 6 8 8 12 12 13 14 18 18];
mom_estimate(xu, 'uniform');
mle_estimate(xu, 'uniform');
% Which estimator of b is better? Monte Carlo MSE with a = 5, b = 20, n = 10.
mc_compare(@() 5 + 15*rand(10, 1), {@(x) mean(x) + sqrt(3*mean((x - mean(x)).^2)), @(x) max(x), @(x) 11/10*max(x)}, {'MoM b', 'ML b = max', '(n+1)/n max'}, 20, 5000);
% Q2: lognormal MLE. mu_hat = mean(ln x), sigma^2_hat = mean((ln x - mu_hat)^2), Var(mu_hat) = sigma^2/n, Var(sigma^2_hat) = 2 sigma^4/n.
rng(3); xl = exp(1 + 0.5*randn(200, 1));
mle_estimate(xl, 'lognormal');
mom_estimate(xl, 'lognormal');
% Other closed forms and a fully numerical MLE (gamma).
mle_estimate(-log(rand(50, 1)) / 2, 'exponential');
mle_estimate(sum(-log(rand(80, 3)), 2) / 1.5, 'gamma');

%% 15. ANOVA (only if a design question appears, as in Final 2023 Q3)
% Randomized block design: rows = blocks (travellers), columns = treatments (motels).
rng(4); Yb = 70 + repmat([0 3 -2 5], 10, 1) + repmat(4*randn(10, 1), 1, 4) + 3*randn(10, 4);
anova_rbd(Yb, 0.05);
anova_oneway(Yb);

%% 16. EXAM TEMPLATE: paste the exam data here
% Uncomment the block you need, replace the numbers, Run Section. Write the printed steps and the observation sentences in your answer.
% --- data file ---
% S = loadData('exam_data.mat');  x = S.x;  y = S.y;     % or loadData('exam.xlsx')
% showData(x, y); [x, y] = dropMissing(x, y); describeData(y); O = dataObservations(x, y, 'x', 'y');
% --- regression / model fitting ---
% M1 = fitPoly(x, y, 1);  M2 = fitPoly(x, y, 2);  M3 = fitTerms(x, y, [0 1 3]);  M4 = fitReciprocal(x, y);
% M5 = fitExp(x, y);  M6 = fitPower(x, y);  M7 = fitLogX(x, y);
% compareModels({M1, M2, M3}); plotFits(x, y, {M1, M2, M3}); residualAnalysis(M2);
% biasVariance({M1, M5, M6});   % MSE = bias^2 + variance for line, exponential, power law
% validateModels({M1, M2}, xv, yv);   regress_simple(x, y, 0.05, x0);
% [xtr, ytr, xte, yte] = splitData(x, y, 'random', 0.2); chooseOrder(xtr, ytr, xte, yte, 1:8);
% --- intervals ---
% ci_mean_z(xbar, sigma, n, 0.95);  ci_mean_t(xbar, s, n, 0.95);  ci_var_chi2(s^2, n, 0.95);  ci_prop(x, n, 0.95);
% --- one-sample tests ---
% ztest_mean(xbar, mu0, sigma, n, alpha, 'two', muTrue);   ttest_mean(xbar, mu0, s, n, alpha, 'upper');
% chi2test_var(s^2, sigma0^2, n, alpha, 'two');             ztest_prop(x, n, p0, alpha, 'lower', pTrue);
% --- two-sample tests ---
% ztest_2mean(x1bar, x2bar, sigma1, sigma2, n1, n2, 0, alpha, 'two', deltaTrue);
% ttest_2pooled(x1bar, x2bar, s1, s2, n1, n2, 0, alpha, 'two');   ttest_2pooled_data(x1, x2, 0, alpha, 'two');
% --- estimation ---
% lmse_moments(muX, muY, varX, varY, covXY, y0);  mmse_numeric(@(x,y) ..., [ylo yhi], @(y) xlo, @(y) xhi, y0);
% mom_estimate(x, 'uniform');  mle_estimate(x, 'lognormal');  mle_numeric(@(x,th) log(pdf), theta0, x);
fprintf('Template section: uncomment the lines you need.\n');

%% LOCAL FUNCTIONS: the library (call these from any section above)
% Every function prints a numbered, step-by-step solution and returns a struct.
% No toolbox is needed: Phi, tCDF, chi2CDF, fCDF and their inverses are built from base MATLAB.

% =====================================================================
% A. PRINT HELPERS
% =====================================================================
function p_title(txt)
% Boxed title for every printed solution.
    ln = repmat('=', 1, max(70, numel(txt) + 4));
    fprintf('\n%s\n  %s\n%s\n', ln, txt, ln);
end

function p_step(k, fmt, varargin)
% Prints "Step k. ..." like a hand-written solution.
    fprintf('Step %d. %s\n', k, sprintf(fmt, varargin{:}));
end

function p_line(fmt, varargin)
% Indented continuation line.
    fprintf('        %s\n', sprintf(fmt, varargin{:}));
end

function p_obs(fmt, varargin)
% Observation / interpretation line (write these sentences in your answer).
    fprintf('  * %s\n', sprintf(fmt, varargin{:}));
end

function s = nstr(v)
% Number -> string with 4 decimals (scientific notation when tiny or huge).
    if isempty(v), s = '[]'; return; end
    if numel(v) > 1
        c = cell(1, numel(v));
        for i = 1:numel(v), c{i} = nstr(v(i)); end
        s = ['[' strjoin(c, ', ') ']'];
        return;
    end
    v = double(v);
    if isnan(v)
        s = 'NaN';
    elseif isinf(v)
        if v > 0, s = 'Inf'; else, s = '-Inf'; end
    elseif v == round(v) && abs(v) < 1e7
        s = sprintf('%d', v);
    elseif abs(v) >= 1e-3 && abs(v) < 1e6
        s = sprintf('%.4f', v);
    else
        s = sprintf('%.4e', v);
    end
end

function s = shorten(s, n)
    if numel(s) > n, s = [s(1:n-2) '..']; end
end

% =====================================================================
% B. DISTRIBUTIONS (base MATLAB only, no Statistics Toolbox needed)
% =====================================================================
function p = Phi(z)
% Standard normal CDF, P(Z <= z).
    p = 0.5 * erfc(-z ./ sqrt(2));
end

function z = PhiInv(p)
% Inverse standard normal CDF.
    z = -sqrt(2) .* erfcinv(2 .* p);
end

function p = tCDF(t, df)
% Student t CDF, P(T <= t), with df degrees of freedom.
    t = double(t);
    up = 0.5 * betainc(df ./ (df + t.^2), df/2, 0.5);   % P(T > |t|)
    p = up;
    pos = t > 0;
    p(pos) = 1 - up(pos);
end

function t = tINV(p, df)
% Inverse t CDF: the t with P(T <= t) = p.
    t = zeros(size(p));
    for i = 1:numel(p)
        q = min(p(i), 1 - p(i));
        if q >= 0.5, t(i) = 0; continue; end
        x = betaincinv(2*q, df/2, 0.5);      % x = df/(df + t^2)
        ti = sqrt(df * (1 - x) / x);
        if p(i) < 0.5, ti = -ti; end
        t(i) = ti;
    end
end

function p = chi2CDF(x, k)
% Chi-square CDF with k degrees of freedom.
    p = gammainc(max(x, 0) / 2, k / 2);
end

function x = chi2INV(p, k)
% Inverse chi-square CDF.
    x = 2 * gammaincinv(p, k / 2);
end

function p = fCDF(x, d1, d2)
% F distribution CDF with (d1, d2) degrees of freedom.
    x = max(x, 0);
    p = betainc(d1 * x ./ (d1 * x + d2), d1 / 2, d2 / 2);
end

function x = fINV(p, d1, d2)
% Inverse F CDF.
    y = betaincinv(p, d1 / 2, d2 / 2);
    x = d2 * y ./ (d1 * (1 - y));
end

function z = z_a(a)
% z_alpha (Montgomery notation): upper-tail point, P(Z > z_alpha) = alpha.
    z = PhiInv(1 - a);
end

function t = t_a(a, df)
% t_{alpha,df}: upper-tail point, P(T > t) = alpha.
    t = tINV(1 - a, df);
end

function c = chi2_a(a, df)
% chi2_{alpha,df}: upper-tail point, P(X > c) = alpha.
% Example: chi2_a(0.025, 15) = 27.488 (the BIG one), chi2_a(0.975, 15) = 6.262 (the small one).
    c = chi2INV(1 - a, df);
end

function f = f_a(a, d1, d2)
% f_{alpha,d1,d2}: upper-tail point of the F distribution.
    f = fINV(1 - a, d1, d2);
end

function p = pval_z(z0, tail)
% P-value of a Z statistic. tail: 'two', 'upper', 'lower'.
    switch normTail(tail)
        case 'two',   p = 2 * (1 - Phi(abs(z0)));
        case 'upper', p = 1 - Phi(z0);
        otherwise,    p = Phi(z0);
    end
end

function p = pval_t(t0, df, tail)
% P-value of a t statistic.
    switch normTail(tail)
        case 'two',   p = 2 * (1 - tCDF(abs(t0), df));
        case 'upper', p = 1 - tCDF(t0, df);
        otherwise,    p = tCDF(t0, df);
    end
end

function p = pval_chi2(x0, df, tail)
% P-value of a chi-square statistic.
    F = chi2CDF(x0, df);
    switch normTail(tail)
        case 'two',   p = 2 * min(F, 1 - F);
        case 'upper', p = 1 - F;
        otherwise,    p = F;
    end
end

function criticalTable(alphas, dfs)
% Prints z, t and chi-square critical values (same numbers as the printed tables).
    if nargin < 1 || isempty(alphas), alphas = [0.10 0.05 0.025 0.01 0.005]; end
    if nargin < 2 || isempty(dfs), dfs = [5 8 9 10 11 12 14 15 19 20 22 24 29 30]; end
    p_title('Critical values (upper-tail points, Montgomery notation)');
    fprintf('%8s %10s\n', 'alpha', 'z_alpha');
    for a = alphas, fprintf('%8.3f %10.4f\n', a, z_a(a)); end
    fprintf('\nt_{alpha,df}\n%6s', 'df'); fprintf('%10.3f', alphas); fprintf('\n');
    for d = dfs
        fprintf('%6d', d);
        for a = alphas, fprintf('%10.4f', t_a(a, d)); end
        fprintf('\n');
    end
    aa = [0.995 0.99 0.975 0.95 0.90 0.10 0.05 0.025 0.01 0.005];
    fprintf('\nchi2_{alpha,df} (upper-tail area alpha)\n%6s', 'df'); fprintf('%9.3f', aa); fprintf('\n');
    for d = dfs
        fprintf('%6d', d);
        for a = aa, fprintf('%9.3f', chi2_a(a, d)); end
        fprintf('\n');
    end
end

% =====================================================================
% C. SMALL LOGIC HELPERS
% =====================================================================
function t = normTail(tail)
% Accepts 'two', '~=', 'upper', '>', 'right', 'lower', '<', 'left', ...
    if nargin < 1 || isempty(tail), t = 'two'; return; end
    switch lower(strtrim(tail))
        case {'two', 'both', '~=', '!=', 'ne', 'neq', '<>', 'two-sided', 'two-tailed', 'twosided'}
            t = 'two';
        case {'upper', 'right', '>', 'gt', 'greater', 'upper-tailed', 'right-tailed'}
            t = 'upper';
        case {'lower', 'left', '<', 'lt', 'less', 'lower-tailed', 'left-tailed'}
            t = 'lower';
        otherwise
            error('tail must be ''two'' (~=), ''upper'' (>) or ''lower'' (<).');
    end
end

function s = relSym(tail)
    switch tail
        case 'two',   s = '~=';
        case 'upper', s = '>';
        otherwise,    s = '<';
    end
end

function s = relText(tail)
    switch tail
        case 'two',   s = 'is different from';
        case 'upper', s = 'is greater than';
        otherwise,    s = 'is less than';
    end
end

function s = tailName(tail)
    switch tail
        case 'two',   s = 'two-tailed';
        case 'upper', s = 'upper-tailed (right)';
        otherwise,    s = 'lower-tailed (left)';
    end
end

function [pval, crit, reject] = decideSym(stat, alpha, tail, cdf, critFun, nm, cdfName)
% Steps 6 and 7 for a Z or t statistic. critFun(a) returns the upper-tail a-point.
    switch tail
        case 'two'
            crit = critFun(alpha / 2);
            pval = 2 * (1 - cdf(abs(stat)));
            reject = abs(stat) > crit;
            p_step(6, 'Rejection region: reject H0 if |%s0| > %s_{alpha/2} = %s_{%s} = %s.', nm, nm, nm, nstr(alpha/2), nstr(crit));
            p_step(7, 'P-value = 2*[1 - %s(|%s0|)] = 2*[1 - %s(%s)] = %s.', cdfName, nm, cdfName, nstr(abs(stat)), nstr(pval));
        case 'upper'
            crit = critFun(alpha);
            pval = 1 - cdf(stat);
            reject = stat > crit;
            p_step(6, 'Rejection region: reject H0 if %s0 > %s_{alpha} = %s_{%s} = %s.', nm, nm, nm, nstr(alpha), nstr(crit));
            p_step(7, 'P-value = 1 - %s(%s0) = 1 - %s(%s) = %s.', cdfName, nm, cdfName, nstr(stat), nstr(pval));
        otherwise
            crit = -critFun(alpha);
            pval = cdf(stat);
            reject = stat < crit;
            p_step(6, 'Rejection region: reject H0 if %s0 < -%s_{alpha} = %s.', nm, nm, nstr(crit));
            p_step(7, 'P-value = %s(%s0) = %s(%s) = %s.', cdfName, nm, cdfName, nstr(stat), nstr(pval));
    end
end

function p_conclusion(reject, pval, alpha, claim)
% Step 8: decision + conclusion in words (Sir deducts marks without words).
    if reject
        p_step(8, 'Decision: the statistic falls in the rejection region (P = %s < alpha = %s), so we REJECT H0.', nstr(pval), nstr(alpha));
        p_obs('Conclusion: at the %g%% level of significance, there is sufficient evidence that %s.', 100*alpha, claim);
    else
        p_step(8, 'Decision: the statistic is not in the rejection region (P = %s >= alpha = %s), so we FAIL TO REJECT H0.', nstr(pval), nstr(alpha));
        p_obs('Conclusion: at the %g%% level of significance, there is not sufficient evidence that %s.', 100*alpha, claim);
    end
end

% =====================================================================
% D. DATA: load, show, describe, clean, reason about it
% =====================================================================
function S = loadData(filename)
% Loads .mat / .csv / .xlsx / .xls / .txt into a struct and lists every variable.
% Example: S = loadData('Q3_MATLAB_data_Fall2024.mat'); X = S.X; Y = S.Y;
    if ~exist(filename, 'file')
        error('File not found: %s. Put it in the Current Folder or give the full path.', filename);
    end
    [~, ~, ext] = fileparts(filename);
    p_title(['Loading ' filename]);
    if strcmpi(ext, '.mat')
        S = load(filename);
    else
        S = struct();
        try
            T = readtable(filename);
            vn = T.Properties.VariableNames;
            for i = 1:numel(vn), S.(vn{i}) = T.(vn{i}); end
        catch
            try
                A = readmatrix(filename);
            catch
                A = dlmread(filename, ',', 1, 0);
            end
            for j = 1:size(A, 2), S.(sprintf('col%d', j)) = A(:, j); end
        end
    end
    f = fieldnames(S);
    fprintf('%-18s %-12s %-10s %s\n', 'variable', 'size', 'class', 'first values');
    for i = 1:numel(f)
        v = S.(f{i});
        sz = sprintf('%dx%d', size(v, 1), size(v, 2));
        fv = '';
        if isnumeric(v) && ~isempty(v), fv = nstr(double(v(1:min(3, numel(v))))); end
        fprintf('%-18s %-12s %-10s %s\n', f{i}, sz, class(v), fv);
    end
    fprintf('Use S.<name> to get a variable, for example x = S.%s;\n', f{1});
end

function showData(varargin)
% showData(x, y, ...) prints the first 8 and last 3 rows of the column vectors given.
    k = 8;
    cols = varargin;
    names = cell(1, numel(cols));
    for i = 1:numel(cols)
        names{i} = inputname(i);
        if isempty(names{i}), names{i} = sprintf('v%d', i); end
        cols{i} = double(cols{i}(:));
    end
    N = numel(cols{1});
    p_title(sprintf('Data preview (%d rows)', N));
    fprintf('%6s', 'row'); fprintf('%14s', names{:}); fprintf('\n');
    idx = unique([1:min(k, N), max(k + 1, N - 2):N]);
    prev = 0;
    for r = idx
        if r > prev + 1, fprintf('%6s\n', '...'); end
        fprintf('%6d', r);
        for i = 1:numel(cols), fprintf('%14.5g', cols{i}(r)); end
        fprintf('\n');
        prev = r;
    end
end

function q = qtile(xs, p)
% Quantile of SORTED data (same rule as MATLAB prctile).
    n = numel(xs);
    pos = ((1:n)' - 0.5) / n;
    if p <= pos(1), q = xs(1); return; end
    if p >= pos(end), q = xs(end); return; end
    q = interp1(pos, xs(:), p);
end

function D = describeData(x, name)
% Descriptive statistics + automatic observations about shape and outliers.
    if nargin < 2 || isempty(name), name = inputname(1); end
    if isempty(name), name = 'x'; end
    x = double(x(:));
    nMiss = sum(~isfinite(x));
    x = x(isfinite(x));
    n = numel(x); xs = sort(x);
    D.n = n; D.missing = nMiss;
    D.mean = mean(x); D.median = median(x); D.std = std(x); D.var = var(x);
    D.min = xs(1); D.max = xs(end); D.range = D.max - D.min;
    D.Q1 = qtile(xs, 0.25); D.Q3 = qtile(xs, 0.75); D.IQR = D.Q3 - D.Q1;
    m2 = mean((x - D.mean).^2);
    D.skew = mean((x - D.mean).^3) / m2^1.5;
    D.kurt = mean((x - D.mean).^4) / m2^2;
    lo = D.Q1 - 1.5 * D.IQR; hi = D.Q3 + 1.5 * D.IQR;
    D.outliers = x(x < lo | x > hi);
    p_title(sprintf('Descriptive statistics of %s', name));
    fprintf('  n = %d (missing removed: %d)\n', n, nMiss);
    fprintf('  mean = %s, median = %s\n', nstr(D.mean), nstr(D.median));
    fprintf('  sample std s = %s, sample variance s^2 = %s  (divide by n-1)\n', nstr(D.std), nstr(D.var));
    fprintf('  min = %s, Q1 = %s, Q3 = %s, max = %s, IQR = %s, range = %s\n', ...
        nstr(D.min), nstr(D.Q1), nstr(D.Q3), nstr(D.max), nstr(D.IQR), nstr(D.range));
    fprintf('  skewness = %s, kurtosis = %s (normal: 0 and 3)\n', nstr(D.skew), nstr(D.kurt));
    fprintf('Observations:\n');
    if abs(D.skew) < 0.5
        p_obs('The data are roughly symmetric (|skewness| < 0.5), and the mean (%s) is close to the median (%s).', nstr(D.mean), nstr(D.median));
    elseif D.skew > 0
        p_obs('The data are right-skewed (skewness = %s > 0): a long tail of large values pulls the mean above the median.', nstr(D.skew));
    else
        p_obs('The data are left-skewed (skewness = %s < 0): a tail of small values pulls the mean below the median.', nstr(D.skew));
    end
    if D.kurt > 3.5
        p_obs('Kurtosis %s > 3: heavier tails than a normal distribution (more extreme values).', nstr(D.kurt));
    elseif D.kurt < 2.2
        p_obs('Kurtosis %s < 3: flat, light tails (a uniform distribution has kurtosis 1.8).', nstr(D.kurt));
    else
        p_obs('Kurtosis %s is near 3, consistent with a bell-shaped (normal-like) distribution.', nstr(D.kurt));
    end
    if isempty(D.outliers)
        p_obs('No outliers by the 1.5*IQR rule (fences %s and %s).', nstr(lo), nstr(hi));
    else
        p_obs('%d possible outlier(s) by the 1.5*IQR rule (outside %s to %s): %s', numel(D.outliers), nstr(lo), nstr(hi), nstr(D.outliers(1:min(10, end))'));
    end
end

function varargout = dropMissing(varargin)
% [x, y] = dropMissing(x, y): removes rows where ANY input is NaN or Inf.
    n = numel(varargin{1});
    keep = true(n, 1);
    for i = 1:nargin
        keep = keep & isfinite(double(varargin{i}(:)));
    end
    for i = 1:nargin
        v = varargin{i}(:);
        varargout{i} = v(keep);
    end
    fprintf('dropMissing: removed %d of %d rows (NaN/Inf), %d rows remain.\n', sum(~keep), n, sum(keep));
end

function [xs, ys] = sortData(x, y)
% Sorts (x, y) pairs by x, useful before plotting fitted curves.
    [xs, i] = sort(x(:));
    ys = y(:);
    ys = ys(i);
end

function [xtr, ytr, xte, yte] = splitData(x, y, method, param)
% Training / testing split.
%   'every', k   : every k-th point goes to testing (deterministic)
%   'random', f  : fraction f to testing (rng(0) for repeatability)
%   'last', f    : last fraction f to testing
    if nargin < 3 || isempty(method), method = 'random'; end
    x = x(:); y = y(:); N = numel(x);
    switch lower(method)
        case 'every'
            if nargin < 4, param = 4; end
            te = false(N, 1); te(param:param:N) = true;
        case 'last'
            if nargin < 4, param = 0.2; end
            te = false(N, 1); te(N - round(param * N) + 1:N) = true;
        otherwise
            if nargin < 4, param = 0.2; end
            rng(0);
            te = false(N, 1); te(randperm(N, round(param * N))) = true;
    end
    xtr = x(~te); ytr = y(~te); xte = x(te); yte = y(te);
    fprintf('splitData (%s): %d training points, %d testing points.\n', method, numel(xtr), numel(xte));
end

function O = dataObservations(x, y, xname, yname, doPlot)
% Looks at the data and REASONS about it with if/else:
% direction and strength of the relation, curvature, best transformation, outliers, spread.
% x = predictor (known), y = response (to predict).
    if nargin < 3 || isempty(xname), xname = 'x'; end
    if nargin < 4 || isempty(yname), yname = 'y'; end
    if nargin < 5, doPlot = true; end
    [x, y] = dropMissingQuiet(x, y);
    N = numel(x);
    r = sum((x - mean(x)) .* (y - mean(y))) / sqrt(sum((x - mean(x)).^2) * sum((y - mean(y)).^2));
    O.r = r;
    p_title(sprintf('Automatic observations: %s versus %s (N = %d)', yname, xname, N));
    if r > 0, dirw = 'positive (y increases with x)'; else, dirw = 'negative (y decreases as x increases)'; end
    a = abs(r);
    if a >= 0.9, sw = 'very strong';
    elseif a >= 0.7, sw = 'strong';
    elseif a >= 0.5, sw = 'moderate';
    elseif a >= 0.3, sw = 'weak';
    else, sw = 'very weak or no';
    end
    p_obs('Correlation r = %s: a %s, %s linear relationship. r^2 = %s of the variation in %s is explained by a straight line in %s.', ...
        nstr(r), sw, dirw, nstr(r^2), yname, xname);
    % candidate models compared in ORIGINAL units
    cands = {};
    cands{end+1} = fitPoly(x, y, 1, 'linear  y = b0 + b1 x', true);
    cands{end+1} = fitPoly(x, y, 2, 'quadratic', true);
    cands{end+1} = fitPoly(x, y, 3, 'cubic', true);
    if all(x ~= 0), cands{end+1} = fitReciprocal(x, y, 'reciprocal  y = a0 + a1/x', true); end
    if all(x > 0),  cands{end+1} = fitLogX(x, y, 'logarithmic  y = a + b ln x', true); end
    if all(y > 0),  cands{end+1} = fitExp(x, y, 'exponential  y = a e^(bx)', true); end
    if all(x > 0) && all(y > 0), cands{end+1} = fitPower(x, y, 'power  y = a x^b', true); end
    fprintf('\n  %-32s %4s %12s %10s %10s\n', 'candidate model', 'k', 'SSE', 'R^2', 'adj R^2');
    adj = zeros(numel(cands), 1);
    for i = 1:numel(cands)
        M = cands{i}; adj(i) = M.adjR2;
        fprintf('  %-32s %4d %12.4g %10.4f %10.4f\n', M.name, M.k, M.SSE, M.R2, M.adjR2);
    end
    [~, ib] = max(adj);
    O.best = cands{ib}.name; O.candidates = cands;
    lin = cands{1}; quad = cands{2};
    gain = quad.R2 - lin.R2;
    if gain > 0.02
        p_obs('Curvature: a quadratic raises R^2 from %s to %s, so the relation is NOT a straight line. Use a curved or transformed model.', nstr(lin.R2), nstr(quad.R2));
    else
        p_obs('Linearity: a quadratic adds only %s to R^2, so a straight line describes the data well.', nstr(gain));
    end
    p_obs('Best candidate by adjusted R^2 (original units): %s (adj R^2 = %s).', O.best, nstr(adj(ib)));
    % outliers judged from the BEST model (a straight line on curved data would flag false outliers)
    best = cands{ib};
    rs = best.e / std(best.e);
    out = find(abs(rs) > 2.5);
    O.outlierIdx = out;
    expected = round(0.0124 * N);   % about 1.24% of Gaussian errors exceed 2.5 sd by chance
    if isempty(out)
        p_obs('No outliers: every standardized residual of the best model has |r| <= 2.5.');
    elseif numel(out) <= max(2, 2 * expected)
        if N >= 100
            p_obs('%d point(s) have |r| > 2.5. With N = %d about %d such points are expected by chance alone, so these are not clear outliers.', numel(out), N, expected);
        end
        for j = out(1:min(8, end))'
            p_obs('Point at row %d: %s = %s, %s = %s, standardized residual r = %s. Check it before removing it.', j, xname, nstr(x(j)), yname, nstr(y(j)), nstr(rs(j)));
        end
    else
        p_obs('%d points have |r| > 2.5 (about %d expected by chance): the error distribution has heavy tails or the model misses structure.', numel(out), expected);
    end
    % spread: does |residual| grow with x?
    c = corrQuiet(abs(best.e), x);
    if c > 0.3
        p_obs('Spread grows with %s (corr(|e|, x) = %s): the scatter fans out, so the error variance is not constant.', xname, nstr(c));
    else
        p_obs('Spread looks constant across %s (corr(|e|, x) = %s).', xname, nstr(c));
    end
    if doPlot
        figure; plot(x, y, '.', 'MarkerSize', 10); grid on; hold on;
        [xs, ~] = sortData(x, y);
        plot(xs, best.predict(xs), 'r-', 'LineWidth', 1.5);
        xlabel(xname); ylabel(yname); legend('data', best.name, 'Location', 'best');
        title(sprintf('%s vs %s, r = %.3f', yname, xname, r));
    end
end

function [x, y] = dropMissingQuiet(x, y)
    x = double(x(:)); y = double(y(:));
    k = isfinite(x) & isfinite(y);
    x = x(k); y = y(k);
end

function c = corrQuiet(a, b)
    a = a(:) - mean(a); b = b(:) - mean(b);
    c = sum(a .* b) / sqrt(sum(a.^2) * sum(b.^2));
end

function testSelector()
% Prints the decision table: which statistic for which situation.
    p_title('Which test / interval? (choose BEFORE computing; wrong statistic = 80-100% loss)');
    fprintf('  ONE MEAN, sigma KNOWN (or n large)    -> Z:  z0 = (xbar-mu0)/(sigma/sqrt(n))     ztest_mean / ci_mean_z\n');
    fprintf('  ONE MEAN, sigma UNKNOWN, normal data  -> t(n-1): t0 = (xbar-mu0)/(s/sqrt(n))     ttest_mean / ci_mean_t\n');
    fprintf('  ONE VARIANCE (or std), normal data    -> chi2(n-1): X0 = (n-1)s^2/sigma0^2       chi2test_var / ci_var_chi2\n');
    fprintf('  ONE PROPORTION, np>=5 and n(1-p)>=5   -> Z: z0 = (x - n p0)/sqrt(n p0(1-p0))     ztest_prop / ci_prop\n');
    fprintf('  TWO MEANS, both sigmas KNOWN          -> Z: (x1-x2-D0)/sqrt(s1^2/n1+s2^2/n2)     ztest_2mean / ci_2mean_z\n');
    fprintf('  TWO MEANS, sigmas unknown but EQUAL   -> t(n1+n2-2), pooled Sp                   ttest_2pooled / ci_2mean_pooled\n');
    fprintf('  TWO MEANS, sigmas unknown, UNEQUAL    -> t(nu), Welch df                         ttest_2welch\n');
    fprintf('  PAIRED data (before/after, same unit) -> one-sample t on d = x1 - x2              ttest_paired_data\n');
    fprintf('  TWO VARIANCES                         -> F(n1-1, n2-1): f0 = s1^2/s2^2           ftest_2var\n');
    fprintf('  TYPE II error / power / sample size   -> Z only (Sir''s rule)                     beta_z_mean, beta_z_2mean, beta_prop, n_for_beta_z\n');
    fprintf('\n  Tail words: "more/greater/exceeds/increased" -> upper (>);  "less/below/reduced" -> lower (<);\n');
    fprintf('              "different/changed/deviates/differs/not equal" -> two-tailed (~=).\n');
end

% =====================================================================
% E. CONFIDENCE INTERVALS (Montgomery Ch 8, 10)
% =====================================================================
function R = ciCore(est, se, critFun, critName, conf, side, param)
% Shared engine for intervals of the form  estimate +/- critical * standard error.
    alpha = 1 - conf;
    switch lower(side)
        case 'two'
            c = critFun(alpha / 2);
            p_step(4, 'Critical value: %s_{alpha/2} = %s_{%s} = %s.', critName, critName, nstr(alpha/2), nstr(c));
            E = c * se;
            p_step(5, 'Margin of error: E = %s x %s = %s.', nstr(c), nstr(se), nstr(E));
            lo = est - E; hi = est + E;
            p_step(6, 'Interval: %s - %s <= %s <= %s + %s,  so  %s <= %s <= %s.', nstr(est), nstr(E), param, nstr(est), nstr(E), nstr(lo), param, nstr(hi));
            p_obs('Interpretation: we are %g%% confident that the true %s lies between %s and %s.', 100*conf, param, nstr(lo), nstr(hi));
        case 'lower'
            c = critFun(alpha);
            p_step(4, 'One-sided critical value: %s_{alpha} = %s_{%s} = %s (all of alpha in one tail).', critName, critName, nstr(alpha), nstr(c));
            E = c * se; lo = est - E; hi = Inf;
            p_step(5, 'Lower confidence bound: %s >= %s - %s x %s = %s.', param, nstr(est), nstr(c), nstr(se), nstr(lo));
            p_obs('Interpretation: we are %g%% confident that the true %s is at least %s.', 100*conf, param, nstr(lo));
        case 'upper'
            c = critFun(alpha);
            p_step(4, 'One-sided critical value: %s_{alpha} = %s_{%s} = %s (all of alpha in one tail).', critName, critName, nstr(alpha), nstr(c));
            E = c * se; lo = -Inf; hi = est + E;
            p_step(5, 'Upper confidence bound: %s <= %s + %s x %s = %s.', param, nstr(est), nstr(c), nstr(se), nstr(hi));
            p_obs('Interpretation: we are %g%% confident that the true %s is at most %s.', 100*conf, param, nstr(hi));
        otherwise
            error('side must be ''two'', ''lower'' or ''upper''.');
    end
    R = struct('est', est, 'se', se, 'crit', c, 'E', E, 'lo', lo, 'hi', hi, 'conf', conf, 'side', lower(side));
end

function R = ci_mean_z(xbar, sigma, n, conf, side)
% CI on mu with sigma KNOWN (Z). side: 'two' (default), 'lower', 'upper'.
    if nargin < 4 || isempty(conf), conf = 0.95; end
    if nargin < 5 || isempty(side), side = 'two'; end
    p_title(sprintf('%g%% CI on the mean mu, sigma KNOWN (Z interval)  [Montgomery 8-2]', 100*conf));
    p_step(1, 'sigma is known, so use Z = (Xbar - mu)/(sigma/sqrt(n)), which is N(0,1).');
    p_step(2, 'Given: xbar = %s, sigma = %s, n = %d, confidence = %g%% so alpha = %s.', nstr(xbar), nstr(sigma), n, 100*conf, nstr(1-conf));
    se = sigma / sqrt(n);
    p_step(3, 'Standard error: sigma/sqrt(n) = %s/sqrt(%d) = %s.', nstr(sigma), n, nstr(se));
    R = ciCore(xbar, se, @z_a, 'z', conf, side, 'mu');
end

function R = ci_mean_z_data(x, sigma, conf, side)
% Same as ci_mean_z but computes xbar from the data vector.
    if nargin < 3 || isempty(conf), conf = 0.95; end
    if nargin < 4 || isempty(side), side = 'two'; end
    x = x(:); n = numel(x);
    fprintf('\nFrom the data: n = %d, xbar = sum(x)/n = %s/%d = %s.\n', n, nstr(sum(x)), n, nstr(mean(x)));
    R = ci_mean_z(mean(x), sigma, n, conf, side);
end

function R = ci_mean_t(xbar, s, n, conf, side)
% CI on mu with sigma UNKNOWN (t with n-1 df).
    if nargin < 4 || isempty(conf), conf = 0.95; end
    if nargin < 5 || isempty(side), side = 'two'; end
    df = n - 1;
    p_title(sprintf('%g%% CI on the mean mu, sigma UNKNOWN (t interval)  [Montgomery 8-3]', 100*conf));
    p_step(1, 'sigma is unknown and is replaced by s, so use T = (Xbar - mu)/(S/sqrt(n)), t with n-1 = %d df.', df);
    p_step(2, 'Given: xbar = %s, s = %s, n = %d, confidence = %g%% so alpha = %s.', nstr(xbar), nstr(s), n, 100*conf, nstr(1-conf));
    se = s / sqrt(n);
    p_step(3, 'Standard error: s/sqrt(n) = %s/sqrt(%d) = %s.', nstr(s), n, nstr(se));
    R = ciCore(xbar, se, @(a) t_a(a, df), sprintf('t(df=%d)', df), conf, side, 'mu');
    R.df = df;
end

function R = ci_mean_t_data(x, conf, side)
% t interval straight from the data vector.
    if nargin < 2 || isempty(conf), conf = 0.95; end
    if nargin < 3 || isempty(side), side = 'two'; end
    x = x(:); n = numel(x);
    fprintf('\nFrom the data: n = %d, xbar = %s, s = sqrt(sum((x-xbar)^2)/(n-1)) = %s.\n', n, nstr(mean(x)), nstr(std(x)));
    R = ci_mean_t(mean(x), std(x), n, conf, side);
end

function R = ci_var_chi2(s2, n, conf, side)
% CI on sigma^2 (and sigma) for a normal population. INPUT IS THE SAMPLE VARIANCE s^2.
    if nargin < 3 || isempty(conf), conf = 0.95; end
    if nargin < 4 || isempty(side), side = 'two'; end
    alpha = 1 - conf; df = n - 1;
    p_title(sprintf('%g%% CI on the variance sigma^2 (chi-square)  [Montgomery 8-4]', 100*conf));
    p_step(1, 'Normal population, so X^2 = (n-1)S^2/sigma^2 is chi-square with n-1 = %d df.', df);
    p_step(2, 'Given: s^2 = %s (s = %s), n = %d, confidence = %g%% so alpha = %s.', nstr(s2), nstr(sqrt(s2)), n, 100*conf, nstr(alpha));
    num = df * s2;
    p_step(3, '(n-1)s^2 = %d x %s = %s.', df, nstr(s2), nstr(num));
    switch lower(side)
        case 'two'
            cU = chi2_a(alpha/2, df); cL = chi2_a(1 - alpha/2, df);
            p_step(4, 'Critical values: chi2_{alpha/2,n-1} = chi2_{%s,%d} = %s (large),  chi2_{1-alpha/2,n-1} = chi2_{%s,%d} = %s (small).', nstr(alpha/2), df, nstr(cU), nstr(1-alpha/2), df, nstr(cL));
            lo = num / cU; hi = num / cL;
            p_step(5, 'Interval: (n-1)s^2/chi2_{alpha/2} <= sigma^2 <= (n-1)s^2/chi2_{1-alpha/2}:  %s/%s <= sigma^2 <= %s/%s.', nstr(num), nstr(cU), nstr(num), nstr(cL));
            p_line('%s <= sigma^2 <= %s', nstr(lo), nstr(hi));
            p_step(6, 'Take square roots for sigma: %s <= sigma <= %s.', nstr(sqrt(lo)), nstr(sqrt(hi)));
            p_obs('Interpretation: we are %g%% confident that the population variance lies between %s and %s (standard deviation between %s and %s).', 100*conf, nstr(lo), nstr(hi), nstr(sqrt(lo)), nstr(sqrt(hi)));
            p_obs('Common mistake: the LARGER chi-square value goes in the denominator of the LOWER limit. The interval is not symmetric about s^2.');
        case 'lower'
            cU = chi2_a(alpha, df); lo = num / cU; hi = Inf; cL = NaN;
            p_step(4, 'Lower bound: sigma^2 >= (n-1)s^2/chi2_{alpha,n-1} = %s/%s = %s  (sigma >= %s).', nstr(num), nstr(cU), nstr(lo), nstr(sqrt(lo)));
            p_obs('Interpretation: we are %g%% confident that sigma^2 is at least %s.', 100*conf, nstr(lo));
        case 'upper'
            cL = chi2_a(1 - alpha, df); hi = num / cL; lo = 0; cU = NaN;
            p_step(4, 'Upper bound: sigma^2 <= (n-1)s^2/chi2_{1-alpha,n-1} = %s/%s = %s  (sigma <= %s).', nstr(num), nstr(cL), nstr(hi), nstr(sqrt(hi)));
            p_obs('Interpretation: we are %g%% confident that sigma^2 is at most %s.', 100*conf, nstr(hi));
    end
    R = struct('s2', s2, 'df', df, 'chiUpper', cU, 'chiLower', cL, 'lo', lo, 'hi', hi, 'sigmaLo', sqrt(lo), 'sigmaHi', sqrt(hi));
end

function R = ci_var_chi2_data(x, conf, side)
    if nargin < 2 || isempty(conf), conf = 0.95; end
    if nargin < 3 || isempty(side), side = 'two'; end
    x = x(:);
    fprintf('\nFrom the data: n = %d, s^2 = %s.\n', numel(x), nstr(var(x)));
    R = ci_var_chi2(var(x), numel(x), conf, side);
end

function R = ci_prop(x, n, conf, side)
% CI on a proportion p: normal-approximation (Wald) AND the more accurate (Wilson) interval.
    if nargin < 3 || isempty(conf), conf = 0.95; end
    if nargin < 4 || isempty(side), side = 'two'; end
    alpha = 1 - conf; ph = x / n;
    p_title(sprintf('%g%% CI on a proportion p  [Montgomery 8-5]', 100*conf));
    p_step(1, 'Point estimate: p_hat = x/n = %s/%d = %s.', nstr(x), n, nstr(ph));
    p_step(2, 'Check the normal approximation: n p_hat = %s and n(1 - p_hat) = %s (both should be >= 5).', nstr(n*ph), nstr(n*(1-ph)));
    se = sqrt(ph * (1 - ph) / n);
    p_step(3, 'Standard error: sqrt(p_hat(1-p_hat)/n) = sqrt(%s x %s / %d) = %s.', nstr(ph), nstr(1-ph), n, nstr(se));
    R = ciCore(ph, se, @z_a, 'z', conf, side, 'p');
    if strcmpi(side, 'two')
        z = z_a(alpha/2);
        cen = (ph + z^2/(2*n)) / (1 + z^2/n);
        half = z * sqrt(ph*(1-ph)/n + z^2/(4*n^2)) / (1 + z^2/n);
        R.wilsonLo = cen - half; R.wilsonHi = cen + half;
        p_line('More accurate (Wilson) interval: center = (p_hat + z^2/2n)/(1 + z^2/n) = %s, half-width = %s,', nstr(cen), nstr(half));
        p_line('so %s <= p <= %s.', nstr(R.wilsonLo), nstr(R.wilsonHi));
    end
end

function R = ci_prop_wilson(x, n, conf)
% Montgomery's more accurate two-sided CI on p (Eq. 8-27, Agresti-Coull/Wilson form).
    if nargin < 3 || isempty(conf), conf = 0.95; end
    z = z_a((1 - conf) / 2); ph = x / n;
    p_title(sprintf('%g%% accurate (Wilson) CI on a proportion', 100*conf));
    p_step(1, 'p_hat = %s/%d = %s, z_{alpha/2} = %s.', nstr(x), n, nstr(ph), nstr(z));
    cen = (ph + z^2/(2*n)) / (1 + z^2/n);
    half = z * sqrt(ph*(1-ph)/n + z^2/(4*n^2)) / (1 + z^2/n);
    p_step(2, 'Center = (p_hat + z^2/(2n))/(1 + z^2/n) = %s.', nstr(cen));
    p_step(3, 'Half-width = z sqrt(p_hat(1-p_hat)/n + z^2/(4n^2))/(1 + z^2/n) = %s.', nstr(half));
    p_step(4, 'Interval: %s <= p <= %s.', nstr(cen - half), nstr(cen + half));
    R = struct('lo', cen - half, 'hi', cen + half, 'center', cen);
end

function R = pi_mean(xbar, s, n, conf)
% Prediction interval for ONE future observation X_{n+1} (normal population).
    if nargin < 4 || isempty(conf), conf = 0.95; end
    df = n - 1; alpha = 1 - conf;
    p_title(sprintf('%g%% prediction interval for a future observation  [Montgomery 8-6]', 100*conf));
    p_step(1, 'Future value minus the mean, X_{n+1} - Xbar, has variance sigma^2 (1 + 1/n), so use t with n-1 = %d df.', df);
    c = t_a(alpha/2, df);
    p_step(2, 'Critical value: t_{%s,%d} = %s.', nstr(alpha/2), df, nstr(c));
    E = c * s * sqrt(1 + 1/n);
    p_step(3, 'Margin: t x s x sqrt(1 + 1/n) = %s x %s x %s = %s.', nstr(c), nstr(s), nstr(sqrt(1 + 1/n)), nstr(E));
    p_step(4, 'Interval: %s <= X_{n+1} <= %s.', nstr(xbar - E), nstr(xbar + E));
    p_obs('A prediction interval is wider than the CI on the mean because it also includes the scatter of a single observation (the "1 +" term).');
    R = struct('lo', xbar - E, 'hi', xbar + E, 'E', E);
end

function n = n_for_ci_mean(E, sigma, conf)
% Sample size so that the error |xbar - mu| <= E with confidence conf (sigma known).
    if nargin < 3 || isempty(conf), conf = 0.95; end
    z = z_a((1 - conf) / 2);
    raw = (z * sigma / E)^2;
    n = ceil(raw);
    p_title('Sample size for estimating a mean');
    p_step(1, 'n = (z_{alpha/2} sigma / E)^2 = (%s x %s / %s)^2 = %s.', nstr(z), nstr(sigma), nstr(E), nstr(raw));
    p_step(2, 'Always round UP: n = %d.', n);
end

function n = n_for_ci_prop(E, conf, p)
% Sample size for estimating p within E. If p is unknown use p = 0.5 (worst case).
    if nargin < 2 || isempty(conf), conf = 0.95; end
    if nargin < 3 || isempty(p), p = 0.5; end
    z = z_a((1 - conf) / 2);
    raw = (z / E)^2 * p * (1 - p);
    n = ceil(raw);
    p_title('Sample size for estimating a proportion');
    p_step(1, 'n = (z_{alpha/2}/E)^2 p(1-p) = (%s/%s)^2 x %s x %s = %s.', nstr(z), nstr(E), nstr(p), nstr(1-p), nstr(raw));
    p_step(2, 'Round UP: n = %d.', n);
end

function R = ci_2mean_z(x1bar, x2bar, sigma1, sigma2, n1, n2, conf, side)
% CI on mu1 - mu2 with both variances KNOWN.
    if nargin < 7 || isempty(conf), conf = 0.95; end
    if nargin < 8 || isempty(side), side = 'two'; end
    p_title(sprintf('%g%% CI on mu1 - mu2, variances KNOWN (Z)  [Montgomery 10-2]', 100*conf));
    est = x1bar - x2bar;
    p_step(1, 'Point estimate: xbar1 - xbar2 = %s - %s = %s.', nstr(x1bar), nstr(x2bar), nstr(est));
    se = sqrt(sigma1^2/n1 + sigma2^2/n2);
    p_step(2, 'Standard error: sqrt(sigma1^2/n1 + sigma2^2/n2) = sqrt(%s/%d + %s/%d) = %s.', nstr(sigma1^2), n1, nstr(sigma2^2), n2, nstr(se));
    p_step(3, 'Statistic: Z (both sigmas known).');
    R = ciCore(est, se, @z_a, 'z', conf, side, 'mu1 - mu2');
end

function R = ci_2mean_pooled(x1bar, x2bar, s1, s2, n1, n2, conf, side)
% CI on mu1 - mu2, variances unknown but EQUAL (pooled t, n1+n2-2 df).
    if nargin < 7 || isempty(conf), conf = 0.95; end
    if nargin < 8 || isempty(side), side = 'two'; end
    df = n1 + n2 - 2;
    p_title(sprintf('%g%% CI on mu1 - mu2, equal unknown variances (pooled t)  [Montgomery 10-3]', 100*conf));
    est = x1bar - x2bar;
    Sp2 = ((n1-1)*s1^2 + (n2-1)*s2^2) / df; Sp = sqrt(Sp2);
    p_step(1, 'Point estimate: xbar1 - xbar2 = %s - %s = %s.', nstr(x1bar), nstr(x2bar), nstr(est));
    p_step(2, 'Pooled variance: Sp^2 = [(n1-1)s1^2 + (n2-1)s2^2]/(n1+n2-2) = [%d x %s + %d x %s]/%d = %s, Sp = %s.', n1-1, nstr(s1^2), n2-1, nstr(s2^2), df, nstr(Sp2), nstr(Sp));
    se = Sp * sqrt(1/n1 + 1/n2);
    p_step(3, 'Standard error: Sp sqrt(1/n1 + 1/n2) = %s x %s = %s, with %d df.', nstr(Sp), nstr(sqrt(1/n1 + 1/n2)), nstr(se), df);
    R = ciCore(est, se, @(a) t_a(a, df), sprintf('t(df=%d)', df), conf, side, 'mu1 - mu2');
    R.Sp = Sp; R.df = df;
end

function R = ci_2mean_welch(x1bar, x2bar, s1, s2, n1, n2, conf)
% CI on mu1 - mu2, variances unknown and NOT assumed equal (Welch).
    if nargin < 7 || isempty(conf), conf = 0.95; end
    v1 = s1^2/n1; v2 = s2^2/n2;
    nu = (v1 + v2)^2 / (v1^2/(n1-1) + v2^2/(n2-1));
    p_title(sprintf('%g%% CI on mu1 - mu2, unequal variances (Welch t)  [Montgomery 10-3]', 100*conf));
    est = x1bar - x2bar; se = sqrt(v1 + v2);
    p_step(1, 'Estimate %s, standard error sqrt(s1^2/n1 + s2^2/n2) = %s.', nstr(est), nstr(se));
    p_step(2, 'Welch degrees of freedom nu = (s1^2/n1 + s2^2/n2)^2 / [ (s1^2/n1)^2/(n1-1) + (s2^2/n2)^2/(n2-1) ] = %s, use %d.', nstr(nu), floor(nu));
    p_step(3, 'Statistic: t with %d df.', floor(nu));
    R = ciCore(est, se, @(a) t_a(a, floor(nu)), sprintf('t(df=%d)', floor(nu)), conf, 'two', 'mu1 - mu2');
    R.nu = nu;
end

function R = ci_2prop(x1, n1, x2, n2, conf)
% CI on p1 - p2.
    if nargin < 5 || isempty(conf), conf = 0.95; end
    p1 = x1/n1; p2 = x2/n2;
    p_title(sprintf('%g%% CI on p1 - p2  [Montgomery 10-6]', 100*conf));
    p_step(1, 'p1_hat = %s, p2_hat = %s, difference = %s.', nstr(p1), nstr(p2), nstr(p1 - p2));
    se = sqrt(p1*(1-p1)/n1 + p2*(1-p2)/n2);
    p_step(2, 'Standard error sqrt(p1(1-p1)/n1 + p2(1-p2)/n2) = %s.', nstr(se));
    p_step(3, 'Statistic: Z (large samples).');
    R = ciCore(p1 - p2, se, @z_a, 'z', conf, 'two', 'p1 - p2');
end

function R = ci_ratio_var(s1sq, s2sq, n1, n2, conf)
% CI on sigma1^2/sigma2^2 using the F distribution.
    if nargin < 5 || isempty(conf), conf = 0.95; end
    a = 1 - conf;
    p_title(sprintf('%g%% CI on sigma1^2/sigma2^2 (F)  [Montgomery 10-5]', 100*conf));
    r = s1sq / s2sq;
    fU = f_a(a/2, n2-1, n1-1); fL = f_a(1 - a/2, n2-1, n1-1);
    p_step(1, 's1^2/s2^2 = %s/%s = %s.', nstr(s1sq), nstr(s2sq), nstr(r));
    p_step(2, 'f_{1-alpha/2,n2-1,n1-1} = %s, f_{alpha/2,n2-1,n1-1} = %s.', nstr(fL), nstr(fU));
    p_step(3, 'Interval: %s x %s <= sigma1^2/sigma2^2 <= %s x %s, so %s to %s.', nstr(r), nstr(fL), nstr(r), nstr(fU), nstr(r*fL), nstr(r*fU));
    if r*fL <= 1 && r*fU >= 1
        p_obs('The interval contains 1, so equal variances are plausible.');
    else
        p_obs('The interval excludes 1, so the variances differ.');
    end
    R = struct('lo', r*fL, 'hi', r*fU);
end

% =====================================================================
% F. HYPOTHESIS TESTS: ONE SAMPLE (Montgomery Ch 9)
% =====================================================================
function R = ztest_mean(xbar, mu0, sigma, n, alpha, tail, muTrue, label)
% One-sample Z test on a mean, sigma KNOWN.
%   tail: 'two' (H1: mu ~= mu0), 'upper' (H1: mu > mu0), 'lower' (H1: mu < mu0)
%   muTrue (optional): true mean(s) for the Type II error beta and power.
    if nargin < 5 || isempty(alpha), alpha = 0.05; end
    if nargin < 6 || isempty(tail), tail = 'two'; end
    if nargin < 7, muTrue = []; end
    if nargin < 8 || isempty(label), label = 'the true mean'; end
    tail = normTail(tail);
    p_title('One-sample Z test on a mean (sigma KNOWN)  [Montgomery 9-2]');
    p_step(1, 'Parameter of interest: mu, %s.', label);
    p_step(2, 'Hypotheses: H0: mu = %s   versus   H1: mu %s %s   (%s test).', nstr(mu0), relSym(tail), nstr(mu0), tailName(tail));
    p_step(3, 'Significance level: alpha = %s.', nstr(alpha));
    p_step(4, 'Test statistic: sigma is KNOWN, so z0 = (xbar - mu0)/(sigma/sqrt(n)), which is N(0,1) when H0 is true.');
    se = sigma / sqrt(n); z0 = (xbar - mu0) / se;
    p_step(5, 'Computation: sigma/sqrt(n) = %s/sqrt(%d) = %s;  z0 = (%s - %s)/%s = %s.', nstr(sigma), n, nstr(se), nstr(xbar), nstr(mu0), nstr(se), nstr(z0));
    [pval, crit, rej] = decideSym(z0, alpha, tail, @Phi, @z_a, 'z', 'Phi');
    p_conclusion(rej, pval, alpha, sprintf('%s %s %s', label, relText(tail), nstr(mu0)));
    R = struct('z0', z0, 'pval', pval, 'crit', crit, 'reject', rej, 'se', se);
    if ~isempty(muTrue)
        R.beta = beta_z_mean(mu0, muTrue, sigma, n, alpha, tail);
        R.power = 1 - R.beta;
    end
end

function R = ztest_mean_data(x, mu0, sigma, alpha, tail, muTrue, label)
% Z test straight from a data vector (sigma known).
    if nargin < 4 || isempty(alpha), alpha = 0.05; end
    if nargin < 5 || isempty(tail), tail = 'two'; end
    if nargin < 6, muTrue = []; end
    if nargin < 7, label = []; end
    x = x(:); n = numel(x);
    fprintf('\nFrom the data: n = %d, xbar = sum(x)/n = %s/%d = %s.\n', n, nstr(sum(x)), n, nstr(mean(x)));
    R = ztest_mean(mean(x), mu0, sigma, n, alpha, tail, muTrue, label);
end

function beta = beta_z_mean(mu0, muTrue, sigma, n, alpha, tail)
% Type II error beta = P(fail to reject H0 | mu = muTrue), Z test. muTrue may be a vector.
    if nargin < 6 || isempty(tail), tail = 'two'; end
    tail = normTail(tail);
    se = sigma / sqrt(n);
    beta = zeros(size(muTrue));
    p_title('Type II error (beta) and power of the Z test on a mean  [Montgomery 9-2.3]');
    p_line('Setup: mu0 = %s, sigma = %s, n = %d, alpha = %s, H1: mu %s mu0.', nstr(mu0), nstr(sigma), n, nstr(alpha), relSym(tail));
    for i = 1:numel(muTrue)
        mu1 = muTrue(i); dl = mu1 - mu0; d = dl / se;
        fprintf('\n  -- True mean mu = %s, so delta = mu - mu0 = %s --\n', nstr(mu1), nstr(dl));
        p_step(1, 'delta sqrt(n)/sigma = (%s) x sqrt(%d)/%s = %s.', nstr(dl), n, nstr(sigma), nstr(d));
        switch tail
            case 'two'
                z = z_a(alpha / 2);
                p_step(2, 'Two-tailed formula: beta = Phi(z_{alpha/2} - delta sqrt(n)/sigma) - Phi(-z_{alpha/2} - delta sqrt(n)/sigma), z_{alpha/2} = %s.', nstr(z));
                a1 = z - d; a2 = -z - d; b = Phi(a1) - Phi(a2);
                p_step(3, 'beta = Phi(%s) - Phi(%s) = %s - %s = %s.', nstr(a1), nstr(a2), nstr(Phi(a1)), nstr(Phi(a2)), nstr(b));
                lo = mu0 - z*se; hi = mu0 + z*se;
                p_line('Check by the acceptance region: H0 is NOT rejected when %s <= xbar <= %s.', nstr(lo), nstr(hi));
                p_line('beta = P(%s <= Xbar <= %s | mu = %s) = Phi((%s - %s)/%s) - Phi((%s - %s)/%s) = %s.', nstr(lo), nstr(hi), nstr(mu1), nstr(hi), nstr(mu1), nstr(se), nstr(lo), nstr(mu1), nstr(se), nstr(Phi((hi-mu1)/se) - Phi((lo-mu1)/se)));
            case 'upper'
                z = z_a(alpha);
                p_step(2, 'Upper-tailed formula: beta = Phi(z_{alpha} - delta sqrt(n)/sigma), z_{alpha} = %s.', nstr(z));
                a1 = z - d; b = Phi(a1);
                p_step(3, 'beta = Phi(%s - %s) = Phi(%s) = %s.', nstr(z), nstr(d), nstr(a1), nstr(b));
                hi = mu0 + z*se;
                p_line('Check: H0 is not rejected when xbar <= %s; beta = P(Xbar <= %s | mu = %s) = Phi(%s) = %s.', nstr(hi), nstr(hi), nstr(mu1), nstr((hi-mu1)/se), nstr(Phi((hi-mu1)/se)));
            otherwise
                z = z_a(alpha);
                p_step(2, 'Lower-tailed formula: beta = 1 - Phi(-z_{alpha} - delta sqrt(n)/sigma), z_{alpha} = %s.', nstr(z));
                a1 = -z - d; b = 1 - Phi(a1);
                p_step(3, 'beta = 1 - Phi(%s) = %s.', nstr(a1), nstr(b));
                lo = mu0 - z*se;
                p_line('Check: H0 is not rejected when xbar >= %s; beta = P(Xbar >= %s | mu = %s) = %s.', nstr(lo), nstr(lo), nstr(mu1), nstr(1 - Phi((lo-mu1)/se)));
        end
        beta(i) = b;
        p_step(4, 'Power = 1 - beta = %s.', nstr(1 - b));
        p_obs('If the true mean is %s, the probability of a Type II error (failing to reject the false H0) is %s, about %.2f%%.', nstr(mu1), nstr(b), 100*b);
    end
end

function n = n_for_beta_z(mu0, mu1, sigma, alpha, beta, tail)
% Sample size so that the Z test has Type II error beta at mu = mu1.
    if nargin < 6 || isempty(tail), tail = 'two'; end
    tail = normTail(tail);
    dl = mu1 - mu0; zb = z_a(beta);
    p_title('Sample size for a required beta (Z test on a mean)  [Montgomery 9-2.4]');
    if strcmp(tail, 'two')
        za = z_a(alpha/2);
        raw = (za + zb)^2 * sigma^2 / dl^2;
        p_step(1, 'Two-sided: n = (z_{alpha/2} + z_{beta})^2 sigma^2 / delta^2 = (%s + %s)^2 x %s / %s.', nstr(za), nstr(zb), nstr(sigma^2), nstr(dl^2));
    else
        za = z_a(alpha);
        raw = (za + zb)^2 * sigma^2 / dl^2;
        p_step(1, 'One-sided: n = (z_{alpha} + z_{beta})^2 sigma^2 / delta^2 = (%s + %s)^2 x %s / %s.', nstr(za), nstr(zb), nstr(sigma^2), nstr(dl^2));
    end
    n = ceil(raw);
    p_step(2, 'n = %s, round UP to n = %d.', nstr(raw), n);
end

function ocCurve_z(mu0, sigma, n, alpha, tail, muGrid)
% Operating characteristic curve: beta versus the true mean.
    if nargin < 5 || isempty(tail), tail = 'two'; end
    if nargin < 6 || isempty(muGrid), muGrid = linspace(mu0 - 4*sigma/sqrt(n), mu0 + 4*sigma/sqrt(n), 201); end
    tail = normTail(tail); se = sigma/sqrt(n); d = (muGrid - mu0)/se;
    switch tail
        case 'two',   b = Phi(z_a(alpha/2) - d) - Phi(-z_a(alpha/2) - d);
        case 'upper', b = Phi(z_a(alpha) - d);
        otherwise,    b = 1 - Phi(-z_a(alpha) - d);
    end
    figure; plot(muGrid, b, 'LineWidth', 1.5); hold on; plot(muGrid, 1 - b, '--', 'LineWidth', 1.5); grid on;
    xlabel('true mean \mu'); ylabel('probability'); legend('\beta (Type II error)', 'power = 1 - \beta', 'Location', 'best');
    title(sprintf('OC curve: \\mu_0 = %g, \\sigma = %g, n = %d, \\alpha = %g', mu0, sigma, n, alpha));
end

function R = ttest_mean(xbar, mu0, s, n, alpha, tail, label)
% One-sample t test on a mean, sigma UNKNOWN (normal population).
    if nargin < 5 || isempty(alpha), alpha = 0.05; end
    if nargin < 6 || isempty(tail), tail = 'two'; end
    if nargin < 7 || isempty(label), label = 'the true mean'; end
    tail = normTail(tail); df = n - 1;
    p_title('One-sample t test on a mean (sigma UNKNOWN)  [Montgomery 9-3]');
    p_step(1, 'Parameter of interest: mu, %s.', label);
    p_step(2, 'Hypotheses: H0: mu = %s   versus   H1: mu %s %s   (%s test).', nstr(mu0), relSym(tail), nstr(mu0), tailName(tail));
    p_step(3, 'Significance level: alpha = %s.', nstr(alpha));
    p_step(4, 'Test statistic: sigma is UNKNOWN, so t0 = (xbar - mu0)/(s/sqrt(n)), t with n-1 = %d df under H0.', df);
    se = s / sqrt(n); t0 = (xbar - mu0) / se;
    p_step(5, 'Computation: s/sqrt(n) = %s/sqrt(%d) = %s;  t0 = (%s - %s)/%s = %s.', nstr(s), n, nstr(se), nstr(xbar), nstr(mu0), nstr(se), nstr(t0));
    [pval, crit, rej] = decideSym(t0, alpha, tail, @(t) tCDF(t, df), @(a) t_a(a, df), 't', sprintf('F_t%d', df));
    p_conclusion(rej, pval, alpha, sprintf('%s %s %s', label, relText(tail), nstr(mu0)));
    R = struct('t0', t0, 'df', df, 'pval', pval, 'crit', crit, 'reject', rej, 'se', se);
end

function R = ttest_mean_data(x, mu0, alpha, tail, label)
% t test straight from a data vector.
    if nargin < 3 || isempty(alpha), alpha = 0.05; end
    if nargin < 4 || isempty(tail), tail = 'two'; end
    if nargin < 5, label = []; end
    x = x(:); n = numel(x);
    fprintf('\nFrom the data: n = %d, xbar = %s, s = %s (n-1 in the denominator).\n', n, nstr(mean(x)), nstr(std(x)));
    R = ttest_mean(mean(x), mu0, std(x), n, alpha, tail, label);
end

function R = chi2test_var(s2, sigma0sq, n, alpha, tail, label)
% Chi-square test on a variance. INPUTS ARE VARIANCES (s^2 and sigma0^2), not standard deviations.
    if nargin < 4 || isempty(alpha), alpha = 0.05; end
    if nargin < 5 || isempty(tail), tail = 'two'; end
    if nargin < 6 || isempty(label), label = 'the population variance'; end
    tail = normTail(tail); df = n - 1;
    p_title('Chi-square test on a variance (normal population)  [Montgomery 9-4]');
    p_step(1, 'Parameter of interest: sigma^2, %s.', label);
    p_step(2, 'Hypotheses: H0: sigma^2 = %s   versus   H1: sigma^2 %s %s   (%s test).', nstr(sigma0sq), relSym(tail), nstr(sigma0sq), tailName(tail));
    p_step(3, 'Significance level: alpha = %s.', nstr(alpha));
    p_step(4, 'Test statistic: X0^2 = (n-1)s^2/sigma0^2, chi-square with n-1 = %d df under H0.', df);
    X0 = df * s2 / sigma0sq;
    p_step(5, 'Computation: X0^2 = %d x %s / %s = %s.', df, nstr(s2), nstr(sigma0sq), nstr(X0));
    F = chi2CDF(X0, df);
    switch tail
        case 'two'
            cU = chi2_a(alpha/2, df); cL = chi2_a(1 - alpha/2, df);
            rej = X0 > cU || X0 < cL; pval = 2 * min(F, 1 - F);
            p_step(6, 'Rejection region: X0^2 > chi2_{%s,%d} = %s  or  X0^2 < chi2_{%s,%d} = %s.', nstr(alpha/2), df, nstr(cU), nstr(1-alpha/2), df, nstr(cL));
            p_step(7, 'P-value = 2 x min(P(X^2 < X0^2), P(X^2 > X0^2)) = 2 x min(%s, %s) = %s.', nstr(F), nstr(1-F), nstr(pval));
            crit = [cL cU];
        case 'upper'
            cU = chi2_a(alpha, df); rej = X0 > cU; pval = 1 - F; crit = cU;
            p_step(6, 'Rejection region: X0^2 > chi2_{%s,%d} = %s.', nstr(alpha), df, nstr(cU));
            p_step(7, 'P-value = P(X^2 > %s) = %s.', nstr(X0), nstr(pval));
        otherwise
            cL = chi2_a(1 - alpha, df); rej = X0 < cL; pval = F; crit = cL;
            p_step(6, 'Rejection region: X0^2 < chi2_{%s,%d} = %s.', nstr(1-alpha), df, nstr(cL));
            p_step(7, 'P-value = P(X^2 < %s) = %s.', nstr(X0), nstr(pval));
    end
    p_conclusion(rej, pval, alpha, sprintf('%s %s %s', label, relText(tail), nstr(sigma0sq)));
    R = struct('X0', X0, 'df', df, 'pval', pval, 'crit', crit, 'reject', rej);
end

function R = chi2test_var_data(x, sigma0sq, alpha, tail, label)
    if nargin < 3 || isempty(alpha), alpha = 0.05; end
    if nargin < 4 || isempty(tail), tail = 'two'; end
    if nargin < 5, label = []; end
    x = x(:);
    fprintf('\nFrom the data: n = %d, s^2 = %s (s = %s).\n', numel(x), nstr(var(x)), nstr(std(x)));
    R = chi2test_var(var(x), sigma0sq, numel(x), alpha, tail, label);
end

function R = ztest_prop(x, n, p0, alpha, tail, pTrue, label)
% Z test on a proportion (large sample). pTrue (optional) gives beta.
    if nargin < 4 || isempty(alpha), alpha = 0.05; end
    if nargin < 5 || isempty(tail), tail = 'two'; end
    if nargin < 6, pTrue = []; end
    if nargin < 7 || isempty(label), label = 'the true proportion'; end
    tail = normTail(tail);
    p_title('Z test on a proportion  [Montgomery 9-5]');
    p_step(1, 'Parameter of interest: p, %s.', label);
    p_step(2, 'Hypotheses: H0: p = %s   versus   H1: p %s %s   (%s test).', nstr(p0), relSym(tail), nstr(p0), tailName(tail));
    p_step(3, 'Significance level: alpha = %s.', nstr(alpha));
    p_step(4, 'Test statistic: z0 = (x - n p0)/sqrt(n p0 (1 - p0)) = (p_hat - p0)/sqrt(p0(1-p0)/n). Use p0 (NOT p_hat) under the root.');
    ph = x / n; se = sqrt(p0 * (1 - p0) / n); z0 = (ph - p0) / se;
    p_step(5, 'Computation: p_hat = %s/%d = %s;  sqrt(p0(1-p0)/n) = sqrt(%s x %s/%d) = %s;  z0 = (%s - %s)/%s = %s.', nstr(x), n, nstr(ph), nstr(p0), nstr(1-p0), n, nstr(se), nstr(ph), nstr(p0), nstr(se), nstr(z0));
    [pval, crit, rej] = decideSym(z0, alpha, tail, @Phi, @z_a, 'z', 'Phi');
    p_conclusion(rej, pval, alpha, sprintf('%s %s %s', label, relText(tail), nstr(p0)));
    R = struct('phat', ph, 'z0', z0, 'pval', pval, 'crit', crit, 'reject', rej);
    if ~isempty(pTrue), R.beta = beta_prop(p0, pTrue, n, alpha, tail); end
end

function beta = beta_prop(p0, pTrue, n, alpha, tail)
% Type II error for the Z test on a proportion (Montgomery Eq. 9-34 to 9-36).
    if nargin < 5 || isempty(tail), tail = 'two'; end
    tail = normTail(tail);
    beta = zeros(size(pTrue));
    p_title('Type II error for the test on a proportion');
    s0 = sqrt(p0*(1-p0)/n);
    p_line('Setup: p0 = %s, n = %d, alpha = %s, H1: p %s p0, sqrt(p0(1-p0)/n) = %s.', nstr(p0), n, nstr(alpha), relSym(tail), nstr(s0));
    for i = 1:numel(pTrue)
        p = pTrue(i); s1 = sqrt(p*(1-p)/n);
        fprintf('\n  -- True p = %s, sqrt(p(1-p)/n) = %s --\n', nstr(p), nstr(s1));
        switch tail
            case 'two'
                z = z_a(alpha/2);
                a1 = (p0 - p + z*s0)/s1; a2 = (p0 - p - z*s0)/s1; b = Phi(a1) - Phi(a2);
                p_step(1, 'beta = Phi[(p0 - p + z_{alpha/2} sqrt(p0 q0/n))/sqrt(pq/n)] - Phi[(p0 - p - z_{alpha/2} sqrt(p0 q0/n))/sqrt(pq/n)], z_{alpha/2} = %s.', nstr(z));
                p_step(2, 'beta = Phi(%s) - Phi(%s) = %s.', nstr(a1), nstr(a2), nstr(b));
            case 'upper'
                z = z_a(alpha);
                a1 = (p0 - p + z*s0)/s1; b = Phi(a1);
                p_step(1, 'H1: p > p0: beta = Phi[(p0 - p + z_{alpha} sqrt(p0 q0/n))/sqrt(pq/n)], z_{alpha} = %s.', nstr(z));
                p_step(2, 'beta = Phi((%s - %s + %s x %s)/%s) = Phi(%s) = %s.', nstr(p0), nstr(p), nstr(z), nstr(s0), nstr(s1), nstr(a1), nstr(b));
            otherwise
                z = z_a(alpha);
                a1 = (p0 - p - z*s0)/s1; b = 1 - Phi(a1);
                p_step(1, 'H1: p < p0: beta = 1 - Phi[(p0 - p - z_{alpha} sqrt(p0 q0/n))/sqrt(pq/n)], z_{alpha} = %s.', nstr(z));
                p_step(2, 'beta = 1 - Phi((%s - %s - %s x %s)/%s) = 1 - Phi(%s) = %s.', nstr(p0), nstr(p), nstr(z), nstr(s0), nstr(s1), nstr(a1), nstr(b));
        end
        beta(i) = b;
        p_step(3, 'Power = 1 - beta = %s.', nstr(1 - b));
        p_obs('If the true proportion is %s, the test misses it with probability %s.', nstr(p), nstr(b));
    end
end

% =====================================================================
% G. HYPOTHESIS TESTS: TWO SAMPLES (Montgomery Ch 10)
% =====================================================================
function R = ztest_2mean(x1bar, x2bar, sigma1, sigma2, n1, n2, delta0, alpha, tail, deltaTrue, label)
% Two-sample Z test on mu1 - mu2, both variances KNOWN. deltaTrue (optional) gives beta.
    if nargin < 7 || isempty(delta0), delta0 = 0; end
    if nargin < 8 || isempty(alpha), alpha = 0.05; end
    if nargin < 9 || isempty(tail), tail = 'two'; end
    if nargin < 10, deltaTrue = []; end
    if nargin < 11 || isempty(label), label = 'the difference in means mu1 - mu2'; end
    tail = normTail(tail);
    p_title('Two-sample Z test on mu1 - mu2 (variances KNOWN)  [Montgomery 10-2]');
    p_step(1, 'Parameter of interest: mu1 - mu2, %s.', label);
    p_step(2, 'Hypotheses: H0: mu1 - mu2 = %s   versus   H1: mu1 - mu2 %s %s   (%s test).', nstr(delta0), relSym(tail), nstr(delta0), tailName(tail));
    p_step(3, 'Significance level: alpha = %s.', nstr(alpha));
    p_step(4, 'Test statistic: z0 = (xbar1 - xbar2 - Delta0)/sqrt(sigma1^2/n1 + sigma2^2/n2), N(0,1) under H0.');
    se = sqrt(sigma1^2/n1 + sigma2^2/n2);
    z0 = (x1bar - x2bar - delta0) / se;
    p_step(5, 'Computation: sqrt(%s/%d + %s/%d) = %s;  z0 = (%s - %s - %s)/%s = %s.', nstr(sigma1^2), n1, nstr(sigma2^2), n2, nstr(se), nstr(x1bar), nstr(x2bar), nstr(delta0), nstr(se), nstr(z0));
    [pval, crit, rej] = decideSym(z0, alpha, tail, @Phi, @z_a, 'z', 'Phi');
    p_conclusion(rej, pval, alpha, sprintf('%s %s %s', label, relText(tail), nstr(delta0)));
    R = struct('z0', z0, 'pval', pval, 'crit', crit, 'reject', rej, 'se', se);
    if ~isempty(deltaTrue)
        R.beta = beta_z_2mean(delta0, deltaTrue, sigma1, sigma2, n1, n2, alpha, tail);
    end
end

function beta = beta_z_2mean(delta0, deltaTrue, sigma1, sigma2, n1, n2, alpha, tail)
% Type II error for the two-sample Z test (Montgomery 10-2.2).
    if nargin < 8 || isempty(tail), tail = 'two'; end
    tail = normTail(tail);
    se = sqrt(sigma1^2/n1 + sigma2^2/n2);
    beta = zeros(size(deltaTrue));
    p_title('Type II error (beta) of the two-sample Z test');
    p_line('Setup: Delta0 = %s, sqrt(sigma1^2/n1 + sigma2^2/n2) = %s, alpha = %s, H1: mu1 - mu2 %s Delta0.', nstr(delta0), nstr(se), nstr(alpha), relSym(tail));
    for i = 1:numel(deltaTrue)
        D = deltaTrue(i); d = (D - delta0) / se;
        fprintf('\n  -- True difference mu1 - mu2 = %s --\n', nstr(D));
        p_step(1, '(Delta - Delta0)/sqrt(sigma1^2/n1 + sigma2^2/n2) = (%s - %s)/%s = %s.', nstr(D), nstr(delta0), nstr(se), nstr(d));
        switch tail
            case 'two'
                z = z_a(alpha/2); a1 = z - d; a2 = -z - d; b = Phi(a1) - Phi(a2);
                p_step(2, 'beta = Phi(z_{alpha/2} - %s) - Phi(-z_{alpha/2} - %s) = Phi(%s) - Phi(%s) = %s.', nstr(d), nstr(d), nstr(a1), nstr(a2), nstr(b));
            case 'upper'
                z = z_a(alpha); a1 = z - d; b = Phi(a1);
                p_step(2, 'beta = Phi(z_{alpha} - %s) = Phi(%s - %s) = Phi(%s) = %s.', nstr(d), nstr(z), nstr(d), nstr(a1), nstr(b));
            otherwise
                z = z_a(alpha); a1 = -z - d; b = 1 - Phi(a1);
                p_step(2, 'beta = 1 - Phi(-z_{alpha} - %s) = 1 - Phi(%s) = %s.', nstr(d), nstr(a1), nstr(b));
        end
        beta(i) = b;
        p_step(3, 'Power = 1 - beta = %s.', nstr(1 - b));
        p_obs('If the true difference is %s, the probability of a Type II error is %s.', nstr(D), nstr(b));
    end
end

function n = n_for_beta_z2(delta0, deltaTrue, sigma1, sigma2, alpha, beta, tail)
% Common sample size n = n1 = n2 for a required beta (two-sample Z test).
    if nargin < 7 || isempty(tail), tail = 'two'; end
    tail = normTail(tail); zb = z_a(beta);
    if strcmp(tail, 'two'), za = z_a(alpha/2); else, za = z_a(alpha); end
    raw = (za + zb)^2 * (sigma1^2 + sigma2^2) / (deltaTrue - delta0)^2;
    n = ceil(raw);
    p_title('Sample size n1 = n2 for a required beta (two-sample Z)');
    p_step(1, 'n = (z + z_beta)^2 (sigma1^2 + sigma2^2)/(Delta - Delta0)^2 = (%s + %s)^2 x %s / %s = %s.', nstr(za), nstr(zb), nstr(sigma1^2 + sigma2^2), nstr((deltaTrue - delta0)^2), nstr(raw));
    p_step(2, 'Round UP: n1 = n2 = %d.', n);
end

function R = ttest_2pooled(x1bar, x2bar, s1, s2, n1, n2, delta0, alpha, tail, label)
% Two-sample pooled t test (Case 1: variances unknown but EQUAL). Also prints the CI.
    if nargin < 7 || isempty(delta0), delta0 = 0; end
    if nargin < 8 || isempty(alpha), alpha = 0.05; end
    if nargin < 9 || isempty(tail), tail = 'two'; end
    if nargin < 10 || isempty(label), label = 'the difference in means mu1 - mu2'; end
    tail = normTail(tail); df = n1 + n2 - 2;
    p_title('Two-sample pooled t test (equal unknown variances, Case 1)  [Montgomery 10-3]');
    p_step(1, 'Parameter of interest: mu1 - mu2, %s.', label);
    p_step(2, 'Hypotheses: H0: mu1 - mu2 = %s   versus   H1: mu1 - mu2 %s %s   (%s test).', nstr(delta0), relSym(tail), nstr(delta0), tailName(tail));
    p_step(3, 'Significance level: alpha = %s. Assumptions: two independent normal samples with sigma1 = sigma2.', nstr(alpha));
    Sp2 = ((n1-1)*s1^2 + (n2-1)*s2^2) / df; Sp = sqrt(Sp2);
    p_step(4, 'Test statistic: t0 = (xbar1 - xbar2 - Delta0)/(Sp sqrt(1/n1 + 1/n2)), t with n1 + n2 - 2 = %d df.', df);
    p_line('Pooled variance Sp^2 = [(n1-1)s1^2 + (n2-1)s2^2]/(n1+n2-2) = [%d x %s + %d x %s]/%d = %s, Sp = %s.', n1-1, nstr(s1^2), n2-1, nstr(s2^2), df, nstr(Sp2), nstr(Sp));
    se = Sp * sqrt(1/n1 + 1/n2);
    t0 = (x1bar - x2bar - delta0) / se;
    p_step(5, 'Computation: Sp sqrt(1/%d + 1/%d) = %s;  t0 = (%s - %s - %s)/%s = %s.', n1, n2, nstr(se), nstr(x1bar), nstr(x2bar), nstr(delta0), nstr(se), nstr(t0));
    [pval, crit, rej] = decideSym(t0, alpha, tail, @(t) tCDF(t, df), @(a) t_a(a, df), 't', sprintf('F_t%d', df));
    p_conclusion(rej, pval, alpha, sprintf('%s %s %s', label, relText(tail), nstr(delta0)));
    ratio = max(s1, s2)^2 / min(s1, s2)^2;
    if ratio > 4
        p_obs('Warning: s1^2/s2^2 = %s > 4, the equal-variance assumption is doubtful (consider ttest_2welch).', nstr(ratio));
    end
    tc = t_a(alpha/2, df);
    lo = x1bar - x2bar - tc*se; hi = x1bar - x2bar + tc*se;
    p_line('Matching %g%% two-sided CI on mu1 - mu2: (xbar1 - xbar2) +/- t_{%s,%d} Sp sqrt(1/n1+1/n2) = %s +/- %s x %s = (%s, %s).', 100*(1-alpha), nstr(alpha/2), df, nstr(x1bar - x2bar), nstr(tc), nstr(se), nstr(lo), nstr(hi));
    R = struct('t0', t0, 'df', df, 'Sp', Sp, 'pval', pval, 'crit', crit, 'reject', rej, 'ciLo', lo, 'ciHi', hi);
end

function R = ttest_2pooled_data(x1, x2, delta0, alpha, tail, label)
% Pooled t test from two data vectors.
    if nargin < 3 || isempty(delta0), delta0 = 0; end
    if nargin < 4 || isempty(alpha), alpha = 0.05; end
    if nargin < 5 || isempty(tail), tail = 'two'; end
    if nargin < 6, label = []; end
    x1 = x1(:); x2 = x2(:);
    fprintf('\nFrom the data: sample 1: n1 = %d, xbar1 = %s, s1 = %s (s1^2 = %s)\n', numel(x1), nstr(mean(x1)), nstr(std(x1)), nstr(var(x1)));
    fprintf('               sample 2: n2 = %d, xbar2 = %s, s2 = %s (s2^2 = %s)\n', numel(x2), nstr(mean(x2)), nstr(std(x2)), nstr(var(x2)));
    R = ttest_2pooled(mean(x1), mean(x2), std(x1), std(x2), numel(x1), numel(x2), delta0, alpha, tail, label);
end

function R = ttest_2welch(x1bar, x2bar, s1, s2, n1, n2, delta0, alpha, tail, label)
% Two-sample t test, variances unknown and NOT equal (Case 2, Welch).
    if nargin < 7 || isempty(delta0), delta0 = 0; end
    if nargin < 8 || isempty(alpha), alpha = 0.05; end
    if nargin < 9 || isempty(tail), tail = 'two'; end
    if nargin < 10 || isempty(label), label = 'the difference in means mu1 - mu2'; end
    tail = normTail(tail);
    v1 = s1^2/n1; v2 = s2^2/n2;
    nu = (v1 + v2)^2 / (v1^2/(n1-1) + v2^2/(n2-1)); df = floor(nu);
    p_title('Two-sample Welch t test (unequal variances, Case 2)  [Montgomery 10-3]');
    p_step(1, 'Parameter of interest: mu1 - mu2, %s.', label);
    p_step(2, 'Hypotheses: H0: mu1 - mu2 = %s   versus   H1: mu1 - mu2 %s %s.', nstr(delta0), relSym(tail), nstr(delta0));
    p_step(3, 'Significance level: alpha = %s.', nstr(alpha));
    p_step(4, 't0* = (xbar1 - xbar2 - Delta0)/sqrt(s1^2/n1 + s2^2/n2), df nu = %s (round down to %d).', nstr(nu), df);
    se = sqrt(v1 + v2); t0 = (x1bar - x2bar - delta0) / se;
    p_step(5, 'Computation: se = %s, t0* = %s.', nstr(se), nstr(t0));
    [pval, crit, rej] = decideSym(t0, alpha, tail, @(t) tCDF(t, df), @(a) t_a(a, df), 't', sprintf('F_t%d', df));
    p_conclusion(rej, pval, alpha, sprintf('%s %s %s', label, relText(tail), nstr(delta0)));
    R = struct('t0', t0, 'nu', nu, 'df', df, 'pval', pval, 'crit', crit, 'reject', rej);
end

function R = ttest_paired_data(x1, x2, delta0, alpha, tail, label)
% Paired t test: works on the differences d = x1 - x2 (same unit measured twice).
    if nargin < 3 || isempty(delta0), delta0 = 0; end
    if nargin < 4 || isempty(alpha), alpha = 0.05; end
    if nargin < 5 || isempty(tail), tail = 'two'; end
    if nargin < 6 || isempty(label), label = 'the mean difference mu_D'; end
    d = x1(:) - x2(:);
    p_title('Paired t test  [Montgomery 10-4]');
    p_line('Differences d = x1 - x2: %s', nstr(d'));
    p_line('n = %d, dbar = %s, s_d = %s. Now run a one-sample t test on d with mu0 = %s.', numel(d), nstr(mean(d)), nstr(std(d)), nstr(delta0));
    R = ttest_mean(mean(d), delta0, std(d), numel(d), alpha, tail, label);
end

function R = ftest_2var(s1sq, s2sq, n1, n2, alpha, tail)
% F test for equality of two variances. INPUTS ARE VARIANCES.
    if nargin < 5 || isempty(alpha), alpha = 0.05; end
    if nargin < 6 || isempty(tail), tail = 'two'; end
    tail = normTail(tail); d1 = n1 - 1; d2 = n2 - 1;
    p_title('F test on two variances  [Montgomery 10-5]');
    p_step(1, 'Parameter of interest: sigma1^2/sigma2^2.');
    p_step(2, 'H0: sigma1^2 = sigma2^2   versus   H1: sigma1^2 %s sigma2^2.', relSym(tail));
    p_step(3, 'alpha = %s.', nstr(alpha));
    f0 = s1sq / s2sq;
    p_step(4, 'f0 = s1^2/s2^2 = %s/%s = %s, F with (%d, %d) df.', nstr(s1sq), nstr(s2sq), nstr(f0), d1, d2);
    F = fCDF(f0, d1, d2);
    switch tail
        case 'two'
            fU = f_a(alpha/2, d1, d2); fL = f_a(1 - alpha/2, d1, d2);
            rej = f0 > fU || f0 < fL; pval = 2 * min(F, 1 - F);
            p_step(5, 'Reject if f0 > f_{%s,%d,%d} = %s or f0 < f_{%s,%d,%d} = %s.', nstr(alpha/2), d1, d2, nstr(fU), nstr(1-alpha/2), d1, d2, nstr(fL));
        case 'upper'
            fU = f_a(alpha, d1, d2); rej = f0 > fU; pval = 1 - F;
            p_step(5, 'Reject if f0 > f_{%s,%d,%d} = %s.', nstr(alpha), d1, d2, nstr(fU));
        otherwise
            fL = f_a(1 - alpha, d1, d2); rej = f0 < fL; pval = F;
            p_step(5, 'Reject if f0 < f_{%s,%d,%d} = %s.', nstr(1-alpha), d1, d2, nstr(fL));
    end
    p_step(6, 'P-value = %s.', nstr(pval));
    if rej
        p_obs('Reject H0: at alpha = %s the variances differ.', nstr(alpha));
    else
        p_obs('Fail to reject H0: at alpha = %s there is no evidence that the variances differ (pooling is reasonable).', nstr(alpha));
    end
    R = struct('f0', f0, 'pval', pval, 'reject', rej);
end

function R = ftest_2var_data(x1, x2, alpha, tail)
    if nargin < 3 || isempty(alpha), alpha = 0.05; end
    if nargin < 4 || isempty(tail), tail = 'two'; end
    fprintf('\nFrom the data: s1^2 = %s (n1 = %d), s2^2 = %s (n2 = %d).\n', nstr(var(x1)), numel(x1), nstr(var(x2)), numel(x2));
    R = ftest_2var(var(x1), var(x2), numel(x1), numel(x2), alpha, tail);
end

function R = ztest_2prop(x1, n1, x2, n2, alpha, tail)
% Two-sample Z test on proportions, H0: p1 = p2 (pooled estimate under H0).
    if nargin < 5 || isempty(alpha), alpha = 0.05; end
    if nargin < 6 || isempty(tail), tail = 'two'; end
    tail = normTail(tail);
    p_title('Two-sample Z test on proportions  [Montgomery 10-6]');
    p1 = x1/n1; p2 = x2/n2; pp = (x1 + x2)/(n1 + n2);
    p_step(1, 'H0: p1 = p2   versus   H1: p1 %s p2;  alpha = %s.', relSym(tail), nstr(alpha));
    p_step(2, 'p1_hat = %s, p2_hat = %s, pooled p_hat = (x1 + x2)/(n1 + n2) = %s.', nstr(p1), nstr(p2), nstr(pp));
    se = sqrt(pp*(1-pp)*(1/n1 + 1/n2)); z0 = (p1 - p2)/se;
    p_step(3, 'z0 = (p1_hat - p2_hat)/sqrt(p_hat(1-p_hat)(1/n1 + 1/n2)) = %s/%s = %s.', nstr(p1 - p2), nstr(se), nstr(z0));
    p_step(4, 'Statistic is N(0,1) under H0.');
    p_step(5, 'See the region and P-value below.');
    [pval, crit, rej] = decideSym(z0, alpha, tail, @Phi, @z_a, 'z', 'Phi');
    p_conclusion(rej, pval, alpha, sprintf('p1 %s p2', relText(tail)));
    R = struct('z0', z0, 'pval', pval, 'crit', crit, 'reject', rej);
end

% =====================================================================
% H. REGRESSION AND MODEL FITTING (CompAct-01, Final 2023/2024 coding questions)
% =====================================================================
function H = buildH(x, basis)
% Design matrix: column j = basis{j}(x).
    x = x(:);
    H = zeros(numel(x), numel(basis));
    for j = 1:numel(basis)
        col = basis{j}(x);
        if isscalar(col), col = col * ones(numel(x), 1); end
        H(:, j) = col(:);
    end
end

function M = modelStats(label, x, y, yhat, k)
% Error measures for any fitted model (in the ORIGINAL units of y).
    y = double(y(:)); yhat = double(yhat(:));
    e = y - yhat; N = numel(y);
    SSE = sum(e.^2); SST = sum((y - mean(y)).^2);
    M = struct();
    M.name = label; M.x = x(:); M.y = y; M.yhat = yhat; M.e = e;
    M.N = N; M.k = k; M.SSE = SSE; M.SST = SST;
    M.MSE = SSE / N;                     % "M.S.E." in Sir's solutions = mean of squared errors
    M.s2 = SSE / max(N - k, 1);          % unbiased estimate of the error variance sigma^2
    M.RMSE = sqrt(M.MSE);
    M.SAE = sum(abs(e)); M.MAE = mean(abs(e));
    M.R2 = 1 - SSE / SST;
    M.adjR2 = 1 - (SSE / max(N - k, 1)) / (SST / (N - 1));
end

function M = fitMatrix(H, y, names, label, quiet)
% Least squares with a ready design matrix H: w = H \ y (same as inv(H'H) H' y).
    if nargin < 4 || isempty(label), label = 'Least-squares model'; end
    if nargin < 5, quiet = false; end
    y = double(y(:));
    w = H \ y;
    M = modelStats(label, (1:numel(y))', y, H * w, numel(w));
    M.w = w; M.H = H; M.names = names;
    N = numel(y); k = numel(w);
    if N > k
        ws = warning('off', 'all');
        C = M.s2 * ((H' * H) \ eye(k));
        warning(ws);
        M.se = sqrt(abs(diag(C)));
        M.tstat = w ./ M.se;
        M.pval = 2 * (1 - tCDF(abs(M.tstat), N - k));
    else
        M.se = NaN(k, 1); M.tstat = NaN(k, 1); M.pval = NaN(k, 1);
    end
    M.predict = [];
    if ~quiet, printModel(M); end
end

function M = fitBasis(x, y, basis, names, label, quiet)
% General linear-in-parameters model: yhat = w1 f1(x) + w2 f2(x) + ...
% x = predictor (what you KNOW), y = response (what you PREDICT).
% Example: fitBasis(x, y, {@(x) ones(size(x)), @(x) x, @(x) sin(x)}, {'c0','c1','c2'}, 'my model')
    if nargin < 5 || isempty(label), label = 'Linear-in-parameters model'; end
    if nargin < 6, quiet = false; end
    x = double(x(:));
    H = buildH(x, basis);
    M = fitMatrix(H, y, names, label, true);
    M.x = x; M.basis = basis;
    w = M.w;
    M.predict = @(xn) buildH(xn, basis) * w;
    if ~quiet, printModel(M); end
end

function printModel(M)
% Coefficient table + error measures.
    fprintf('\n--- %s ---\n', M.name);
    if isfield(M, 'se') && ~isempty(M.se)
        fprintf('  %-16s %14s %12s %10s %10s\n', 'term', 'estimate', 'std.error', 't-stat', 'p-value');
        for j = 1:numel(M.w)
            fprintf('  %-16s %14.6g %12.4g %10.3f %10.4f\n', M.names{j}, M.w(j), M.se(j), M.tstat(j), M.pval(j));
        end
    else
        for j = 1:numel(M.w)
            fprintf('  %-16s %14.6g\n', M.names{j}, M.w(j));
        end
    end
    fprintf('  N = %d, parameters k = %d\n', M.N, M.k);
    fprintf('  SSE = %.6g,  MSE = SSE/N = %.6g,  RMSE = %.6g,  s^2 = SSE/(N-k) = %.6g\n', M.SSE, M.MSE, M.RMSE, M.s2);
    fprintf('  R^2 = %.6f,  adjusted R^2 = %.6f,  sum|e| = %.6g\n', M.R2, M.adjR2, M.SAE);
end

function M = fitPoly(x, y, p, label, quiet, standardize)
% Polynomial of order p: yhat = c0 + c1 x + ... + cp x^p (coefficients printed LOW power first).
% standardize = true fits in z = (x - mean)/std (use for high orders or big x values).
    if nargin < 4 || isempty(label), label = sprintf('Polynomial order %d', p); end
    if nargin < 5 || isempty(quiet), quiet = false; end
    if nargin < 6 || isempty(standardize), standardize = false; end
    x = double(x(:));
    if standardize, mu = mean(x); sd = std(x); else, mu = 0; sd = 1; end
    basis = cell(1, p + 1); names = cell(1, p + 1);
    for j = 0:p
        basis{j + 1} = @(t) ((t - mu) / sd).^j;
        if standardize, names{j + 1} = sprintf('c%d (z^%d)', j, j); else, names{j + 1} = sprintf('c%d (x^%d)', j, j); end
    end
    M = fitBasis(x, y, basis, names, label, true);
    M.mu = mu; M.sd = sd;
    if ~quiet
        printModel(M);
        if standardize, fprintf('  (z = (x - %.6g)/%.6g)\n', mu, sd); end
    end
end

function M = fitTerms(x, y, powers, label, quiet)
% Model with chosen powers only. Example Final 2024 Q3 Model 2: fitTerms(Y, X, [0 1 3]) -> c0 + c1 Y + c3 Y^3.
    if nargin < 4 || isempty(label), label = ['Powers ' mat2str(powers)]; end
    if nargin < 5, quiet = false; end
    basis = cell(1, numel(powers)); names = basis;
    for j = 1:numel(powers)
        pw = powers(j);
        basis{j} = @(t) t.^pw;
        names{j} = sprintf('c%d (x^%d)', pw, pw);
    end
    M = fitBasis(x, y, basis, names, label, quiet);
end

function M = fitReciprocal(x, y, label, quiet)
% y = a0 + a1 (1/x)  (intrinsically linear: regress y on z = 1/x).
    if nargin < 3 || isempty(label), label = 'Reciprocal y = a0 + a1/x'; end
    if nargin < 4, quiet = false; end
    M = fitBasis(x, y, {@(t) ones(size(t)), @(t) 1 ./ t}, {'a0', 'a1 (1/x)'}, label, quiet);
end

function M = fitLogX(x, y, label, quiet)
% y = a + b ln x.
    if nargin < 3 || isempty(label), label = 'Logarithmic y = a + b ln x'; end
    if nargin < 4, quiet = false; end
    M = fitBasis(x, y, {@(t) ones(size(t)), @(t) log(t)}, {'a', 'b (ln x)'}, label, quiet);
end

function M = fitThroughOrigin(x, y, label, quiet)
% y = b x (no intercept).
    if nargin < 3 || isempty(label), label = 'Through origin y = b x'; end
    if nargin < 4, quiet = false; end
    M = fitBasis(x, y, {@(t) t}, {'b (x)'}, label, quiet);
    if ~quiet, fprintf('  Note: without an intercept the residuals need not average to zero.\n'); end
end

function M = fitPower(x, y, label, quiet)
% y = a x^b. Take logs: ln y = ln a + b ln x, fit a line, then back-transform. Needs x, y > 0.
    if nargin < 3 || isempty(label), label = 'Power law y = a x^b'; end
    if nargin < 4, quiet = false; end
    x = double(x(:)); y = double(y(:));
    L = fitBasis(log(x), log(y), {@(t) ones(size(t)), @(t) t}, {'ln a', 'b'}, 'log-log line', true);
    a = exp(L.w(1)); b = L.w(2);
    M = modelStats(label, x, y, a * x.^b, 2);
    M.w = [a; b]; M.names = {'a', 'b'}; M.logFit = L;
    M.predict = @(xn) a * xn.^b;
    if ~quiet
        fprintf('\n--- %s ---\n', label);
        p_step(1, 'Linearise: ln y = ln a + b ln x, so regress ln y on ln x.');
        p_step(2, 'Line in log space: intercept = %s, slope b = %s (R^2 in log space = %s).', nstr(L.w(1)), nstr(b), nstr(L.R2));
        p_step(3, 'Back-transform: a = e^(intercept) = %s.  Model: y = %s x^%s.', nstr(a), nstr(a), nstr(b));
        p_step(4, 'Errors in original units: SSE = %s, RMSE = %s, R^2 = %s.', nstr(M.SSE), nstr(M.RMSE), nstr(M.R2));
    end
end

function M = fitExp(x, y, label, quiet)
% y = a e^(b x). Take logs: ln y = ln a + b x. Needs y > 0.
    if nargin < 3 || isempty(label), label = 'Exponential y = a e^(bx)'; end
    if nargin < 4, quiet = false; end
    x = double(x(:)); y = double(y(:));
    L = fitBasis(x, log(y), {@(t) ones(size(t)), @(t) t}, {'ln a', 'b'}, 'semi-log line', true);
    a = exp(L.w(1)); b = L.w(2);
    M = modelStats(label, x, y, a * exp(b * x), 2);
    M.w = [a; b]; M.names = {'a', 'b'}; M.logFit = L;
    M.predict = @(xn) a * exp(b * xn);
    if ~quiet
        fprintf('\n--- %s ---\n', label);
        p_step(1, 'Linearise: ln y = ln a + b x, so regress ln y on x.');
        p_step(2, 'Line: intercept = %s, slope b = %s (R^2 in log space = %s).', nstr(L.w(1)), nstr(b), nstr(L.R2));
        p_step(3, 'Back-transform: a = e^(intercept) = %s.  Model: y = %s e^(%s x).', nstr(a), nstr(a), nstr(b));
        p_step(4, 'Errors in original units: SSE = %s, RMSE = %s, R^2 = %s.', nstr(M.SSE), nstr(M.RMSE), nstr(M.R2));
    end
end

function M = fitTransformed(x, y, fx, fy, fyInv, label, quiet)
% Any intrinsically linear model: fy(y) = b0 + b1 fx(x).
% Example (Final 2023 Material 02): Y = 1/exp(b0 + b1 x) -> fx = @(x) x, fy = @(y) log(1./y), fyInv = @(v) 1./exp(v).
    if nargin < 6 || isempty(label), label = 'Transformed linear model'; end
    if nargin < 7, quiet = false; end
    x = double(x(:)); y = double(y(:));
    L = fitBasis(fx(x), fy(y), {@(t) ones(size(t)), @(t) t}, {'b0', 'b1'}, 'transformed line', true);
    b0 = L.w(1); b1 = L.w(2);
    M = modelStats(label, x, y, fyInv(b0 + b1 * fx(x)), 2);
    M.w = [b0; b1]; M.names = {'b0', 'b1'}; M.logFit = L;
    M.predict = @(xn) fyInv(b0 + b1 * fx(xn));
    if ~quiet
        fprintf('\n--- %s ---\n', label);
        p_step(1, 'Transform: regress fy(y) on fx(x) with a straight line.');
        p_step(2, 'b0 = %s, b1 = %s (R^2 of the transformed line = %s).', nstr(b0), nstr(b1), nstr(L.R2));
        p_step(3, 'Back-transform to y: SSE = %s, RMSE = %s, R^2 = %s (original units).', nstr(M.SSE), nstr(M.RMSE), nstr(M.R2));
    end
end

function M = fitMulti(X, y, names, label, quiet)
% Multiple linear regression y = b0 + b1 x1 + b2 x2 + ... (columns of X are predictors).
    if nargin < 3 || isempty(names)
        names = cell(1, size(X, 2) + 1); names{1} = 'b0';
        for j = 1:size(X, 2), names{j + 1} = sprintf('b%d (x%d)', j, j); end
    end
    if nargin < 4 || isempty(label), label = 'Multiple linear regression'; end
    if nargin < 5, quiet = false; end
    H = [ones(size(X, 1), 1) X];
    M = fitMatrix(H, y, names, label, quiet);
    w = M.w;
    M.predict = @(Xn) [ones(size(Xn, 1), 1) Xn] * w;
end

function M = fitSinusoid(t, y, f0, harmonics, withDC, label, quiet)
% y = DC + sum_k [a_k cos(2 pi k f0 t) + b_k sin(2 pi k f0 t)]  (CompAct Task 4).
% Prints amplitude A_k = sqrt(a_k^2 + b_k^2), phase and THD.
    if nargin < 4 || isempty(harmonics), harmonics = 1; end
    if nargin < 5 || isempty(withDC), withDC = true; end
    if nargin < 6 || isempty(label), label = sprintf('Sinusoid fit, f0 = %g Hz, harmonics %s', f0, mat2str(harmonics)); end
    if nargin < 7, quiet = false; end
    harmonics = harmonics(:)';
    basis = {}; names = {};
    if withDC, basis{end + 1} = @(tt) ones(size(tt)); names{end + 1} = 'DC'; end
    for k = harmonics
        basis{end + 1} = @(tt) cos(2*pi*k*f0*tt); names{end + 1} = sprintf('a%d cos', k);
        basis{end + 1} = @(tt) sin(2*pi*k*f0*tt); names{end + 1} = sprintf('b%d sin', k);
    end
    M = fitBasis(t, y, basis, names, label, quiet);
    off = double(withDC);
    A = zeros(numel(harmonics), 1); ph = A;
    for i = 1:numel(harmonics)
        a = M.w(off + 2*i - 1); b = M.w(off + 2*i);
        A(i) = hypot(a, b); ph(i) = atan2(b, a);
    end
    M.harmonics = harmonics(:); M.amp = A; M.phase = ph;
    if ~quiet
        fprintf('  %4s %10s %12s %12s\n', 'k', 'freq (Hz)', 'amplitude', 'phase (deg)');
        for i = 1:numel(harmonics)
            fprintf('  %4d %10.4g %12.5g %12.3f\n', harmonics(i), harmonics(i)*f0, A(i), ph(i)*180/pi);
        end
        fprintf('  (each term = A_k cos(2 pi k f0 t - phase_k))\n');
    end
    if any(harmonics == 1) && numel(harmonics) > 1
        A1 = A(harmonics == 1);
        M.THD = sqrt(sum(A(harmonics ~= 1).^2)) / A1;
        if ~quiet, fprintf('  THD = sqrt(sum of A_k^2 for k > 1)/A_1 = %.4f = %.2f%%\n', M.THD, 100*M.THD); end
    end
end

function f0 = estimateF0(t, y, fGrid, harmonics)
% Finds the fundamental frequency by scanning: at each candidate f fit the harmonics and keep the smallest SSE.
% Include the harmonics that are present (default 1:7), otherwise they bias the estimate.
    if nargin < 4 || isempty(harmonics), harmonics = 1:7; end
    t = t(:); y = y(:);
    sse = zeros(size(fGrid));
    for i = 1:numel(fGrid)
        H = ones(numel(t), 1);
        for k = harmonics(:)'
            H = [H cos(2*pi*k*fGrid(i)*t) sin(2*pi*k*fGrid(i)*t)]; %#ok<AGROW>
        end
        e = y - H * (H \ y);
        sse(i) = sum(e.^2);
    end
    [~, i] = min(sse); f0 = fGrid(i);
    fprintf('estimateF0: best fundamental frequency f0 = %g Hz (smallest SSE over the grid, harmonics %s).\n', f0, mat2str(harmonics));
end

function M = fitNonlinear(model, beta0, x, y, names, label, quiet)
% Nonlinear least squares with fminsearch: minimise sum (y - model(b, x))^2.
% Example: fitNonlinear(@(b,x) b(1)*(exp(x/b(2)) - 1), [1e-9 0.05], V, I, {'Is','nVT'})
    if nargin < 5 || isempty(names)
        names = cell(1, numel(beta0));
        for j = 1:numel(beta0), names{j} = sprintf('b%d', j); end
    end
    if nargin < 6 || isempty(label), label = 'Nonlinear least squares (fminsearch)'; end
    if nargin < 7, quiet = false; end
    x = double(x(:)); y = double(y(:));
    sse = @(b) sum((y - model(b, x)).^2);
    opts = optimset('MaxFunEvals', 2e5, 'MaxIter', 2e5, 'TolX', 1e-12, 'TolFun', 1e-14);
    b = fminsearch(sse, beta0, opts);
    M = modelStats(label, x, y, model(b, x), numel(b));
    M.w = b(:); M.names = names;
    M.predict = @(xn) model(b, xn);
    if ~quiet, printModel(M); end
end

function R = regress_simple(x, y, alpha, x0, label, doPlot)
% Simple linear regression with ALL inference (Montgomery Ch 11, Final 2023 Q1):
% fitted line, sigma^2 estimate, t tests, ANOVA F, CIs on b0 and b1, CI on the mean response
% at x0 and prediction interval at x0.
    if nargin < 3 || isempty(alpha), alpha = 0.05; end
    if nargin < 4, x0 = []; end
    if nargin < 5 || isempty(label), label = 'y on x'; end
    if nargin < 6, doPlot = true; end
    x = double(x(:)); y = double(y(:)); n = numel(x); df = n - 2;
    p_title(sprintf('Simple linear regression (%s)  [Montgomery Ch 11]', label));
    xb = mean(x); yb = mean(y);
    p_step(1, 'n = %d, xbar = %s, ybar = %s.', n, nstr(xb), nstr(yb));
    Sxx = sum((x - xb).^2); Sxy = sum((x - xb) .* (y - yb)); Syy = sum((y - yb).^2);
    p_step(2, 'Sxx = sum(x^2) - n xbar^2 = %s,   Sxy = sum(xy) - n xbar ybar = %s,   SST = Syy = %s.', nstr(Sxx), nstr(Sxy), nstr(Syy));
    b1 = Sxy / Sxx; b0 = yb - b1 * xb;
    p_step(3, 'Slope b1 = Sxy/Sxx = %s;  intercept b0 = ybar - b1 xbar = %s.  Fitted line: yhat = %s + %s x.', nstr(b1), nstr(b0), nstr(b0), nstr(b1));
    SSE = Syy - b1 * Sxy; s2 = SSE / df; SSR = b1 * Sxy;
    p_step(4, 'SSE = SST - b1 Sxy = %s;  sigma^2_hat = SSE/(n-2) = %s/%d = %s;  sigma_hat = %s.', nstr(SSE), nstr(SSE), df, nstr(s2), nstr(sqrt(s2)));
    se1 = sqrt(s2 / Sxx); se0 = sqrt(s2 * (1/n + xb^2 / Sxx));
    p_step(5, 'se(b1) = sqrt(sigma^2_hat/Sxx) = %s;  se(b0) = sqrt(sigma^2_hat (1/n + xbar^2/Sxx)) = %s.', nstr(se1), nstr(se0));
    tc = t_a(alpha/2, df);
    t1 = b1 / se1; t0b = b0 / se0;
    p1 = 2 * (1 - tCDF(abs(t1), df)); p0 = 2 * (1 - tCDF(abs(t0b), df));
    p_step(6, 'Significance of regression, H0: beta1 = 0: t0 = b1/se(b1) = %s, t_{%s,%d} = %s, P = %s.', nstr(t1), nstr(alpha/2), df, nstr(tc), nstr(p1));
    if abs(t1) > tc
        p_obs('Reject H0: beta1 = 0. There is a significant linear relationship between x and y.');
    else
        p_obs('Fail to reject H0: beta1 = 0. The linear relationship is not significant at alpha = %s.', nstr(alpha));
    end
    p_line('Intercept, H0: beta0 = 0: t0 = %s, P = %s.', nstr(t0b), nstr(p0));
    F0 = SSR / s2; pF = 1 - fCDF(F0, 1, df);
    p_line('ANOVA: SSR = b1 Sxy = %s, MSR = %s, MSE = %s, F0 = MSR/MSE = %s (= t0^2), P = %s.', nstr(SSR), nstr(SSR), nstr(s2), nstr(F0), nstr(pF));
    ci1 = b1 + [-1 1] * tc * se1; ci0 = b0 + [-1 1] * tc * se0;
    p_step(7, '%g%% CI on beta1: b1 +/- t_{%s,%d} se(b1) = %s +/- %s x %s = (%s, %s).', 100*(1-alpha), nstr(alpha/2), df, nstr(b1), nstr(tc), nstr(se1), nstr(ci1(1)), nstr(ci1(2)));
    p_line('%g%% CI on beta0: b0 +/- t se(b0) = %s +/- %s x %s = (%s, %s).', 100*(1-alpha), nstr(b0), nstr(tc), nstr(se0), nstr(ci0(1)), nstr(ci0(2)));
    R2 = SSR / Syy;
    p_line('R^2 = SSR/SST = %s (%.1f%% of the variability in y is explained by x); r = %s.', nstr(R2), 100*R2, nstr(sign(b1)*sqrt(R2)));
    R = struct('b0', b0, 'b1', b1, 'Sxx', Sxx, 'Sxy', Sxy, 'SSE', SSE, 's2', s2, 'se0', se0, 'se1', se1, ...
        't1', t1, 'p1', p1, 'F0', F0, 'ci0', ci0, 'ci1', ci1, 'R2', R2, 'n', n);
    R.mean = []; R.pred = [];
    for i = 1:numel(x0)
        xx = x0(i); yh = b0 + b1 * xx;
        hm = tc * sqrt(s2 * (1/n + (xx - xb)^2 / Sxx));
        hp = tc * sqrt(s2 * (1 + 1/n + (xx - xb)^2 / Sxx));
        p_step(8, 'At x0 = %s: yhat0 = %s + %s x %s = %s.', nstr(xx), nstr(b0), nstr(b1), nstr(xx), nstr(yh));
        p_line('CI on the MEAN response: yhat0 +/- t sqrt(sigma^2_hat [1/n + (x0 - xbar)^2/Sxx]) = %s +/- %s = (%s, %s).', nstr(yh), nstr(hm), nstr(yh - hm), nstr(yh + hm));
        p_line('PREDICTION interval:     yhat0 +/- t sqrt(sigma^2_hat [1 + 1/n + (x0 - xbar)^2/Sxx]) = %s +/- %s = (%s, %s).', nstr(yh), nstr(hp), nstr(yh - hp), nstr(yh + hp));
        R.mean = [R.mean; yh - hm, yh + hm]; R.pred = [R.pred; yh - hp, yh + hp];
    end
    if ~isempty(x0)
        p_obs('The prediction interval is wider because a single new observation has its own error variance sigma^2 on top of the uncertainty in the fitted line (the extra "1 +" term).');
        p_obs('Both intervals are narrowest at x0 = xbar = %s and widen as x0 moves away from xbar.', nstr(xb));
    end
    if doPlot
        xg = linspace(min(x), max(x), 200)'; yg = b0 + b1 * xg;
        hm = tc * sqrt(s2 * (1/n + (xg - xb).^2 / Sxx)); hp = tc * sqrt(s2 * (1 + 1/n + (xg - xb).^2 / Sxx));
        figure; plot(x, y, 'o'); hold on; grid on;
        plot(xg, yg, 'k-', 'LineWidth', 1.5);
        plot(xg, yg - hm, 'b--', xg, yg + hm, 'b--');
        plot(xg, yg - hp, 'r:', xg, yg + hp, 'r:', 'LineWidth', 1.2);
        xlabel('x'); ylabel('y'); title(sprintf('Fitted line with %g%% CI (blue) and PI (red)', 100*(1-alpha)));
    end
end

function R = residualAnalysis(M, doPlot)
% Residual checks with automatic observations: zero mean, Gaussian shape, outliers,
% patterns (curvature) and changing spread. Works with any model struct from the fit functions.
    if nargin < 2, doPlot = true; end
    e = M.e; N = numel(e); s = std(e);
    R.mean = mean(e); R.std = s;
    p_title(sprintf('Residual analysis: %s', M.name));
    p_step(1, 'Residuals e = y - yhat: mean = %s, std = %s.', nstr(R.mean), nstr(s));
    if abs(R.mean) < 0.05 * s
        p_obs('Mean of the residuals is about zero (|mean| < 0.05 std), as expected for a least-squares fit with an intercept.');
    else
        p_obs('Mean of the residuals (%s) is NOT close to zero: the model is biased (no intercept or a wrong transformation).', nstr(R.mean));
    end
    r = e / s; out = find(abs(r) > 2.5); R.outliers = out;
    p_step(2, 'Standardized residuals r = e/std(e): max |r| = %s.', nstr(max(abs(r))));
    if isempty(out)
        p_obs('No outliers: all |r| <= 2.5.');
    else
        p_obs('%d point(s) with |r| > 2.5 (possible outliers): rows %s.', numel(out), mat2str(out(:)'));
    end
    m2 = mean((e - R.mean).^2);
    sk = mean((e - R.mean).^3) / m2^1.5; ku = mean((e - R.mean).^4) / m2^2;
    JB = N/6 * (sk^2 + (ku - 3)^2 / 4); pJB = 1 - chi2CDF(JB, 2);
    w1 = mean(abs(e - R.mean) <= s); w2 = mean(abs(e - R.mean) <= 2*s);
    R.skew = sk; R.kurt = ku; R.pJB = pJB;
    p_step(3, 'Shape: skewness = %s, kurtosis = %s; %.1f%% within 1 std (normal 68.3%%), %.1f%% within 2 std (normal 95.4%%).', nstr(sk), nstr(ku), 100*w1, 100*w2);
    p_line('Jarque-Bera normality check: JB = %s, P = %s.', nstr(JB), nstr(pJB));
    if pJB > 0.05
        p_obs('The residuals look Gaussian (P = %s > 0.05): the histogram is bell-shaped and centred at zero.', nstr(pJB));
    else
        p_obs('The residuals are NOT Gaussian (P = %s <= 0.05): skewed or heavy-tailed, so check the model form.', nstr(pJB));
    end
    [~, ord] = sort(M.x); es = e(ord);
    sg = sign(es); sg(sg == 0) = 1;
    runs = 1 + sum(sg(2:end) ~= sg(1:end-1));
    n1 = sum(sg > 0); n2 = sum(sg < 0);
    if n1 > 0 && n2 > 0
        muR = 2*n1*n2/(n1 + n2) + 1;
        vR = 2*n1*n2*(2*n1*n2 - n1 - n2) / ((n1 + n2)^2 * (n1 + n2 - 1));
        zR = (runs - muR) / sqrt(vR);
    else
        muR = NaN; zR = -Inf;
    end
    R.runsZ = zR;
    p_step(4, 'Pattern check (runs of + and - residuals, sorted by x): %d runs, about %s expected if random, z = %s.', runs, nstr(muR), nstr(zR));
    if zR < -2
        p_obs('Too few sign changes: the residuals follow a systematic curve. The model misses curvature (try a higher order or a transformation).');
    else
        p_obs('The signs of the residuals change randomly: no systematic pattern left, the model form is adequate.');
    end
    c = corrQuiet(abs(e), M.yhat); R.spreadCorr = c;
    if c > 0.3
        p_obs('The spread of the residuals grows with the fitted value (corr = %s): non-constant variance. A log transform of y may help.', nstr(c));
    else
        p_obs('The spread of the residuals is roughly constant (corr(|e|, yhat) = %s).', nstr(c));
    end
    if doPlot
        figure;
        subplot(2, 2, 1); plot(M.yhat, e, '.'); hold on; plot([min(M.yhat) max(M.yhat)], [0 0], 'k-'); grid on;
        xlabel('fitted value'); ylabel('residual'); title('Residuals vs fitted');
        subplot(2, 2, 2); plot(M.x(ord), es, '.'); hold on; plot([min(M.x) max(M.x)], [0 0], 'k-'); grid on;
        xlabel('predictor'); ylabel('residual'); title('Residuals vs predictor');
        subplot(2, 2, 3); nb = max(8, min(40, round(sqrt(N))));
        [cnt, ctr] = hist(e, nb); dx = ctr(2) - ctr(1);
        bar(ctr, cnt / (N * dx), 1); hold on;
        g = linspace(min(e), max(e), 200); plot(g, exp(-(g - R.mean).^2 / (2*s^2)) / (s*sqrt(2*pi)), 'r', 'LineWidth', 1.5);
        xlabel('residual'); ylabel('density'); title('Histogram with normal curve'); grid on;
        subplot(2, 2, 4); q = PhiInv(((1:N)' - 0.5) / N);
        plot(q, sort(e), '.'); hold on; plot(q, R.mean + s*q, 'r-'); grid on;
        xlabel('normal quantile'); ylabel('sorted residual'); title('Normal probability plot');
    end
end

function best = compareModels(models, tolPct)
% Table of SSE, MSE, RMSE, R^2, adjusted R^2 for several fitted models + a reasoned choice.
% Parsimony rule: among models within tolPct % of the smallest SSE, prefer the fewest parameters.
    if nargin < 2 || isempty(tolPct), tolPct = 0.5; end
    nM = numel(models);
    SSE = zeros(nM, 1); K = SSE; ADJ = SSE;
    p_title('Model comparison (training data)');
    fprintf('  %-30s %3s %14s %12s %10s %9s %9s\n', 'model', 'k', 'SSE', 'MSE=SSE/N', 'RMSE', 'R^2', 'adjR^2');
    for i = 1:nM
        M = models{i};
        SSE(i) = M.SSE; K(i) = M.k; ADJ(i) = M.adjR2;
        fprintf('  %-30s %3d %14.6g %12.6g %10.5g %9.5f %9.5f\n', shorten(M.name, 30), M.k, M.SSE, M.MSE, M.RMSE, M.R2, M.adjR2);
    end
    [~, iMin] = min(SSE);
    cand = find(SSE <= SSE(iMin) * (1 + tolPct/100));
    [~, j] = min(K(cand)); best = cand(j);
    fprintf('Observations:\n');
    p_obs('Smallest SSE: %s (SSE = %s, MSE = %s).', models{iMin}.name, nstr(SSE(iMin)), nstr(SSE(iMin)/models{iMin}.N));
    for i = 1:nM
        if i ~= iMin
            p_obs('%s: SSE is %.2f%% larger than the best.', models{i}.name, 100*(SSE(i)/SSE(iMin) - 1));
        end
    end
    if best ~= iMin
        p_obs('%s has %d parameter(s) vs %d but its SSE is within %.2g%% of the best, so the extra term(s) add almost nothing. Prefer the simpler model: %s.', ...
            models{iMin}.name, K(iMin), K(best), tolPct, models{best}.name);
    end
    p_obs('Chosen model: %s. Adding terms can never raise the training SSE, so judge extra terms by adjusted R^2 or by validation (testing) error.', models{best}.name);
end

function T = biasVariance(models)
% Splits each model's MSE into bias^2 + variance of its errors, in the ORIGINAL units of y.
% e = y - yhat, Bias = mean(e), Var = (1/N) sum (e - mean(e))^2, MSE = (1/N) sum e^2 = Bias^2 + Var.
% A line or polynomial with an intercept has zero bias by construction. Log-space fits (fitExp, fitPower) do not.
% Returns T with one row per model: [bias, bias^2, variance, MSE, RMSE].
    nM = numel(models);
    T = zeros(nM, 5);
    p_title('MSE = Bias^2 + Variance of the errors (original units)');
    p_step(1, 'Errors e_i = y_i - yhat_i for every model, with log fits back-transformed to y first.');
    p_step(2, 'Bias = mean(e).  Variance = (1/N) sum (e_i - mean(e))^2.  MSE = (1/N) sum e_i^2 = Bias^2 + Variance.');
    fprintf('  %-30s %12s %12s %12s %12s %10s\n', 'model', 'bias', 'bias^2', 'variance', 'MSE', 'RMSE');
    for i = 1:nM
        e = models{i}.e; b = mean(e); v = mean((e - b).^2);
        if abs(b) < 1e-8 * max(1, sqrt(v)), b = 0; end     % rounding noise of an exactly unbiased fit
        T(i, :) = [b, b^2, v, b^2 + v, sqrt(b^2 + v)];
        fprintf('  %-30s %12.5g %12.5g %12.5g %12.5g %10.5g\n', shorten(models{i}.name, 30), T(i, :));
    end
    [~, iB] = min(T(:, 4));
    fprintf('Observations:\n');
    p_obs('Check for %s: (%s)^2 + %s = %s, which equals its MSE = SSE/N.', models{iB}.name, nstr(T(iB, 1)), nstr(T(iB, 3)), nstr(T(iB, 4)));
    for i = 1:nM
        if T(i, 1) == 0
            p_obs('%s: bias = 0. Least squares with an intercept makes the errors average to zero, so all of its MSE is variance.', models{i}.name);
        else
            side = 'overshoots'; if T(i, 1) > 0, side = 'undershoots'; end
            p_obs('%s: bias = %s, so it %s y on average. Bias^2 is %.1f%% of its MSE. The fit made the errors in ln y average to zero, not the errors in y.', ...
                models{i}.name, nstr(T(i, 1)), side, 100 * T(i, 2) / T(i, 4));
        end
    end
    p_obs('Better model: %s, with the smallest MSE (%s). Compare models on MSE in original units, never on errors in ln y.', models{iB}.name, nstr(T(iB, 4)));
end

function V = validateModels(models, xv, yv)
% Error of each fitted model on validation points that were NOT used for fitting (Final 2023 Q2(g)).
    nM = numel(models);
    p_title(sprintf('Validation on %d new point(s)', numel(xv)));
    fprintf('  %-30s %14s %14s %12s\n', 'model', 'sum|e|', 'SSE', 'RMSE');
    V.SAE = zeros(nM, 1); V.SSE = V.SAE;
    for i = 1:nM
        e = yv(:) - models{i}.predict(xv(:));
        V.SAE(i) = sum(abs(e)); V.SSE(i) = sum(e.^2);
        fprintf('  %-30s %14.6g %14.6g %12.6g\n', shorten(models{i}.name, 30), V.SAE(i), V.SSE(i), sqrt(mean(e.^2)));
        fprintf('      errors (y - yhat): %s\n', nstr(e'));
    end
    [~, b] = min(V.SAE); V.best = b;
    p_obs('Smallest validation error: %s (sum|e| = %s). It predicts unseen data best, so it is the better model.', models{b}.name, nstr(V.SAE(b)));
end

function T = chooseOrder(xtr, ytr, xte, yte, orders, standardize, doPlot)
% Training vs testing RMSE for polynomial orders (CompAct Task 5, Activity 06). Picks the order with the lowest TEST error.
    if nargin < 5 || isempty(orders), orders = 1:6; end
    if nargin < 6 || isempty(standardize), standardize = true; end
    if nargin < 7, doPlot = true; end
    nO = numel(orders); tr = zeros(nO, 1); te = tr;
    p_title('Choosing the polynomial order: training vs testing error');
    fprintf('  %6s %14s %14s\n', 'order', 'train RMSE', 'test RMSE');
    for i = 1:nO
        M = fitPoly(xtr, ytr, orders(i), '', true, standardize);
        tr(i) = M.RMSE;
        te(i) = sqrt(mean((yte(:) - M.predict(xte(:))).^2));
        fprintf('  %6d %14.6g %14.6g\n', orders(i), tr(i), te(i));
    end
    [~, b] = min(te);
    T = struct('orders', orders(:), 'train', tr, 'test', te, 'best', orders(b));
    p_obs('Training error falls (or stays) as the order grows: a bigger model always fits the training data at least as well.');
    p_obs('Testing error is smallest at order %d (RMSE = %s). Choose order %d.', orders(b), nstr(te(b)), orders(b));
    if b < nO && any(te(b+1:end) > te(b) * 1.05)
        p_obs('Above order %d the testing error rises while the training error keeps falling: that is OVERFITTING (the model starts fitting noise).', orders(b));
    end
    if doPlot
        figure; semilogy(orders, tr, 'o-', orders, te, 's-', 'LineWidth', 1.5); grid on;
        xlabel('polynomial order'); ylabel('RMSE'); legend('training', 'testing', 'Location', 'best');
        title('Training vs testing error');
    end
end

function [xc, yc, M] = removeOutliers(x, y, order, thr)
% Iterative outlier removal (CompAct Task 1): fit, flag the largest |r| = |e/std(e)| > thr, remove, refit.
    if nargin < 3 || isempty(order), order = 1; end
    if nargin < 4 || isempty(thr), thr = 2.5; end
    xc = double(x(:)); yc = double(y(:));
    M0 = fitPoly(xc, yc, order, 'before removal', true);
    p_title(sprintf('Outlier removal (threshold |r| > %g, polynomial order %d)', thr, order));
    removed = [];
    while true
        M = fitPoly(xc, yc, order, 'after removal', true);
        r = M.e / std(M.e);
        [mx, i] = max(abs(r));
        if mx <= thr || numel(xc) <= order + 2, break; end
        fprintf('  removing x = %s, y = %s (standardized residual r = %s)\n', nstr(xc(i)), nstr(yc(i)), nstr(r(i)));
        removed = [removed; xc(i), yc(i), r(i)]; %#ok<AGROW>
        xc(i) = []; yc(i) = [];
    end
    if isempty(removed)
        p_obs('No point has |r| > %g: nothing removed.', thr);
    else
        p_obs('%d point(s) removed. Report each one and check its cause (misreading, faulty sensor) before deleting it.', size(removed, 1));
    end
    p_obs('Before: RMSE = %s, R^2 = %s.  After: RMSE = %s, R^2 = %s.', nstr(M0.RMSE), nstr(M0.R2), nstr(M.RMSE), nstr(M.R2));
    printModel(M);
end

function plotFits(x, y, models, xlab, ylab)
% Data plus the fitted curve of each model.
    if nargin < 4, xlab = 'x'; end
    if nargin < 5, ylab = 'y'; end
    figure; plot(x, y, '.', 'MarkerSize', 8); hold on; grid on;
    xg = linspace(min(x), max(x), 400)';
    leg = {'data'};
    for i = 1:numel(models)
        plot(xg, models{i}.predict(xg), 'LineWidth', 1.5);
        leg{end + 1} = models{i}.name; %#ok<AGROW>
    end
    xlabel(xlab); ylabel(ylab); legend(leg, 'Location', 'best'); title('Data and fitted models');
end

% =====================================================================
% I. ESTIMATION: LMSE, vector LMSE, MMSE, MSE of estimators
% =====================================================================
function R = lmse_moments(muX, muY, varX, varY, covXY, y0)
% Best LINEAR estimator of X from Y: Xhat = a* Y + b*  (Lectures 12-15).
    if nargin < 6, y0 = []; end
    p_title('LMSE (best linear) estimator Xhat = a Y + b');
    a = covXY / varY; b = muX - a * muY;
    rho = covXY / sqrt(varX * varY);
    mmse = varX - covXY^2 / varY;
    p_step(1, 'Minimise E[(X - aY - b)^2]: set d/da = 0 and d/db = 0.');
    p_step(2, 'a* = sigma_XY / sigma_Y^2 = %s / %s = %s.', nstr(covXY), nstr(varY), nstr(a));
    p_step(3, 'b* = mu_X - a* mu_Y = %s - %s x %s = %s.', nstr(muX), nstr(a), nstr(muY), nstr(b));
    p_step(4, 'Estimator: Xhat = %s Y + %s.', nstr(a), nstr(b));
    p_step(5, 'Minimum MSE = sigma_X^2 - sigma_XY^2/sigma_Y^2 = sigma_X^2 (1 - rho^2) = %s - %s = %s  (rho = %s).', nstr(varX), nstr(covXY^2/varY), nstr(mmse), nstr(rho));
    p_obs('Observing Y removes %.1f%% of the uncertainty about X (rho^2 = %s).', 100*rho^2, nstr(rho^2));
    R = struct('a', a, 'b', b, 'mse', mmse, 'rho', rho);
    if ~isempty(y0)
        R.xhat = a * y0 + b;
        p_line('At y = %s: Xhat = %s.', nstr(y0), nstr(R.xhat));
    end
end

function R = lmse_data(x, y, y0)
% Data-driven LMSE of X from Y (moments estimated with 1/N; identical to least squares x on y).
    if nargin < 3, y0 = []; end
    x = double(x(:)); y = double(y(:)); N = numel(x);
    mx = mean(x); my = mean(y);
    vx = mean((x - mx).^2); vy = mean((y - my).^2); cxy = mean((x - mx) .* (y - my));
    fprintf('\nSample moments (1/N): mu_X = %s, mu_Y = %s, sigma_X^2 = %s, sigma_Y^2 = %s, sigma_XY = %s (N = %d).\n', nstr(mx), nstr(my), nstr(vx), nstr(vy), nstr(cxy), N);
    R = lmse_moments(mx, my, vx, vy, cxy, y0);
    e = x - (R.a * y + R.b);
    p_line('Empirical MSE = mean((x - xhat)^2) = %s (equals the formula above).', nstr(mean(e.^2)));
    w = [y ones(N, 1)] \ x;
    p_line('Check with least squares w = [y 1] \\ x: a = %s, b = %s (same line).', nstr(w(1)), nstr(w(2)));
end

function R = lmse_vector(muX, muY, Cxx, Cxy, Cyy, y)
% Vector LMSE: Xhat = muX + Cxy Cyy^-1 (y - muY); error covariance Cxx - Cxy Cyy^-1 Cyx.
% Scalar X with m observations: muX scalar, muY m x 1, Cxx scalar, Cxy 1 x m, Cyy m x m.
    if nargin < 6, y = []; end
    p_title('Vector LMSE estimator');
    A = Cxy / Cyy; b = muX - A * muY(:);
    Ce = Cxx - Cxy / Cyy * Cxy';
    p_step(1, 'A = C_XY C_YY^{-1} = %s.', mat2str(A, 5));
    p_step(2, 'b = mu_X - A mu_Y = %s.', mat2str(b, 5));
    p_step(3, 'Error covariance C_e = C_XX - C_XY C_YY^{-1} C_YX = %s.', mat2str(Ce, 5));
    R = struct('A', A, 'b', b, 'Ce', Ce);
    if ~isempty(y)
        R.xhat = A * y(:) + b;
        p_step(4, 'For y = %s: Xhat = A y + b = %s.', mat2str(y(:)', 5), mat2str(R.xhat, 6));
    end
end

function R = mmse_numeric(f, yRange, xlo, xhi, y0)
% MMSE estimator Xhat(y) = E[X | Y = y] for a joint pdf f(x, y) on
%   yRange(1) <= y <= yRange(2),  xlo(y) <= x <= xhi(y).
% f may be unnormalised (c is found). f, xlo, xhi must be vectorised (use .* and ./).
% Example (Nov 9 session): f = @(x,y) x + y, yRange = [0 2], xlo = @(y) y, xhi = @(y) y + 1.
    if nargin < 5, y0 = []; end
    g = @(yy, xx) f(xx, yy);
    total = integral2(g, yRange(1), yRange(2), xlo, xhi);
    c = 1 / total;
    p_title('MMSE estimator from a joint pdf (numerical integration)');
    p_step(1, 'Normalise: integral of f over the support = %s, so c = %s.', nstr(total), nstr(c));
    fy = @(y) c * integral(@(x) f(x, y), xlo(y), xhi(y));
    xhat = @(y) integral(@(x) x .* f(x, y), xlo(y), xhi(y)) / integral(@(x) f(x, y), xlo(y), xhi(y));
    p_step(2, 'Marginal f_Y(y) = integral of c f(x, y) dx over x; posterior f_X|Y(x|y) = f(x, y)/f_Y(y).');
    p_step(3, 'MMSE estimator Xhat(y) = E[X | Y = y] = integral of x f_X|Y(x|y) dx.');
    if ~isempty(y0)
        fprintf('        %10s %12s %12s\n', 'y', 'f_Y(y)', 'Xhat(y)');
        for v = y0(:)'
            fprintf('        %10.4f %12.6f %12.6f\n', v, fy(v), xhat(v));
        end
    end
    EX = c * integral2(@(yy, xx) xx .* f(xx, yy), yRange(1), yRange(2), xlo, xhi);
    EX2 = c * integral2(@(yy, xx) xx.^2 .* f(xx, yy), yRange(1), yRange(2), xlo, xhi);
    EY = c * integral2(@(yy, xx) yy .* f(xx, yy), yRange(1), yRange(2), xlo, xhi);
    EY2 = c * integral2(@(yy, xx) yy.^2 .* f(xx, yy), yRange(1), yRange(2), xlo, xhi);
    EXY = c * integral2(@(yy, xx) xx .* yy .* f(xx, yy), yRange(1), yRange(2), xlo, xhi);
    varX = EX2 - EX^2;
    h1 = @(y) arrayfun(@(v) xhat(v) * fy(v), y);
    h2 = @(y) arrayfun(@(v) xhat(v)^2 * fy(v), y);
    EXh = integral(h1, yRange(1), yRange(2));
    EXh2 = integral(h2, yRange(1), yRange(2));
    varXh = EXh2 - EXh^2;
    mmse = varX - varXh;
    p_step(4, 'E[X] = %s, E[X^2] = %s, so sigma_X^2 = %s.', nstr(EX), nstr(EX2), nstr(varX));
    p_step(5, 'E[Xhat] = %s (= E[X], the estimator is unbiased), E[Xhat^2] = %s, so sigma_Xhat^2 = %s.', nstr(EXh), nstr(EXh2), nstr(varXh));
    p_step(6, 'Error variance (minimum MSE) = sigma_X^2 - sigma_Xhat^2 = %s - %s = %s.', nstr(varX), nstr(varXh), nstr(mmse));
    p_obs('The estimator captures %.1f%% of the variability of X (sigma_Xhat^2/sigma_X^2).', 100*varXh/varX);
    varY = EY2 - EY^2; cxy = EXY - EX*EY;
    lm = varX - cxy^2/varY;
    p_line('For comparison, the LMSE line: a = %s, b = %s, MSE = %s (MMSE <= LMSE always).', nstr(cxy/varY), nstr(EX - cxy/varY*EY), nstr(lm));
    R = struct('c', c, 'EX', EX, 'varX', varX, 'varXhat', varXh, 'mmse', mmse, 'lmse', lm, 'xhat', xhat, 'fy', fy);
end

function R = mmse_discrete(P, xv, yv)
% MMSE and LMSE for a discrete joint pmf table P (rows = values of X, columns = values of Y).
    P = P / sum(P(:)); xv = xv(:); yv = yv(:)';
    p_title('MMSE / LMSE from a joint pmf table');
    pY = sum(P, 1); pX = sum(P, 2);
    xh = (xv' * P) ./ pY;
    p_step(1, 'Marginal of Y: %s.', mat2str(pY, 4));
    for j = 1:numel(yv)
        p_line('E[X | Y = %s] = sum x P(x, y)/P(y) = %s.', nstr(yv(j)), nstr(xh(j)));
    end
    EX = sum(xv .* pX); EX2 = sum(xv.^2 .* pX);
    mm = EX2 - sum(xh.^2 .* pY);
    EY = sum(yv .* pY); EY2 = sum(yv.^2 .* pY); EXY = xv' * P * yv';
    vX = EX2 - EX^2; vY = EY2 - EY^2; cxy = EXY - EX*EY;
    p_step(2, 'MMSE = E[X^2] - E[Xhat^2] = %s.', nstr(mm));
    p_step(3, 'LMSE: a = %s, b = %s, MSE = %s.', nstr(cxy/vY), nstr(EX - cxy/vY*EY), nstr(vX - cxy^2/vY));
    R = struct('xhat', xh, 'mmse', mm, 'lmse', vX - cxy^2/vY);
end

function R = estimatorMSE(est, theta, name)
% Bias, variance and MSE = variance + bias^2 of an estimator from its simulated values.
    if nargin < 3, name = 'estimator'; end
    b = mean(est) - theta; v = var(est, 1);
    R = struct('bias', b, 'var', v, 'mse', v + b^2);
    fprintf('  %-22s bias = %10.5g  variance = %10.5g  MSE = var + bias^2 = %10.5g\n', name, b, v, v + b^2);
end

function T = mc_compare(sampler, estimators, names, theta, trials)
% Monte Carlo comparison of estimators. sampler() returns one data set; estimators{k}(x) returns an estimate.
    if nargin < 5 || isempty(trials), trials = 5000; end
    rng(0);
    nE = numel(estimators); V = zeros(trials, nE);
    for t = 1:trials
        x = sampler();
        for k = 1:nE, V(t, k) = estimators{k}(x); end
    end
    p_title(sprintf('Monte Carlo comparison of estimators (%d trials, true value %s)', trials, nstr(theta)));
    T = cell(nE, 1);
    for k = 1:nE, T{k} = estimatorMSE(V(:, k), theta, names{k}); end
    mses = cellfun(@(s) s.mse, T);
    [~, b] = min(mses);
    p_obs('Lowest MSE: %s. Smaller MSE = closer to the true value on average (MSE = variance + bias^2).', names{b});
end

% =====================================================================
% J. POINT ESTIMATION: METHOD OF MOMENTS AND MAXIMUM LIKELIHOOD
% =====================================================================
function R = mom_estimate(x, dist)
% Method of moments for: normal, exponential, poisson, uniform (a,b), uniform0 (0,theta),
% gamma (shape k, rate lambda), bernoulli, geometric, lognormal, rayleigh, binomial.
    x = double(x(:)); n = numel(x);
    m1 = mean(x); m2 = mean(x.^2); v = m2 - m1^2;
    p_title(['Method of moments: ' dist]);
    p_step(1, 'Sample moments: mu1_hat = (1/n) sum x_i = %s,  mu2_hat = (1/n) sum x_i^2 = %s  (n = %d).', nstr(m1), nstr(m2), n);
    p_line('sigma_hat^2 = mu2_hat - mu1_hat^2 = %s, sigma_hat = %s.', nstr(v), nstr(sqrt(v)));
    switch lower(dist)
        case 'normal'
            R = struct('mu', m1, 'sigma2', v);
            p_step(2, 'E[X] = mu and E[X^2] = sigma^2 + mu^2, so mu_hat = %s, sigma^2_hat = %s.', nstr(m1), nstr(v));
        case 'exponential'
            R = struct('lambda', 1/m1);
            p_step(2, 'E[X] = 1/lambda, so lambda_hat = 1/mu1_hat = %s.', nstr(1/m1));
        case 'poisson'
            R = struct('lambda', m1);
            p_step(2, 'E[X] = lambda, so lambda_hat = %s.', nstr(m1));
        case 'uniform'
            a = m1 - sqrt(3*v); b = m1 + sqrt(3*v);
            R = struct('a', a, 'b', b);
            p_step(2, 'E[X] = (a + b)/2 and Var(X) = (b - a)^2/12, so a = mu1 - sqrt(3) sigma, b = mu1 + sqrt(3) sigma.');
            p_step(3, 'a_hat = %s - sqrt(3) x %s = %s,   b_hat = %s + sqrt(3) x %s = %s.', nstr(m1), nstr(sqrt(v)), nstr(a), nstr(m1), nstr(sqrt(v)), nstr(b));
        case 'uniform0'
            R = struct('theta', 2*m1);
            p_step(2, 'E[X] = theta/2, so theta_hat = 2 mu1_hat = %s.', nstr(2*m1));
        case 'gamma'
            lam = m1 / v; k = m1^2 / v;
            R = struct('k', k, 'lambda', lam);
            p_step(2, 'E[X] = k/lambda and Var(X) = k/lambda^2, so lambda_hat = mu1/sigma^2 = %s, k_hat = mu1^2/sigma^2 = %s.', nstr(lam), nstr(k));
        case 'bernoulli'
            R = struct('p', m1);
            p_step(2, 'E[X] = p, so p_hat = %s.', nstr(m1));
        case 'geometric'
            R = struct('p', 1/m1);
            p_step(2, 'E[X] = 1/p (trials to first success), so p_hat = %s.', nstr(1/m1));
        case 'lognormal'
            s2 = log(m2 / m1^2); mu = log(m1) - s2/2;
            R = struct('mu', mu, 'sigma2', s2);
            p_step(2, 'E[X] = e^(mu + sigma^2/2), E[X^2] = e^(2mu + 2sigma^2), so sigma^2_hat = ln(mu2/mu1^2) = %s, mu_hat = ln(mu1) - sigma^2/2 = %s.', nstr(s2), nstr(mu));
        case 'rayleigh'
            R = struct('sigma', m1 * sqrt(2/pi));
            p_step(2, 'E[X] = sigma sqrt(pi/2), so sigma_hat = %s.', nstr(R.sigma));
        case 'binomial'
            m = m1^2 / (m1 - v); p = m1 / m;
            R = struct('m', m, 'p', p);
            p_step(2, 'E[X] = m p and Var(X) = m p (1 - p), so p_hat = 1 - sigma^2/mu1 = %s, m_hat = mu1/p_hat = %s.', nstr(p), nstr(m));
        otherwise
            error('Unknown distribution %s.', dist);
    end
end

function R = mle_estimate(x, dist)
% Maximum likelihood estimates + asymptotic variances (1/Fisher information) for common distributions.
    x = double(x(:)); n = numel(x);
    p_title(['Maximum likelihood: ' dist]);
    switch lower(dist)
        case 'normal'
            mu = mean(x); s2 = mean((x - mu).^2);
            p_step(1, 'l(mu, sigma^2) = -(n/2) ln(2 pi sigma^2) - sum (x_i - mu)^2/(2 sigma^2).');
            p_step(2, 'dl/dmu = 0 gives mu_hat = xbar = %s;  dl/dsigma^2 = 0 gives sigma^2_hat = (1/n) sum (x_i - xbar)^2 = %s.', nstr(mu), nstr(s2));
            p_step(3, 'Asymptotic variances: Var(mu_hat) = sigma^2/n = %s;  Var(sigma^2_hat) = 2 sigma^4/n = %s.', nstr(s2/n), nstr(2*s2^2/n));
            p_obs('sigma^2_hat divides by n, so it is biased (E = (n-1)sigma^2/n); s^2 divides by n-1 and is unbiased.');
            R = struct('mu', mu, 'sigma2', s2, 'var_mu', s2/n, 'var_sigma2', 2*s2^2/n);
        case 'exponential'
            lam = 1 / mean(x);
            p_step(1, 'l(lambda) = n ln(lambda) - lambda sum x_i;  dl/dlambda = n/lambda - sum x_i = 0.');
            p_step(2, 'lambda_hat = n / sum x_i = 1/xbar = %s.', nstr(lam));
            p_step(3, 'Fisher information I(lambda) = n/lambda^2, so Var(lambda_hat) ~ lambda^2/n = %s.', nstr(lam^2/n));
            R = struct('lambda', lam, 'var_lambda', lam^2/n);
        case 'poisson'
            lam = mean(x);
            p_step(1, 'l(lambda) = -n lambda + (sum x_i) ln lambda - sum ln(x_i!);  dl/dlambda = -n + sum x_i/lambda = 0.');
            p_step(2, 'lambda_hat = xbar = %s;  Var(lambda_hat) = lambda/n = %s.', nstr(lam), nstr(lam/n));
            R = struct('lambda', lam, 'var_lambda', lam/n);
        case 'bernoulli'
            p = mean(x);
            p_step(1, 'l(p) = (sum x_i) ln p + (n - sum x_i) ln(1 - p).');
            p_step(2, 'p_hat = xbar = %s;  Var(p_hat) = p(1-p)/n = %s.', nstr(p), nstr(p*(1-p)/n));
            R = struct('p', p, 'var_p', p*(1-p)/n);
        case 'geometric'
            p = 1 / mean(x);
            p_step(1, 'l(p) = n ln p + (sum x_i - n) ln(1 - p).');
            p_step(2, 'p_hat = 1/xbar = %s;  Var(p_hat) ~ p^2(1-p)/n = %s.', nstr(p), nstr(p^2*(1-p)/n));
            R = struct('p', p, 'var_p', p^2*(1-p)/n);
        case 'uniform'
            a = min(x); b = max(x);
            p_step(1, 'L(a, b) = 1/(b - a)^n when a <= all x_i <= b, else 0. L grows as (b - a) shrinks.');
            p_step(2, 'So a_hat = min x_i = %s and b_hat = max x_i = %s (no derivative: the support depends on the parameters).', nstr(a), nstr(b));
            p_line('Sir''s Final 2024 version: b_hat = (n+1)/n max x_i = %s.', nstr((n+1)/n*b));
            R = struct('a', a, 'b', b, 'b_adj', (n+1)/n*b);
        case 'uniform0'
            th = max(x);
            p_step(1, 'L(theta) = theta^(-n) for theta >= max x_i, decreasing in theta, so theta_hat = max x_i = %s.', nstr(th));
            p_step(2, 'E[max] = n theta/(n+1) (biased low); the unbiased version is (n+1)/n max = %s.', nstr((n+1)/n*th));
            R = struct('theta', th, 'theta_unbiased', (n+1)/n*th);
        case 'lognormal'
            lx = log(x); mu = mean(lx); s2 = mean((lx - mu).^2);
            p_step(1, 'l(mu, sigma^2) = -n ln(sqrt(2 pi) sigma) - sum ln x_i - sum (ln x_i - mu)^2/(2 sigma^2).');
            p_step(2, 'mu_hat = (1/n) sum ln x_i = %s;  sigma^2_hat = (1/n) sum (ln x_i - mu_hat)^2 = %s.', nstr(mu), nstr(s2));
            p_step(3, 'Asymptotic variances: Var(mu_hat) = sigma^2/n = %s;  Var(sigma^2_hat) = 2 sigma^4/n = %s.', nstr(s2/n), nstr(2*s2^2/n));
            R = struct('mu', mu, 'sigma2', s2, 'var_mu', s2/n, 'var_sigma2', 2*s2^2/n);
        case 'rayleigh'
            s2 = sum(x.^2) / (2*n);
            p_step(1, 'l(sigma^2) = sum ln x_i - n ln sigma^2 - sum x_i^2/(2 sigma^2).');
            p_step(2, 'sigma^2_hat = sum x_i^2/(2n) = %s;  Var(sigma^2_hat) = sigma^4/n = %s.', nstr(s2), nstr(s2^2/n));
            R = struct('sigma2', s2, 'var_sigma2', s2^2/n);
        case 'gamma'
            M0 = mom_estimate(x, 'gamma');
            lp = @(xx, th) (th(1) - 1) * log(xx) - th(2) * xx + th(1) * log(th(2)) - gammaln(th(1));
            Rn = mle_numeric(lp, [M0.k M0.lambda], x, {'shape k', 'rate lambda'});
            R = struct('k', Rn.theta(1), 'lambda', Rn.theta(2), 'se', Rn.se);
        otherwise
            error('Unknown distribution %s.', dist);
    end
end

function R = mle_numeric(logpdf, theta0, x, names)
% Numerical MLE for ANY density: maximises sum log f(x_i; theta) with fminsearch.
% logpdf = @(x, th) ... (vectorised in x). Asymptotic variances from the numerical Hessian.
    if nargin < 4 || isempty(names)
        names = cell(1, numel(theta0));
        for j = 1:numel(theta0), names{j} = sprintf('theta%d', j); end
    end
    x = double(x(:));
    nll = @(th) -sum(logpdf(x, th));
    opts = optimset('MaxFunEvals', 1e5, 'MaxIter', 1e5, 'TolX', 1e-10, 'TolFun', 1e-12);
    th = fminsearch(nll, theta0, opts);
    Hs = numHessian(nll, th);
    C = Hs \ eye(numel(th));
    se = sqrt(abs(diag(C)));
    p_title('Numerical maximum likelihood (fminsearch)');
    p_line('max log-likelihood = %s', nstr(-nll(th)));
    fprintf('  %-14s %14s %16s %16s\n', 'parameter', 'estimate', 'asym. variance', 'asym. std error');
    for j = 1:numel(th)
        fprintf('  %-14s %14.6g %16.6g %16.6g\n', names{j}, th(j), C(j, j), se(j));
    end
    p_obs('Asymptotic variance = inverse of the observed Fisher information (the Hessian of -log L at the maximum).');
    R = struct('theta', th(:), 'cov', C, 'se', se);
end

function Hs = numHessian(f, th)
% Central-difference Hessian of a scalar function.
    th = th(:); k = numel(th); Hs = zeros(k);
    h = 1e-4 * max(abs(th), 1);
    for i = 1:k
        for j = i:k
            ei = zeros(k, 1); ej = ei; ei(i) = h(i); ej(j) = h(j);
            Hs(i, j) = (f(th + ei + ej) - f(th + ei - ej) - f(th - ei + ej) + f(th - ei - ej)) / (4 * h(i) * h(j));
            Hs(j, i) = Hs(i, j);
        end
    end
end

% =====================================================================
% K. ANOVA (Final 2023 Q3 style; only if asked)
% =====================================================================
function R = anova_oneway(Y)
% One-way ANOVA. Y: matrix (each column = one treatment) or cell array of vectors.
    if ~iscell(Y)
        C = cell(1, size(Y, 2));
        for j = 1:size(Y, 2), C{j} = Y(:, j); end
        Y = C;
    end
    a = numel(Y); allv = cell2mat(cellfun(@(v) v(:), Y, 'UniformOutput', false)');
    allv = allv(:); N = numel(allv); gm = mean(allv);
    SStr = 0;
    for j = 1:a, SStr = SStr + numel(Y{j}) * (mean(Y{j}) - gm)^2; end
    SST = sum((allv - gm).^2); SSE = SST - SStr;
    df1 = a - 1; df2 = N - a; F0 = (SStr/df1) / (SSE/df2); p = 1 - fCDF(F0, df1, df2);
    p_title('One-way ANOVA');
    fprintf('  %-12s %12s %5s %12s %10s %10s\n', 'source', 'SS', 'df', 'MS', 'F0', 'P');
    fprintf('  %-12s %12.5g %5d %12.5g %10.4f %10.4f\n', 'treatments', SStr, df1, SStr/df1, F0, p);
    fprintf('  %-12s %12.5g %5d %12.5g\n', 'error', SSE, df2, SSE/df2);
    fprintf('  %-12s %12.5g %5d\n', 'total', SST, N - 1);
    if p < 0.05
        p_obs('P = %s < 0.05: the treatment means differ.', nstr(p));
    else
        p_obs('P = %s >= 0.05: no evidence the treatment means differ.', nstr(p));
    end
    R = struct('F0', F0, 'p', p, 'SStr', SStr, 'SSE', SSE);
end

function R = anova_rbd(Y, alpha)
% Randomized complete block design. Y: rows = blocks (e.g. travellers), columns = treatments (e.g. motels).
    if nargin < 2 || isempty(alpha), alpha = 0.05; end
    [b, a] = size(Y); gm = mean(Y(:));
    SStr = b * sum((mean(Y, 1) - gm).^2);
    SSbl = a * sum((mean(Y, 2) - gm).^2);
    SST = sum((Y(:) - gm).^2); SSE = SST - SStr - SSbl;
    dfE = (a - 1) * (b - 1);
    F0 = (SStr/(a-1)) / (SSE/dfE); p = 1 - fCDF(F0, a - 1, dfE); fc = f_a(alpha, a - 1, dfE);
    p_title('Randomized complete block design ANOVA  [Montgomery 13-4]');
    p_step(1, 'H0: all %d treatment means are equal; H1: at least one differs. Blocks remove block-to-block variation.', a);
    fprintf('  %-12s %12s %5s %12s %10s %10s\n', 'source', 'SS', 'df', 'MS', 'F0', 'P');
    fprintf('  %-12s %12.5g %5d %12.5g %10.4f %10.4f\n', 'treatments', SStr, a-1, SStr/(a-1), F0, p);
    fprintf('  %-12s %12.5g %5d %12.5g\n', 'blocks', SSbl, b-1, SSbl/(b-1));
    fprintf('  %-12s %12.5g %5d %12.5g\n', 'error', SSE, dfE, SSE/dfE);
    fprintf('  %-12s %12.5g %5d\n', 'total', SST, a*b - 1);
    p_step(2, 'Reject H0 if F0 > f_{%s,%d,%d} = %s.', nstr(alpha), a-1, dfE, nstr(fc));
    if F0 > fc
        p_obs('F0 = %s > %s: reject H0, the treatments differ.', nstr(F0), nstr(fc));
    else
        p_obs('F0 = %s <= %s: fail to reject H0, no evidence the treatments differ.', nstr(F0), nstr(fc));
    end
    R = struct('F0', F0, 'p', p, 'fcrit', fc);
end
