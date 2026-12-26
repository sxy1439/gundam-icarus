import numpy as np
import awkward as ak
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit


def _wquantile(x, w, q):
    idx = np.argsort(x)
    cw = np.cumsum(w[idx])
    return np.interp(q * cw[-1], cw, x[idx])


# below are two functions to tryy -- gaus+exp and gaus+exp+c -- where C removes some baseline noise if any
def gaussexp(x, N, mu, sig, k):
    t = (np.asarray(x, float) - mu) / sig
    return np.where(t >= -k, N * np.exp(-0.5 * t * t), N * np.exp(0.5 * k * k + k * t))


def gaussexp_const(x, N, mu, sig, k, c):
    return gaussexp(x, N, mu, sig, k) + c


def fit_tail(v, w, model='gaussexp+c', fit_range=None, nbins=60, min_entries=50):
    v, w = np.asarray(v, float), np.asarray(w, float)
    good = np.isfinite(v) & np.isfinite(w)
    v, w = v[good], w[good]

    out = dict(mu=np.nan, mu_err=np.nan, sigma=np.nan, sigma_err=np.nan, p=None, perr=None, model=model, range=(np.nan, np.nan), binwidth=np.nan, chi2=np.nan, ndf=0, n=len(v))

    if len(v) < min_entries:
        return out

    med = _wquantile(v, w, 0.5)
    s = 1.4826 * _wquantile(np.abs(v - med), w, 0.5)

    if not np.isfinite(s) or s <= 0:
        s = np.std(v) if np.std(v) > 0 else 0.1

    hh, ee = np.histogram(v, bins=40, range=(med - 3 * s, med + 3 * s), weights=w)
    mode = 0.5 * (ee[np.argmax(hh)] + ee[np.argmax(hh) + 1])

    if fit_range is None:
        lo, hi = _wquantile(v, w, 0.005), _wquantile(v, w, 0.995)
    else:
        lo, hi = fit_range

    sel = (v > lo) & (v < hi)

    if sel.sum() < min_entries:
        return out

    hist, edges = np.histogram(v[sel], bins=nbins, range=(lo, hi), weights=w[sel])
    hist2, _ = np.histogram(v[sel], bins=nbins, range=(lo, hi), weights=w[sel] ** 2)
    c = 0.5 * (edges[1:] + edges[:-1])
    err = np.sqrt(hist2)
    err[err == 0] = np.min(err[err > 0]) if np.any(err > 0) else 1.0

    p0 = [hist.max(), mode, 0.7 * s, 1.0, 0.01 * hist.max()]
    bounds = ([0, lo, 1e-4, 0.05, 0], [np.inf, hi, hi - lo, 10., np.inf])

    try:
        p, cov = curve_fit(gaussexp_const, c, hist, p0=p0, sigma=err, absolute_sigma=True, bounds=bounds, maxfev=20000)
    except (RuntimeError, ValueError):
        return out

    perr = np.sqrt(np.diag(cov))
    chi2 = np.sum(((hist - gaussexp_const(c, *p)) / err) ** 2)

    out.update(mu=p[1], mu_err=perr[1], sigma=p[2], sigma_err=perr[2], p=p, perr=perr, range=(lo, hi), binwidth=(hi - lo) / nbins, chi2=chi2, ndf=nbins - len(p))

    return out


def bias_vs_energy(e_reco, e_true, w, bins_true, residual='absolute', model='gaussexp+c', fit_range=None, nbins=60, min_entries=50):
    e_reco, e_true = np.asarray(e_reco, float), np.asarray(e_true, float)
    w = np.broadcast_to(np.asarray(w, float), e_reco.shape)

    ok = np.isfinite(e_reco) & np.isfinite(e_true) & (e_reco >= 0) & (e_true > 0)
    e_reco, e_true, w = e_reco[ok], e_true[ok], w[ok]

    # this will help to choose between bias and frational -- to study scale factor
    v = (e_reco - e_true) / e_true if residual == 'fractional' else (e_reco - e_true)

    nb = len(bins_true) - 1
    idx = np.digitize(e_true, bins_true) - 1

    out = dict(residual=residual, model=model, bins=np.asarray(bins_true, float), centers=0.5 * (np.asarray(bins_true[1:]) + np.asarray(bins_true[:-1])), emean=np.full(nb, np.nan), fits=[], v=v, idx=idx, w=w)

    for k in ("mu", "mu_err", "sigma", "sigma_err", "peak", "peak_err"):
        out[k] = np.full(nb, np.nan)

    for b in range(nb):
        sel = idx == b

        if sel.sum() > 0:
            out["emean"][b] = np.average(e_true[sel], weights=w[sel])

        fr = fit_range[b] if (fit_range is not None and np.ndim(fit_range) == 2) else fit_range
        fit = fit_tail(v[sel], w[sel], model=model, fit_range=fr, nbins=nbins, min_entries=min_entries)

        out["fits"].append(fit)
        out["mu"][b], out["mu_err"][b] = fit["mu"], fit["mu_err"]
        out["sigma"][b], out["sigma_err"][b] = fit["sigma"], fit["sigma_err"]

        E = out["emean"][b]

        if residual == 'fractional':
            out["peak"][b], out["peak_err"][b] = E * (1 + fit["mu"]), E * fit["mu_err"]
        else:
            out["peak"][b], out["peak_err"][b] = E + fit["mu"], fit["mu_err"]

    return out


def fit_slope_through_origin(res, e_range=(0.1, 1.0)):
    x, y, ey = res["emean"], res["peak"], res["peak_err"]

    sel = (res["centers"] >= e_range[0]) & (res["centers"] <= e_range[1]) & np.isfinite(x) & np.isfinite(y) & np.isfinite(ey) & (ey > 0)

    if sel.sum() < 1:
        return np.nan, np.nan, np.nan, np.nan, 0

    wt = 1.0 / ey[sel] ** 2
    slope = np.sum(wt * x[sel] * y[sel]) / np.sum(wt * x[sel] ** 2)
    slope_err = 1.0 / np.sqrt(np.sum(wt * x[sel] ** 2))
    chi2 = np.sum(wt * (y[sel] - slope * x[sel]) ** 2)

    return slope, slope_err, 1.0 / slope, chi2, int(sel.sum() - 1)


def plot_tail_fits(res, ncols=4, panel_size=(3.2, 2.6), show_range=None, nbins_show=80):
    nb = len(res["fits"])
    nrows = int(np.ceil(nb / ncols))
    fig, axes = plt.subplots(nrows, ncols, figsize=(panel_size[0] * ncols, panel_size[1] * nrows), squeeze=False)

    # keeping this part if incase I want to check with fractional instead of bias
    frac = res["residual"] == 'fractional'
    xlabel = r'$(E_\mathrm{reco}-E_\mathrm{true})/E_\mathrm{true}$' if frac else r'$E_\mathrm{reco}-E_\mathrm{true}$ [GeV]'
    per_panel = show_range is None and not frac

    if show_range is None and frac:
        show_range = (-1.0, 1.0)

    for b in range(nb):
        ax = axes.flat[b]
        sel = res["idx"] == b
        fit = res["fits"][b]

        if per_panel:
            if fit["p"] is not None:
                lo_f, hi_f = fit["range"]
                rng_b = (lo_f - 0.05 * (hi_f - lo_f), hi_f + 0.4 * (hi_f - lo_f))
            else:
                vv = res["v"][sel]
                rng_b = (np.nanquantile(vv, 0.01), np.nanquantile(vv, 0.99)) if len(vv) else (-1, 1)
        else:
            rng_b = show_range

        edges = np.linspace(*rng_b, nbins_show + 1)
        bw = edges[1] - edges[0]
        xs = np.linspace(*rng_b, 600)

        ax.hist(res["v"][sel], bins=edges, weights=res["w"][sel], histtype='stepfilled', color='tab:gray', alpha=0.35, label='MC')

        lo_b, hi_b = res["bins"][b], res["bins"][b + 1]

        ax.set_title(rf'$E_\mathrm{{true}}$ $\in$ [{lo_b:.2f}, {hi_b:.2f}] GeV', fontsize=10, pad=3)
        ax.set_xlim(*rng_b)
        ax.set_xlabel(xlabel, fontsize=9)
        ax.tick_params(labelsize=8)
        ax.axvline(0, color='k', lw=0.6)

        if fit["p"] is None:
            ax.text(0.5, 0.5, f'no fit (N = {fit["n"]})', transform=ax.transAxes, ha='center', va='center')
            continue

        p, scale_y = fit["p"], bw / fit["binwidth"]
        lo, hi = fit["range"]

        ax.axvspan(lo, hi, color='tab:blue', alpha=0.07, label='fit range')

        N, mu, sg, k, c = p
        c0 = c * scale_y

        ge = gaussexp(xs, N * scale_y, mu, sg, k)
        tot = ge + c0
        core = N * scale_y * np.exp(-0.5 * ((xs - mu) / sg) ** 2)
        tail = np.where((xs - mu) / sg < -k, ge, np.nan)
        base = np.full_like(xs, c0)
        inr = (xs > lo) & (xs < hi)

        ax.plot(xs, np.where(inr, tot, np.nan), 'r-', lw=1.6, label='total fit')
        ax.plot(xs, np.where(inr, core, np.nan), color='tab:blue', ls='--', lw=1.1, label='Gaussian')
        ax.plot(xs, np.where(inr, tail, np.nan), color='blueviolet', ls='-.', lw=1.1, label='exp. tail')
        ax.plot(xs, np.where(inr, base, np.nan), color='tab:green', ls=':', lw=1.1, label='baseline')

        ax.axvline(mu, color='tab:blue', lw=1.0)
        ax.text(0.97, 0.92, rf'$\mu$ = {mu:.3f} $\pm$ {fit["mu_err"]:.3f}' + '\n' + rf'$\sigma$ = {sg:.3f}', transform=ax.transAxes, ha='right', va='top', fontsize=10)

    for k in range(nb, nrows * ncols):
        axes.flat[k].set_visible(False)

    handles, labels = axes.flat[0].get_legend_handles_labels()
    fig.legend(handles, labels, loc='upper center', ncol=len(labels), fontsize=9, frameon=False)
    fig.tight_layout(rect=(0, 0, 1, 1 - 0.35 / (panel_size[1] * nrows)))

    return fig


# ensure that the slope passes from the origin
def plot_slope_fit(ax, res, e_range=(0.1, 1.0), xlabel='True energy [GeV]'):
    slope, slope_err, scale, chi2, ndf = fit_slope_through_origin(res, e_range)

    sel = (res["centers"] >= e_range[0]) & (res["centers"] <= e_range[1])

    ax.errorbar(res["emean"][sel], res["peak"][sel], yerr=res["peak_err"][sel], fmt='o', color='k', label='fitted peak per bin')

    if np.any(~sel):
        ax.errorbar(res["emean"][~sel], res["peak"][~sel], yerr=res["peak_err"][~sel], fmt='o', mfc='none', color='gray', label='not used')

    xmax = np.nanmax(res["bins"])
    xx = np.linspace(0, xmax, 10)

    ax.plot(xx, xx, 'r--', lw=1, label='reco = true')

    if np.isfinite(slope):
        ax.plot(xx, slope * xx, 'b-', lw=1.5, label=rf'fit: $E_\mathrm{{reco}}$ = ({slope:.3f} $\pm$ {slope_err:.3f}) $E_\mathrm{{true}}$')

    ax.set_xlim(0, xmax)
    ax.set_ylim(0, xmax)
    ax.set_xlabel(xlabel)
    ax.set_ylabel(r'Reco peak position [GeV]')
    ax.set_title(rf'scale = 1/slope = {scale:.3f}', fontsize=11, pad=4)
    #ax.set_title(rf'scale = 1/slope = {scale:.3f}   ($\chi^2$/ndf = {chi2:.1f}/{ndf})', fontsize=11, pad=4)
    ax.legend(fontsize=8, loc='upper left')

    return slope, slope_err, scale