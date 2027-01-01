# Model evaluation

## Results (test set)
| Metric | FD001 | FD003 |
|---|---|---|
| RMSE | 17.69 | 20.0 |
| MAE | 12.78 | 14.66 |
| R2 | 0.819 | 0.767 |
| NASA score | 601.7 | 1530.6 |
| Over-estimated by >20 | 12% | 17% |

## Targets missed
In FD003, over-estimation was 17%, but the target was 15% or less.
The improvement over Ridge was about 11%, but the target was 20%.
## Error analysis
For FD001 engines with less than 30 cycles left, the average error was 8.6 cycles.
The model usually predicted more RUL than the true value for these engines, which is risky because the repair may be late and the engine may fail.
## Limitations
The data is simulated data, so the model is not tested on real engines.
The model depends mostly on time_in_cycles, so it may not work well after an engine is repaired.