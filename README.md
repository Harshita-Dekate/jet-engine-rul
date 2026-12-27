# Jet Engine Remaining Useful Life (RUL) Prediction

## 1. Problem
...
<!-- Why is it useful to know when an engine will fail? -->

## 2. Data
NASA C-MAPSS. Each row is one engine on one flight:
engine number, flight number, 3 settings, 21 sensors.

| Subset | Train engines | Test engines | Conditions | Faults |
|---|---|---|---|---|
| FD001 | 100 | 100 | 1 | HPC |
| FD002 | 260 | 259 | 6 | HPC |
| FD003 | 100 | 100 | 1 | HPC, Fan |
| FD004 | 249 | 248 | 6 | HPC, Fan |

Downloaded on: ...
Link: https://data.nasa.gov/dataset/cmapss-jet-engine-simulated-data

## 3. Method
### Data checks
...
<!-- Missing values? Flight numbers? -->
### Removed columns
...
### RUL and the cap of 125
...
### Health states
| State | Flights left |
|---|---|
| Critical | under 30 |
| Warning | 30 to 75 |
| Healthy | over 75 |
### Smoothing
...
<!-- Window size, why, and why only past values -->

## 4. Findings
...
<!-- Strongest sensors, rise or fall, FD001 vs FD003 -->
![Smoothing](w1_smoothing.png)

## 5. Files
| File | What it is |
|---|---|
| 01_ingest_clean.ipynb | ... |
| sensor_selection.md | ... |
| telemetry_clean.parquet | ... |
| telemetry_test_clean.parquet | ... |
| telemetry_FD003_clean.parquet | ... |
| telemetry_FD003_test_clean.parquet | ... |

## 6. How to run
1. Install Python 3.11
2. pip install pandas numpy matplotlib pyarrow
3. Keep the data files beside the notebook
4. Open the notebook and click Run All

## 7. Status
Done: ...
Pending: FD002 and FD004, EDA, database, SQL, model, dashboard, reports

## 8. Tools and References
Python, pandas, matplotlib, VS Code.
AI use: Claude, for explanations, debugging and much of the notebook code.


## FD003 sensor trends