# RothC Studio v0.1
Browser R workbench prototype for education. Deploy all files in this folder to a GitHub Pages repository (Settings > Pages > Deploy from branch > main / root). Open the published HTTPS URL. Local use: `python3 -m http.server 8000` from this folder, then http://localhost:8000. Do not double-click index.html. Internet access required for pinned WebR, Chart.js and XLSX CDN files.

## Quick start
1. Wait for R engine ready; synthetic example runs automatically.
2. Load a monthly CSV/TSV/whitespace table, Excel first sheet, or JSON array of records. Confirm mapping and units; apply. The parser does not accept arbitrary files or official multi-section .dat files without preprocessing.
3. Set initial stocks, soil properties and rates. Spin-up repeats first calendar year; it is optional, not a reconstruction of actual history. Check resulting stock and convergence independently.
4. Upload observations (year,month,soc in Mg C/ha), save a baseline, adjust sliders or fit plant carbon multiplier. Fitting is a bounded grid search, not ML. Sensitivity is local one-at-a-time, not global.
5. Export monthly results, input, project JSON, R source and SOC PNG. Project JSON is an archive, not yet a re-import format.

## Monthly inputs
Required columns: year, month, temp (°C monthly mean), rain (mm monthly total), evap (mm monthly open-pan evaporation), plant (Mg C/ha/month), manure (Mg C/ha/month), cover (0 bare,1 covered), ratio (plant DPM/RPM). No silent filling, aggregation or unit conversion. Map alternative column names manually. Measured soil properties and initial pool stocks are entered separately.

## Custom R engine contract
Upload a trusted .R file defining `studio_run(inputs, params)`. The inputs data frame has the nine columns above; params is a named list (see engine.R and UI). Return a monthly data frame with year, month, DPM, RPM, BIO, HUM, IOM, SOC, CO2, tempMod, moistMod, coverMod, deficit, initial (post-spin-up total stock repeated for each row). Do not use arbitrary scripts without adapting them. Original R plotting capture and package installation are not yet provided. Browser code is executed locally but is not a hardened untrusted-code sandbox; only execute trusted code.

## Scientific status
The bundled R engine is an independent classic RothC-style stock implementation, not a copy or validated equivalent of the official Rothamsted R release. It uses standard five pools, monthly rate modifiers and conventional manure allocation; no radiocarbon, alternative moisture options or newer amendment allocation options. It must be benchmarked against an official release before scientific use. Synthetic data and observations are illustrative. No R runtime/browser integration testing was possible in the build environment; JavaScript syntax checked only. AI interpretation is currently deterministic rule-based diagnostics; no LLM or ML calibration included. No claim of scientific validation or official affiliation.

Reference: https://github.com/Rothamsted-Models/RothC_R and https://www.rothamsted.ac.uk/rothamsted-carbon-model-rothc
