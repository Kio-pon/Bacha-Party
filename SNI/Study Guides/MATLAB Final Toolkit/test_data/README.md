# Test data for SI_Final_Mega

Made by `make_data.py` (seeded, so rerunning gives the same files). Copy this folder's files next to `SI_Final_Mega.mlx`, or `cd` into this folder in MATLAB.
Paste each block into Section 16 (or the command window) and compare the printout with the expected numbers.
MSE is SSE/N everywhere, the same as Sir's solutions.

## 1. Line vs exponential vs power law: power law should win (Section 6)

Files: `models_power.csv`

```matlab
S = loadData('models_power.csv'); x = S.x; y = S.y;
M1 = fitPoly(x, y, 1, 'Line'); M2 = fitExp(x, y, 'Exponential'); M3 = fitPower(x, y, 'Power law');
biasVariance({M1, M2, M3}); compareModels({M1, M2, M3}); plotFits(x, y, {M1, M2, M3}, 'x', 'y');
```

Expected:

| Model | Fit | Bias | Variance | MSE |
|---|---|---|---|---|
| Line | `y = -26.5214 + 14.5428 x` | 0.0000 | 67.0746 | 67.0746 |
| Exponential | `y = 6.1390 e^(0.3070 x)` | -4.3310 | 644.1790 | 662.9365 |
| Power law | `y = 3.0810 x^1.5887` | 0.2082 | 18.8624 | 18.9058 |

Best by MSE: **Power law**.

## 2. Same question, exponential should win (Section 6, Excel file)

Files: `models_exp.xlsx`

```matlab
S = loadData('models_exp.xlsx'); x = S.t; y = S.count;
M1 = fitPoly(x, y, 1, 'Line'); M2 = fitExp(x, y, 'Exponential'); M3 = fitPower(x, y, 'Power law');
biasVariance({M1, M2, M3}); compareModels({M1, M2, M3});
```

Expected:

| Model | Fit | Bias | Variance | MSE |
|---|---|---|---|---|
| Line | `y = -17.7950 + 10.0667 x` | 0.0000 | 156.6599 | 156.6599 |
| Exponential | `y = 4.2859 e^(0.3179 x)` | -0.1465 | 10.5412 | 10.5626 |
| Power law | `y = 4.6828 x^1.1308` | 4.5845 | 255.2517 | 276.2693 |

Best by MSE: **Exponential**.

## 3. Final 2024 Q3 style: load, clean, fit three models (Sections 1 and 2)

Files: `pickup_loop.xlsx`

```matlab
S = loadData('pickup_loop.xlsx'); Y = S.Y; X = S.X;
showData(Y, X); [Y, X] = dropMissing(Y, X); describeData(X, 'X');
M1 = fitTerms(Y, X, [0 1 2], 'Model 1'); M2 = fitTerms(Y, X, [0 1 3], 'Model 2'); M3 = fitTerms(Y, X, [0 1 2 3], 'Model 3');
compareModels({M1, M2, M3}); residualAnalysis(M2);
```

Expected:

400 rows, 4 with a missing value, so 396 remain after dropMissing.

| Model | Coefficients | MSE = SSE/N |
|---|---|---|
| c0 + c1 Y + c2 Y^2 | 4.1983, 10.5313, -0.3150 | 12.1561 |
| c0 + c1 Y + c3 Y^3 | 4.2892, 10.1567, -0.0701 | 12.1538 |
| c0 + c1 Y + c2 Y^2 + c3 Y^3 | 4.3318, 9.9960, 0.1278, -0.0975 | 12.1536 |

Models 2 and 3 should be almost tied, so compareModels picks the simpler Model 2.

## 4. Quadratic vs reciprocal with a test file (Section 4)

Files: `windmill_train.csv`, `windmill_test.csv`

```matlab
S = loadData('windmill_train.csv'); x = S.speed; y = S.power;
T = loadData('windmill_test.csv'); xv = T.speed; yv = T.power;
Mq = fitPoly(x, y, 2, 'Quadratic'); Mr = fitReciprocal(x, y, 'Reciprocal');
compareModels({Mq, Mr}); validateModels({Mq, Mr}, xv, yv);
```

Expected:

Training MSE: quadratic 0.004438, reciprocal 0.004042.

Test sum of |e|: quadratic 0.3834, reciprocal 0.3341. Reciprocal should win.

## 5. Simple linear regression with every interval (Section 3)

Files: `regression_simple.csv`

```matlab
S = loadData('regression_simple.csv'); x = S.temp; y = S.yield_pct;
regress_simple(x, y, 0.05, 30, 'yield on temperature', true);
```

Expected:

b1 = 1.7616, b0 = 13.9911, R^2 = 0.9522, sigma^2 hat = 11.9069.

95% CI on beta1: [1.5523, 1.9708].

At x0 = 30: fitted 66.8381, mean CI [64.9850, 68.6911], prediction interval [59.2920, 74.3842].

## 6. One sample: t test, interval, variance test (Sections 10 and 11)

Files: `one_sample.csv`

```matlab
S = loadData('one_sample.csv'); v = S.volume_ml;
ttest_mean_data(v, 500, 0.05, 'upper', 'the mean fill volume');
ci_mean_t_data(v, 0.95);
chi2test_var_data(v, 4, 0.05, 'upper', 'the variance of fill volume');
```

Expected:

n = 25, mean = 501.4196, s = 2.1136.

H1: mu > 500: t0 = 3.3582, p = 0.0013, reject H0 at 5%.

95% CI on mu: [500.5471, 502.2921].

H1: sigma^2 > 4: chi2 = 26.8043 on 24 df, p = 0.3137.

## 7. Two samples: pooled t with CI, F test on variances (Section 12)

Files: `two_sample.xlsx`

```matlab
S = loadData('two_sample.xlsx'); a = S.coop; b = S.intern;
ttest_2pooled_data(a, b, 0, 0.10, 'two', 'the difference in mean wage (co-op minus intern)');
ftest_2var_data(a, b, 0.05, 'two');
```

Expected:

Means 17.5133 and 17.0558, pooled sp = 1.0892.

t0 = 1.0289 on 22 df, two-sided p = 0.3147. 90% CI on mu1 - mu2: [-0.3060, 1.2210].

F = 0.5244 on (11, 11) df, two-sided p = 0.2993.

## 8. Paired t test (Section 12)

Files: `paired.csv`

```matlab
S = loadData('paired.csv');
ttest_paired_data(S.after, S.before, 0, 0.05, 'upper', 'the mean increase (after minus before)');
```

Expected:

Mean difference 0.9600, t0 = 1.8250 on 9 df, p = 0.0506.

## 9. Outlier removal by standardized residuals (Section 5)

Files: `outliers.csv`

```matlab
S = loadData('outliers.csv');
[xc, yc, M] = removeOutliers(S.load_kg, S.reading_mV, 1, 2.5);
```

Expected:

Two planted outliers: rows 8 and 23 (load 4.83 and 15.17 kg). Both should be removed, then the line refits close to y = 1.5 + 0.8 x.
