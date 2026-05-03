-- Environmental Science observation metadata schema.
-- Designed for station data, sample tracking, contaminant records, and reproducible workflows.

CREATE TABLE IF NOT EXISTS monitoring_station (
    station_id TEXT PRIMARY KEY,
    station_name TEXT NOT NULL,
    station_type TEXT,
    latitude_decimal REAL,
    longitude_decimal REAL,
    coordinate_reference_system TEXT DEFAULT 'EPSG:4326',
    region TEXT,
    environmental_medium TEXT,
    active_start_date TEXT,
    active_end_date TEXT
);

CREATE TABLE IF NOT EXISTS environmental_sample (
    sample_id TEXT PRIMARY KEY,
    station_id TEXT,
    collected_at_utc TEXT NOT NULL,
    environmental_medium TEXT NOT NULL,
    sample_method TEXT,
    depth_m REAL,
    source_file TEXT,
    quality_flag TEXT DEFAULT 'unchecked',
    FOREIGN KEY (station_id) REFERENCES monitoring_station(station_id)
);

CREATE TABLE IF NOT EXISTS contaminant_measurement (
    measurement_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sample_id TEXT NOT NULL,
    analyte_name TEXT NOT NULL,
    measured_value REAL,
    unit TEXT NOT NULL,
    detection_limit REAL,
    threshold_value REAL,
    threshold_basis TEXT,
    censored_flag TEXT DEFAULT 'not_censored',
    created_at_utc TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sample_id) REFERENCES environmental_sample(sample_id)
);

CREATE TABLE IF NOT EXISTS processing_record (
    processing_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sample_id TEXT,
    workflow_name TEXT NOT NULL,
    workflow_version TEXT,
    script_path TEXT,
    processing_notes TEXT,
    processed_at_utc TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sample_id) REFERENCES environmental_sample(sample_id)
);
