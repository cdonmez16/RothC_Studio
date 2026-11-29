# RothC Studio v0.3 — Spatial Soil Carbon Workbench

## Update GitHub Pages
Replace all five files in the existing repository root. No build step. Use HTTPS and a modern browser with internet access for WebR, Chart.js, SheetJS and Leaflet. Refresh after deployment.

## Connected lifecycle
1. In section 07 click **Load complete teaching example**; wait for any automatic historical run to finish, then click **Run connected stages**. The synthetic example is not a real location.
2. For research inputs use section 02 for historical drivers and observed SOC, then section 07 to upload separate spin-up and projection files. Spin-up and future files use the template headers (or recognized aliases), not the manual column mapper. Set the legacy spin parameter to zero. Spin-up repeats a full calendar-year cycle; future files must start the month immediately after the historical file ends. Dates in the spin-up plot are cycle-relative synthetic years.
3. The connected workflow carries all five pools and the final moisture deficit across stages. An optional coarse grid search fits plant input multiplier to observations up to the cutoff year; later observations are held out. Spin-up uses the original multiplier. Fixed rates and soil parameters are shared. The cycle convergence check uses maximum pool change between the last two cycle endpoints; 0.01 Mg C/ha is an illustrative threshold, not a universal criterion. Rerun after changing data or parameters; completed outputs are snapshots.
4. Export lifecycle JSON with code, inputs, parameters, observations and all results. The previous single-stage controls and plots remain available and separate.

## Spatial Intelligence Lab
- Enter coordinates, select a location on the map, or search a place name (Nominatim). Filename/first-row coordinate suggestion is not verification. Confirm location to save the most recent lifecycle (if present) or single-stage results to that site. Use unique site IDs. Mapping a synthetic run does not make it geographically valid.
- Batch CSV/XLSX: one row per site per month; required site_id, lat, lon, clay, depth and all nine driver columns. Optional initialDPM/RPM/BIO/HUM/IOM (exact names initialDPM etc.). Each site runs independently with shared rates, optionally overridden pools, and the legacy single-stage spin setting. Limit 100 sites per batch. For zone maps upload WGS84 GeoJSON Polygon/MultiPolygon features with matching properties.site_id. Only zones with actual simulations are colored; no interpolation.
- Select scenario, month and stock/change; change is relative to each run's initial stock (historical or projection start as applicable). Click mapped features for curves. GeoJSON exports selected map snapshot. Satellite basemap is contextual imagery, not a scientific covariate.
- Data discovery queries NASA POWER monthly temperature and daily-mean precipitation for 2001–2020, plus up to ten Sentinel-2 L2A scene metadata records for 2025 using Earth Search. These fixed windows are examples. Requests send confirmed coordinates to public services. External service availability/CORS may prevent access. Export retrieved records separately; precipitation is not monthly total and other required drivers are missing. SoilGrids, WorldCover and MODIS are linked catalogs, not automatically downloaded layers.

## Validation and limitations
Independent classic five-pool R implementation inherited from v0.2, not numerically benchmarked against official RothC. Connected workflow and batch require built-in engine. No automatic NDVI calculation, raster processing, pixel modelling, GeoTIFF export, ML calibration or general-purpose custom R adaptation. JavaScript syntax and package checked locally; full WebR/browser execution and remote APIs not tested in this environment. No claim of scientific validation. Use internal audit and compare against official reference under matched inputs, initialisation and rates before research use.

## Previous version documentation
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

## v0.2
All inputs and parameters have expandable help. Missing and duplicate mappings are rejected. Possible output files are flagged. Internal audit checks monthly mass balance, pool sums, positivity, inert pool and repeatability; official reference benchmarking remains outstanding. Existing engine unchanged.
