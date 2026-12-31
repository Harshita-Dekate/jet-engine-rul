PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS predictions;
DROP TABLE IF EXISTS telemetry;
DROP TABLE IF EXISTS sensor_metadata;
DROP TABLE IF EXISTS engines;

CREATE TABLE engines (
    engine_id   TEXT PRIMARY KEY,
    subset      TEXT NOT NULL CHECK (subset IN ('FD001','FD002','FD003','FD004')),
    split       TEXT NOT NULL CHECK (split IN ('train','test')),
    unit_number INTEGER NOT NULL CHECK (unit_number > 0),
    max_cycle   INTEGER NOT NULL CHECK (max_cycle > 0)
);

CREATE TABLE telemetry (
    engine_id      TEXT NOT NULL,
    time_in_cycles INTEGER NOT NULL CHECK (time_in_cycles > 0),
    rul            INTEGER NOT NULL CHECK (rul >= 0),
    rul_capped     INTEGER NOT NULL CHECK (rul_capped BETWEEN 0 AND 125),
    unit_number INTEGER,
    op_setting_1 REAL,
    op_setting_2 REAL,
    sensor_2 REAL,
    sensor_3 REAL,
    sensor_4 REAL,
    sensor_7 REAL,
    sensor_8 REAL,
    sensor_9 REAL,
    sensor_11 REAL,
    sensor_12 REAL,
    sensor_13 REAL,
    sensor_14 REAL,
    sensor_15 REAL,
    sensor_17 INTEGER,
    sensor_20 REAL,
    sensor_21 REAL,
    health_state TEXT,
    sensor_2_smooth REAL,
    sensor_3_smooth REAL,
    sensor_4_smooth REAL,
    sensor_7_smooth REAL,
    sensor_8_smooth REAL,
    sensor_9_smooth REAL,
    sensor_11_smooth REAL,
    sensor_12_smooth REAL,
    sensor_13_smooth REAL,
    sensor_14_smooth REAL,
    sensor_15_smooth REAL,
    sensor_17_smooth REAL,
    sensor_20_smooth REAL,
    sensor_21_smooth REAL,
    subset TEXT,
    split TEXT,
    true_rul REAL,
    op_setting_3 REAL,
    op_condition REAL,
    sensor_2_norm REAL,
    sensor_3_norm REAL,
    sensor_4_norm REAL,
    sensor_7_norm REAL,
    sensor_8_norm REAL,
    sensor_9_norm REAL,
    sensor_11_norm REAL,
    sensor_12_norm REAL,
    sensor_13_norm REAL,
    sensor_14_norm REAL,
    sensor_15_norm REAL,
    sensor_17_norm REAL,
    sensor_20_norm REAL,
    sensor_21_norm REAL,
    sensor_2_norm_smooth REAL,
    sensor_3_norm_smooth REAL,
    sensor_4_norm_smooth REAL,
    sensor_7_norm_smooth REAL,
    sensor_8_norm_smooth REAL,
    sensor_9_norm_smooth REAL,
    sensor_11_norm_smooth REAL,
    sensor_12_norm_smooth REAL,
    sensor_13_norm_smooth REAL,
    sensor_14_norm_smooth REAL,
    sensor_15_norm_smooth REAL,
    sensor_17_norm_smooth REAL,
    sensor_20_norm_smooth REAL,
    sensor_21_norm_smooth REAL,
    sensor_6 REAL,
    sensor_6_smooth REAL,
    sensor_6_norm REAL,
    sensor_6_norm_smooth REAL,
    PRIMARY KEY (engine_id, time_in_cycles),
    FOREIGN KEY (engine_id) REFERENCES engines (engine_id)
);

CREATE TABLE sensor_metadata (
    sensor_id   TEXT PRIMARY KEY,
    symbol      TEXT NOT NULL,
    description TEXT,
    unit        TEXT,
    component   TEXT,
    retained    INTEGER NOT NULL CHECK (retained IN (0,1)),
    drop_reason TEXT
);

CREATE TABLE predictions (
    engine_id      TEXT NOT NULL,
    time_in_cycles INTEGER NOT NULL,
    predicted_rul  REAL NOT NULL,
    model_version  TEXT NOT NULL,
    health_state_pred TEXT,
    PRIMARY KEY (engine_id, time_in_cycles, model_version),
    FOREIGN KEY (engine_id) REFERENCES engines (engine_id)
);
