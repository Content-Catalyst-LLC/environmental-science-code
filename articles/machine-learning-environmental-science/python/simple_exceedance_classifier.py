"""
Simple Environmental Exceedance Classifier

Educational example using transparent rules rather than opaque machine learning.
Useful as a bridge into responsible ML discussions.
"""

from dataclasses import dataclass


@dataclass
class EnvironmentalRecord:
    station_id: str
    measured_value: float
    threshold_value: float
    recent_rainfall_mm: float
    vulnerable_receptor_nearby: bool


def classify_review_priority(record: EnvironmentalRecord) -> str:
    """Classify review priority using simple transparent screening rules."""
    exceeds = record.measured_value >= record.threshold_value

    if exceeds and record.vulnerable_receptor_nearby:
        return "urgent_review"
    if exceeds:
        return "elevated_review"
    if record.recent_rainfall_mm > 50 and record.vulnerable_receptor_nearby:
        return "watch_list"
    return "routine_review"


if __name__ == "__main__":
    record = EnvironmentalRecord(
        station_id="SYNTH_WATER_001",
        measured_value=12.1,
        threshold_value=10.0,
        recent_rainfall_mm=42.0,
        vulnerable_receptor_nearby=True
    )

    print(classify_review_priority(record))
