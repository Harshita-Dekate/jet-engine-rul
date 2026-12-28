# Data dictionary

| Column | Meaning | Unit | Status |
|---|---|---|---|
| engine_id | Unique ID of engine(subset_split_unit) | none | added |
| time_in_cycles |Operational cycle or time step | flights | kept |
| sensor_1 | Fan inlet temperature | °R | removed (flat) |
| sensor_2 | LPC outlet temperature | °R | kept |
| sensor_3 | HPC outlet temperature | °R | kept |
| sensor_4 | LPT outlet temperature | °R | kept |
| sensor_5 | Fan inlet pressure | psia | removed (flat) |
| sensor_6 | Bypass duct pressure | psia | removed in FD001/FD002, kept in FD003/FD004 |
| sensor_7 | HPC outlet pressure | psia | kept |
| sensor_8 | Physical fan speed | rpm | kept |
| sensor_9 | Physical core speed | rpm | kept |
| sensor_10 | Engine pressure ratio | none | removed (flat) |
| sensor_11 | HPC outlet static pressure | psia | kept |
| sensor_12 | Fuel flow to Ps30 ratio | pps/psi | kept |
| sensor_13 | Corrected fan speed | rpm | kept |
| sensor_14 | Corrected core speed | rpm | kept |
| sensor_15 | Bypass ratio | none | kept |
| sensor_16 | Burner fuel-air ratio | none | removed (flat) |
| sensor_17 | Bleed enthalpy | none | kept |
| sensor_18 | Demanded fan speed | rpm | removed (flat) |
| sensor_19 | Demanded corrected fan speed | rpm | removed (flat) |
| sensor_20 | HPT coolant bleed | lbm/s | kept |
| sensor_21 | LPT coolant bleed | lbm/s | kept |
| op_setting_1 | Altitude | - | kept |
| op_setting_2 | Mach number | - | kept |
| op_setting_3 | Throttle resolver angle | - | removed in FD001/FD003 (constant), kept in FD002/FD004 |
| rul | Flights left before failure | flights | added |
| rul_capped | RUL limited to a maximum of 125 | flights | added |
| health_state | Critical, Warning or Healthy based on flights left | none | added |
| op_condition | Group number based on the operating settings | none | added |
| subset | FD001 to FD004 | none | added |
| split | Train or test data | none | added |
| *_norm | Sensor scaled within its operating condition (FD002, FD004) | none | added |
| *_smooth | Average of the last 5 flights, past values only | same as sensor, none for _norm | added |