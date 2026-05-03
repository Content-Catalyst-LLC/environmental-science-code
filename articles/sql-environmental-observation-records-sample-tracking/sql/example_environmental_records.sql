-- Example environmental monitoring records for educational workflows.

INSERT INTO monitoring_station (
    station_id,
    station_name,
    station_type,
    latitude_decimal,
    longitude_decimal,
    coordinate_reference_system,
    region,
    environmental_medium,
    active_start_date
) VALUES
('SYNTH_AIR_001', 'Synthetic Air Monitoring Station 001', 'air_quality', 41.8819, -87.6278, 'EPSG:4326', 'Midwest', 'air', '2016-01-01'),
('SYNTH_WATER_001', 'Synthetic Watershed Station 001', 'water_quality', 41.7500, -87.9000, 'EPSG:4326', 'Midwest', 'surface_water', '2016-01-01');

INSERT INTO environmental_sample (
    sample_id,
    station_id,
    collected_at_utc,
    environmental_medium,
    sample_method,
    source_file,
    quality_flag
) VALUES
('SAMPLE_001', 'SYNTH_WATER_001', '2026-04-01T12:00:00Z', 'surface_water', 'grab_sample', 'synthetic_water_quality.csv', 'synthetic'),
('SAMPLE_002', 'SYNTH_AIR_001', '2026-04-01T00:00:00Z', 'air', 'continuous_monitor', 'synthetic_air_quality.csv', 'synthetic');

INSERT INTO contaminant_measurement (
    sample_id,
    analyte_name,
    measured_value,
    unit,
    detection_limit,
    threshold_value,
    threshold_basis,
    censored_flag
) VALUES
('SAMPLE_001', 'nitrate', 8.2, 'mg/L', 0.1, 10.0, 'educational_screening_threshold', 'not_censored'),
('SAMPLE_002', 'pm25', 11.4, 'ug/m3', 0.5, 9.0, 'educational_reference_threshold', 'not_censored');
