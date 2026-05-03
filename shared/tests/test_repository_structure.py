from pathlib import Path


def test_core_readme_exists():
    assert Path("README.md").exists()


def test_environmental_schema_exists():
    assert Path("shared/schemas/environmental_observations.sql").exists()


def test_exposure_screening_example_exists():
    assert Path("articles/contaminant-transport-exposure-pathway-screening/python/exposure_pathway_screening.py").exists()
