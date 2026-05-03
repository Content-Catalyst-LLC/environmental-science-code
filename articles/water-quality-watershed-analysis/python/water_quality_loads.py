"""
Water Quality Load Calculation

Educational example showing how concentration and flow can be combined to
estimate a simple contaminant or nutrient load.
"""

from dataclasses import dataclass


@dataclass
class WaterQualityObservation:
    station_id: str
    concentration_mg_l: float
    flow_m3_s: float


def estimate_daily_load_kg(observation: WaterQualityObservation) -> float:
    """
    Estimate daily load in kilograms per day.

    mg/L is equivalent to g/m^3.
    flow_m3_s * concentration_g_m3 gives g/s.
    Convert g/s to kg/day.
    """
    grams_per_second = observation.concentration_mg_l * observation.flow_m3_s
    kilograms_per_day = grams_per_second * 86_400 / 1_000
    return kilograms_per_day


if __name__ == "__main__":
    observation = WaterQualityObservation(
        station_id="synthetic_watershed_001",
        concentration_mg_l=2.4,
        flow_m3_s=15.0
    )

    print(f"Estimated daily load: {estimate_daily_load_kg(observation):.2f} kg/day")
