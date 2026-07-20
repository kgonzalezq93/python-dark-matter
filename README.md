# Majorana Dark Matter — analysis notebooks

Jupyter notebooks for branching ratios, relic density, direct detection and
gamma-line observables of a Majorana dark-matter model.

## Running the notebooks

The notebooks have no machine-specific paths: every data file is referenced by
its path **inside this repository** and located at run time by a small
`repo_file()` helper defined near the top of each notebook. The helper searches
the current working directory and its parents, so the notebooks work wherever
the repository is cloned and regardless of which folder Jupyter / JupyterLab /
VS Code was started from — as long as the notebook is run from somewhere inside
the repository folder.

Requirements: `numpy`, `scipy`, `matplotlib`, `pandas` (Python ≥ 3.8) — see
`requirements.txt`. Plot labels use `text.usetex`, so a LaTeX installation
(with `dvipng` / `cm-super` on Linux) is needed to reproduce the figures.

## Layout

| Folder | Contents |
|---|---|
| repository root | Main notebooks + combined scan data (`Majorana_to_AllgB*.dat`, `MajoranaDMallg*.csv`, …) |
| `BrhBsth0001/`, `BrhBsth001/` | Br(h_B → X) scan files for sin θ = 0.001 and 0.01, with their notebooks |
| `BrSigmavzL5TeV/`, `BrSigmavzL15TeV/`, `BrSigmavzL25TeV/` | Br(⟨σv⟩) channel files for M_Z' = 5, 15, 25 TeV |
| `GammaLines/` | Gamma-line spectra, experimental bounds (Fermi-LAT, HESS, CTA, LZ) and related notebooks |
| `outputs/` | Rendered figures from every notebook (PNG + vector PDF) with a brief explanation of each — see [`outputs/README.md`](outputs/README.md) |

Figures (`plt.savefig(...)`) are written to the folder the notebook is run
from. Pre-rendered copies of all current figures, with explanations, are
collected in [`outputs/`](outputs/README.md).

## Missing scan data

Some notebooks reference scan files that are **not currently in the
repository** (they were produced in earlier runs and no longer exist on the
original machine). Those notebooks still run cleanly end-to-end: the loading
cell prints a clear `MISSING SCAN DATA` notice naming the expected location,
and the cells that depend on those files (including their figures) are skipped
automatically — no error is raised. To restore the skipped figures, regenerate
the scan and place the file at the stated path, then re-run the notebook:

* Repository root — per-channel Majorana/Dirac scans:
  `Majorana_to_{ee,nunu,qq,NN,JJ,H1H2,H1J,ZJ,ZLH1,zBhB,zBzB,zLzL,hBhB}.dat`,
  `Majorana_to_ee_gl3.dat`, `Majoranagl2.dat`,
  `Dirac_to_{ee_gl3,nunu_gl3,H1J,ZLH1}.dat`, `Diracgl{1,2,3}.dat`
* `GammaLines/` — `spectrumgg_gB{1,25}_xi{001,005,15}.dat`,
  `sigmaSIgB{1,25}_stheta{001,0001}.dat`, `sigmatogammasgB{1,25}.dat`,
  `sigmavtoqqgammagB{1,25}.dat`, `sigmatimesvHiHj{1..4}.dat`,
  `sigmatimesvJJ{1..4}.dat`, `sigmavHiHjvsx{1..4}.dat`, `sigmavJJvsx{1..4}.dat`,
  `sigmavJJ{1..4}.dat`, `CTA_unbinned_{Einasto,isothermal}.csv`

(If some of these were simply renamed — e.g. `sigmavHiHjvsmchi1.dat` exists —
update the notebook reference or restore the old name.)

## File names (GitHub-safe)

All file and folder names are plain ASCII so the repository transfers cleanly
across git, GitHub, zips and operating systems. Three renames were applied:

* `Gamma Lines/` → `GammaLines/` (space removed)
* `BrSigmavzL{5,15,25}TeV/Brνν.dat` (Greek letters, corrupted to `Br╬╜╬╜.dat`
  by an earlier zip transfer) → `Brnunu.dat`
* `GammaLines/LZCombined(2024).csv` → `GammaLines/LZCombined2024.csv`

All notebook references were updated accordingly.
