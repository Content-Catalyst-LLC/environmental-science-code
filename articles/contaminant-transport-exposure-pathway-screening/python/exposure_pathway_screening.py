"""
Contaminant Transport and Exposure-Pathway Screening

Educational workflow using synthetic environmental monitoring data.
This is not a professional risk assessment or regulatory tool. It demonstrates
how concentrations, thresholds, distance, and media can be screened in a
transparent and reproducible way.
"""

from dataclasses import dataclass
from typing import List, Dict


@dataclass
class MonitoringResult:
    sample_id: str
    site_id: str
    environmental_medium: str
    analyte_name: str
    concentration: float
    unit: str
    screening_threshold: float
    distance_from_source_m: float
    receptor_category: str


def classify_exceedance(result: MonitoringResult) -> str:
    """Classify whether a concentration exceeds an educational screening threshold."""
    if result.concentration >= result.screening_threshold:
        return "exceeds_screening_threshold"
    return "below_screening_threshold"


def classify_pathway_priority(result: MonitoringResult) -> str:
    """Classify pathway priority using simple educational rules."""
    exceeds = result.concentration >= result.screening_threshold
    near_source = result.distance_from_source_m <= 500

    if exceeds and near_source:
        return "high_priority_review"
    if exceeds:
        return "moderate_priority_review"
    if near_source:
        return "watch_list"
    return "routine_monitoring"


def screen_results(results: List[MonitoringResult]) -> List[Dict[str, object]]:
    """Run a simple screening workflow on monitoring results."""
    screened = []

    for result in results:
        screened.append(
            {
                "sample_id": result.sample_id,
                "site_id": result.site_id,
                "environmental_medium": result.environmental_medium,
                "analyte_name": result.analyte_name,
                "concentration": result.concentration,
                "unit": result.unit,
                "screening_threshold": result.screening_threshold,
                "distance_from_source_m": result.distance_from_source_m,
                "receptor_category": result.receptor_category,
                "exceedance_class": classify_exceedance(result),
                "pathway_priority": classify_pathway_priority(result),
            }
        )

    return screened


if __name__ == "__main__":
    synthetic_results = [
        MonitoringResult("S001", "site_alpha", "groundwater", "nitrate", 8.2, "mg/L", 10.0, 240, "residential_well"),
        MonitoringResult("S002", "site_alpha", "groundwater", "nitrate", 13.4, "mg/L", 10.0, 380, "residential_well"),
        MonitoringResult("S003", "site_beta", "soil", "lead", 520.0, "mg/kg", 400.0, 1200, "urban_garden"),
    ]

    for row in screen_results(synthetic_results):
        print(row)
