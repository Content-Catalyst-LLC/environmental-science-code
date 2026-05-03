"""
Cumulative Environmental Burden Index

Educational example using synthetic indicators. This is not a validated
environmental justice screening method. It demonstrates transparent index logic.
"""

from dataclasses import dataclass


@dataclass
class CommunityIndicator:
    community_id: str
    air_pollution_percentile: float
    heat_risk_percentile: float
    flood_risk_percentile: float
    social_vulnerability_percentile: float


def cumulative_burden_score(indicator: CommunityIndicator) -> float:
    """Calculate a simple average burden score from percentile indicators."""
    values = [
        indicator.air_pollution_percentile,
        indicator.heat_risk_percentile,
        indicator.flood_risk_percentile,
        indicator.social_vulnerability_percentile,
    ]
    return sum(values) / len(values)


if __name__ == "__main__":
    example = CommunityIndicator(
        community_id="synthetic_community_001",
        air_pollution_percentile=82,
        heat_risk_percentile=76,
        flood_risk_percentile=64,
        social_vulnerability_percentile=88,
    )

    print(f"Cumulative burden score: {cumulative_burden_score(example):.1f}")
