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
