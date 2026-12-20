"""Make exam-style test files for SI_Final_Mega and write README.md with the expected answers.

Run:  python3 make_data.py   (from this folder). Seeded, so the numbers never change.
"""
import numpy as np
import pandas as pd
from scipy import stats
from pathlib import Path

HERE = Path(__file__).parent
rng = np.random.default_rng(362)
readme = []


def save(df, name):
    p = HERE / name
    if name.endswith('.csv'):
        df.to_csv(p, index=False)
    else:
        df.to_excel(p, index=False)
    return name


def fits(x, y):
    """Line, exponential, power law: MSE, bias, variance in original units (MSE = SSE/N)."""
    out = {}
    b1, b0 = np.polyfit(x, y, 1)
    out['Line'] = (f"y = {b0:.4f} + {b1:.4f} x", y - (b0 + b1 * x))
    b, la = np.polyfit(x, np.log(y), 1)
    out['Exponential'] = (f"y = {np.exp(la):.4f} e^({b:.4f} x)", y - np.exp(la) * np.exp(b * x))
    b, la = np.polyfit(np.log(x), np.log(y), 1)
    out['Power law'] = (f"y = {np.exp(la):.4f} x^{b:.4f}", y - np.exp(la) * x ** b)
    rows = ['| Model | Fit | Bias | Variance | MSE |', '|---|---|---|---|---|']
    for k, (f, e) in out.items():
        rows.append(f"| {k} | `{f}` | {round(e.mean(), 4) + 0.0:.4f} | {e.var():.4f} | {np.mean(e**2):.4f} |")
    best = min(out, key=lambda k: np.mean(out[k][1] ** 2))
    return '\n'.join(rows) + f"\n\nBest by MSE: **{best}**."


def section(title, files, matlab, expect):
    readme.append(f"## {title}\n\nFiles: {', '.join(f'`{f}`' for f in files)}\n\n```matlab\n{matlab.strip()}\n```\n\nExpected:\n\n{expect.strip()}\n")


# 1. Power law wins (Section 6)
x = np.round(np.linspace(1, 12, 24), 2)
y = np.round(3.0 * x ** 1.6 * np.exp(rng.normal(0, 0.06, x.size)), 3)
f1 = save(pd.DataFrame({'x': x, 'y': y}), 'models_power.csv')
section('1. Line vs exponential vs power law: power law should win (Section 6)', [f1], """
S = loadData('models_power.csv'); x = S.x; y = S.y;
M1 = fitPoly(x, y, 1, 'Line'); M2 = fitExp(x, y, 'Exponential'); M3 = fitPower(x, y, 'Power law');
biasVariance({M1, M2, M3}); compareModels({M1, M2, M3}); plotFits(x, y, {M1, M2, M3}, 'x', 'y');
""", fits(x, y))

# 2. Exponential wins, xlsx (Section 6)
t = np.arange(0, 10.5, 0.5)
c = np.round(5.0 * np.exp(0.32 * t) * np.exp(rng.normal(0, 0.05, t.size)), 3)
f2 = save(pd.DataFrame({'t': t + 0.5, 'count': c}), 'models_exp.xlsx')
section('2. Same question, exponential should win (Section 6, Excel file)', [f2], """
S = loadData('models_exp.xlsx'); x = S.t; y = S.count;
M1 = fitPoly(x, y, 1, 'Line'); M2 = fitExp(x, y, 'Exponential'); M3 = fitPower(x, y, 'Power law');
biasVariance({M1, M2, M3}); compareModels({M1, M2, M3});
""", fits(t + 0.5, c))

# 3. Final 2024 Q3 style: big file, missing values, three constructed models (Sections 1, 2)
N = 400
Yw = np.sort(rng.uniform(0, 3, N))
Xv = 4.8 + 10.2 * Yw - 0.11 * Yw ** 3 + rng.normal(0, 3.6, N)
df = pd.DataFrame({'Y': np.round(Yw, 4), 'X': np.round(Xv, 4)})
miss = rng.choice(N, 4, replace=False)
df.loc[miss[:2], 'X'] = np.nan
df.loc[miss[2:], 'Y'] = np.nan
f3 = save(df, 'pickup_loop.xlsx')
ok = df.dropna()
yy, xx = ok['Y'].to_numpy(), ok['X'].to_numpy()
lines = ['| Model | Coefficients | MSE = SSE/N |', '|---|---|---|']
for nm, pw in [('c0 + c1 Y + c2 Y^2', [0, 1, 2]), ('c0 + c1 Y + c3 Y^3', [0, 1, 3]), ('c0 + c1 Y + c2 Y^2 + c3 Y^3', [0, 1, 2, 3])]:
    H = np.column_stack([yy ** p for p in pw])
    w = np.linalg.lstsq(H, xx, rcond=None)[0]
    lines.append(f"| {nm} | {', '.join(f'{v:.4f}' for v in w)} | {np.mean((xx - H @ w) ** 2):.4f} |")
section('3. Final 2024 Q3 style: load, clean, fit three models (Sections 1 and 2)', [f3], """
S = loadData('pickup_loop.xlsx'); Y = S.Y; X = S.X;
showData(Y, X); [Y, X] = dropMissing(Y, X); describeData(X, 'X');
M1 = fitTerms(Y, X, [0 1 2], 'Model 1'); M2 = fitTerms(Y, X, [0 1 3], 'Model 2'); M3 = fitTerms(Y, X, [0 1 2 3], 'Model 3');
compareModels({M1, M2, M3}); residualAnalysis(M2);
""", f"{N} rows, 4 with a missing value, so {len(ok)} remain after dropMissing.\n\n" + '\n'.join(lines)
    + "\n\nModels 2 and 3 should be almost tied, so compareModels picks the simpler Model 2.")

# 4. Train and test files, reciprocal model wins on validation (Section 4)
xt = np.round(np.sort(rng.uniform(2.5, 10, 25)), 2)
yt = np.round(2.95 - 6.9 / xt + rng.normal(0, 0.06, xt.size), 4)
xv = np.round(np.sort(rng.uniform(2.5, 10, 8)), 2)
yv = np.round(2.95 - 6.9 / xv + rng.normal(0, 0.06, xv.size), 4)
f4a = save(pd.DataFrame({'speed': xt, 'power': yt}), 'windmill_train.csv')
f4b = save(pd.DataFrame({'speed': xv, 'power': yv}), 'windmill_test.csv')
q = np.polyfit(xt, yt, 2)
r = np.polyfit(1 / xt, yt, 1)
eq, er = yv - np.polyval(q, xv), yv - np.polyval(r, 1 / xv)
section('4. Quadratic vs reciprocal with a test file (Section 4)', [f4a, f4b], """
S = loadData('windmill_train.csv'); x = S.speed; y = S.power;
T = loadData('windmill_test.csv'); xv = T.speed; yv = T.power;
Mq = fitPoly(x, y, 2, 'Quadratic'); Mr = fitReciprocal(x, y, 'Reciprocal');
compareModels({Mq, Mr}); validateModels({Mq, Mr}, xv, yv);
""", f"Training MSE: quadratic {np.mean((yt-np.polyval(q,xt))**2):.6f}, reciprocal {np.mean((yt-np.polyval(r,1/xt))**2):.6f}.\n\n"
    f"Test sum of |e|: quadratic {np.abs(eq).sum():.4f}, reciprocal {np.abs(er).sum():.4f}. Reciprocal should win.")

# 5. Simple linear regression with intervals (Section 3)
xs = np.round(rng.uniform(10, 40, 18), 1)
ys = np.round(12 + 1.8 * xs + rng.normal(0, 4, xs.size), 2)
f5 = save(pd.DataFrame({'temp': xs, 'yield_pct': ys}), 'regression_simple.csv')
res = stats.linregress(xs, ys)
n = xs.size
sxx = np.sum((xs - xs.mean()) ** 2)
s2 = np.sum((ys - res.intercept - res.slope * xs) ** 2) / (n - 2)
tc = stats.t.isf(0.025, n - 2)
x0 = 30
y0 = res.intercept + res.slope * x0
cim = tc * np.sqrt(s2 * (1 / n + (x0 - xs.mean()) ** 2 / sxx))
pim = tc * np.sqrt(s2 * (1 + 1 / n + (x0 - xs.mean()) ** 2 / sxx))
section('5. Simple linear regression with every interval (Section 3)', [f5], """
S = loadData('regression_simple.csv'); x = S.temp; y = S.yield_pct;
regress_simple(x, y, 0.05, 30, 'yield on temperature', true);
""", f"b1 = {res.slope:.4f}, b0 = {res.intercept:.4f}, R^2 = {res.rvalue**2:.4f}, sigma^2 hat = {s2:.4f}.\n\n"
    f"95% CI on beta1: [{res.slope - tc*np.sqrt(s2/sxx):.4f}, {res.slope + tc*np.sqrt(s2/sxx):.4f}].\n\n"
    f"At x0 = 30: fitted {y0:.4f}, mean CI [{y0-cim:.4f}, {y0+cim:.4f}], prediction interval [{y0-pim:.4f}, {y0+pim:.4f}].")

# 6. One sample: t test, CI, chi-square on the variance (Sections 10, 11)
v = np.round(rng.normal(500.9, 2.1, 25), 2)
f6 = save(pd.DataFrame({'volume_ml': v}), 'one_sample.csv')
tt = stats.ttest_1samp(v, 500, alternative='greater')
s2v = v.var(ddof=1)
chi = (v.size - 1) * s2v / 4
ci = stats.t.interval(0.95, v.size - 1, v.mean(), v.std(ddof=1) / np.sqrt(v.size))
section('6. One sample: t test, interval, variance test (Sections 10 and 11)', [f6], """
S = loadData('one_sample.csv'); v = S.volume_ml;
ttest_mean_data(v, 500, 0.05, 'upper', 'the mean fill volume');
ci_mean_t_data(v, 0.95);
chi2test_var_data(v, 4, 0.05, 'upper', 'the variance of fill volume');
""", f"n = {v.size}, mean = {v.mean():.4f}, s = {v.std(ddof=1):.4f}.\n\n"
    f"H1: mu > 500: t0 = {tt.statistic:.4f}, p = {tt.pvalue:.4f}, {'reject' if tt.pvalue < 0.05 else 'fail to reject'} H0 at 5%.\n\n"
    f"95% CI on mu: [{ci[0]:.4f}, {ci[1]:.4f}].\n\n"
    f"H1: sigma^2 > 4: chi2 = {chi:.4f} on {v.size-1} df, p = {stats.chi2.sf(chi, v.size-1):.4f}.")

# 7. Two samples: pooled t, F test (Section 12)
a = np.round(rng.normal(17.6, 0.9, 12), 2)
b = np.round(rng.normal(16.7, 0.9, 12), 2)
f7 = save(pd.DataFrame({'coop': a, 'intern': b}), 'two_sample.xlsx')
tp = stats.ttest_ind(a, b, equal_var=True)
F = a.var(ddof=1) / b.var(ddof=1)
pF = 2 * min(stats.f.cdf(F, 11, 11), stats.f.sf(F, 11, 11))
sp = np.sqrt((11 * a.var(ddof=1) + 11 * b.var(ddof=1)) / 22)
hw = stats.t.isf(0.05, 22) * sp * np.sqrt(2 / 12)
d = a.mean() - b.mean()
section('7. Two samples: pooled t with CI, F test on variances (Section 12)', [f7], """
S = loadData('two_sample.xlsx'); a = S.coop; b = S.intern;
ttest_2pooled_data(a, b, 0, 0.10, 'two', 'the difference in mean wage (co-op minus intern)');
ftest_2var_data(a, b, 0.05, 'two');
""", f"Means {a.mean():.4f} and {b.mean():.4f}, pooled sp = {sp:.4f}.\n\n"
    f"t0 = {tp.statistic:.4f} on 22 df, two-sided p = {tp.pvalue:.4f}. 90% CI on mu1 - mu2: [{d-hw:.4f}, {d+hw:.4f}].\n\n"
    f"F = {F:.4f} on (11, 11) df, two-sided p = {pF:.4f}.")

# 8. Paired before/after (Section 12)
before = np.round(rng.normal(70, 6, 10), 1)
after = np.round(before + rng.normal(2.2, 2.5, 10), 1)
f8 = save(pd.DataFrame({'before': before, 'after': after}), 'paired.csv')
tpd = stats.ttest_rel(after, before, alternative='greater')
section('8. Paired t test (Section 12)', [f8], """
S = loadData('paired.csv');
ttest_paired_data(S.after, S.before, 0, 0.05, 'upper', 'the mean increase (after minus before)');
""", f"Mean difference {np.mean(after-before):.4f}, t0 = {tpd.statistic:.4f} on 9 df, p = {tpd.pvalue:.4f}.")

# 9. Outliers (Section 5)
xo = np.round(np.linspace(0, 20, 30), 2)
yo = np.round(1.5 + 0.8 * xo + rng.normal(0, 0.5, xo.size), 3)
yo[[7, 22]] += [6.0, -5.5]
f9 = save(pd.DataFrame({'load_kg': xo, 'reading_mV': yo}), 'outliers.csv')
section('9. Outlier removal by standardized residuals (Section 5)', [f9], """
S = loadData('outliers.csv');
[xc, yc, M] = removeOutliers(S.load_kg, S.reading_mV, 1, 2.5);
""", "Two planted outliers: rows 8 and 23 (load 4.83 and 15.17 kg). Both should be removed, then the line refits close to y = 1.5 + 0.8 x.")

head = """# Test data for SI_Final_Mega

Made by `make_data.py` (seeded, so rerunning gives the same files). Copy this folder's files next to `SI_Final_Mega.mlx`, or `cd` into this folder in MATLAB.
Paste each block into Section 16 (or the command window) and compare the printout with the expected numbers.
MSE is SSE/N everywhere, the same as Sir's solutions.

"""
(HERE / 'README.md').write_text(head + '\n'.join(readme), encoding='utf-8')
print('wrote', sorted(p.name for p in HERE.iterdir() if p.suffix in ('.csv', '.xlsx')))
