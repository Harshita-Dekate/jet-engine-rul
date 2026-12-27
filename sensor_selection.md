# Sensor selection

## Flat sensors removed (std below 0.01)
FD001, FD002: 1, 5, 6, 10, 16, 18, 19
FD003, FD004: 1, 5, 10, 16, 18, 19

## Why this threshold

I choose 0.01 because it sits cleanly in the gap in my std table `std` table—flat sensors stayed below it (up to `0.007` for `sensor_10` in FD004), while the next smallest was `0.018` (`sensor_6` in FD003). Sensors that barely move tell us very little about engine degradation, and `0.01` surfaced the same typical flat sensors in FD001 called out in the PRD. Keep in mind that `std` depends on sensor units, so `0.01` is a working threshold for this setup rather than a universal rule.

## Strongest sensors (FD001 and FD003)
In both FD001 and FD003, sensor_11 (HPC static pressure) and sensor_4 (turbine outlet temperature) show the strongest negative correlations with remaining useful life, meaning their values consistently rise as the engine approaches failure. While these top two degradation indicators remain identical across both subsets, the third strongest factor differs: sensor_12 (fuel flow ratio) ranks third in FD001 (+0.67), whereas sensor_13 (corrected fan speed) narrowly takes that spot in FD003 (-0.66). Notably, sensor_12 becomes weak and changes sign (-0.33) in FD003, likely because the introduction of a second fault mode alters how fuel flow behaves under failure conditions.

## FD003 sensor trends
In the first 10 engines, sensor_12 and sensor_15 split into two groups.
So the correlation looked weak, and I decided to keep these sensors.

## Smoothing window
Window 20 was smoother, but near failure it was slower than window 5.