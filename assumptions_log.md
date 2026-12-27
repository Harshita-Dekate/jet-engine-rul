# Assumptions log

## Data download
Downloaded on: 14 December 2026.
Downloaded from:Downloaded from: https://data.nasa.gov/dataset/cmapss-jet-engine-simulated-data

## Checksums (MD5)
RUL_FD001.txt 8f4a8b3d2692b2f7d8e72b344927bf4b
RUL_FD002.txt 4b14b3e25fb98c645f5af6940206b699
RUL_FD003.txt 93d593d8a0ea31bafd047470f3bad1f8
RUL_FD004.txt baab766b7287001b8c0262079fbd846a
test_FD001.txt 62316d1dd70f88a9a43a1e2690765437
test_FD002.txt 9c64d7b4f7520c12e0193df2cfe9e279
test_FD003.txt 602bec683069f2460590f1b32ee77ec9
test_FD004.txt b6ec46dbf47e0d71ffa40189b0a19238
train_FD001.txt 259f340bac32ce6fa8894815600fa757
train_FD002.txt b6eaab2a6b589e5e41d43ca2f99e379b
train_FD003.txt 81298e81977a53aa268ad500ac42b2d7
train_FD004.txt 8b510e2c1460ba87214f58ceb3cd0266

## FD004 engine count
PRD says: 248 train, 249 test
My files have: 249 train, 248 test
What I did: I used the counts found in the files (249 train, 248 test). I did not add or remove any engine.

## RUL cap
I used 125 because when more than 125 cycles remain,the engine behaves normally with stable sensor readings,making it hard to identify the exact RUL,whereas clear degradation only becomes visible when fewer cycles remain. 


