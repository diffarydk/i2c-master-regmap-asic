"""Host-level cold-chain analytics (software reference, not register-mapped).

These functions complement the bit-exact hardware pipeline with floating-point
vaccine cold-chain metrics such as Mean Kinetic Temperature (MKT) and time-in-
range statistics.  They are intended for testbench scoreboarding and for
comparison against host software.

The in-range boundary matches the hardware alarm rule: a sample is "in range"
when ``low_warn_c < temp < high_warn_c`` (strict), i.e. the alarm entry rules
``temp <= low_warn`` and ``temp >= high_warn`` are the complements.
"""

from __future__ import annotations

import math
from typing import Dict, Iterable, List, Optional

# Arrhenius constants commonly used for Mean Kinetic Temperature
DELTA_H_J_PER_MOL = 83144.0     # 83.144 kJ/mol
R_GAS_J_PER_MOL_K = 8.3144      # J/(mol*K)

# Default cold-chain warning thresholds (degC), matching the hardware constants.
DEFAULT_LOW_WARN_C = 2.0
DEFAULT_HIGH_WARN_C = 8.0


def mean_kinetic_temperature(
    samples_c: Iterable[float],
    delta_h: float = DELTA_H_J_PER_MOL,
    gas_constant: float = R_GAS_J_PER_MOL_K,
) -> Optional[float]:
    """Compute MKT (degC) from temperature samples in degrees Celsius.

    MKT = -dH/R / ln( (1/n) * sum(exp(-dH / (R * (T_i + 273.15)))) ) - 273.15
    Returns None for an empty sample list.
    """
    temps = [float(t) for t in samples_c]
    if not temps:
        return None
    mean_exp = 0.0
    for t_c in temps:
        t_k = t_c + 273.15
        if t_k <= 0.0:
            raise ValueError("temperature must be above absolute zero")
        mean_exp += math.exp(-delta_h / (gas_constant * t_k))
    mean_exp /= len(temps)
    t_k_mkt = -delta_h / (gas_constant * math.log(mean_exp))
    return t_k_mkt - 273.15


def compute_metrics(
    samples_c: List[float],
    sample_period_ms: int = 1000,
    low_warn_c: float = DEFAULT_LOW_WARN_C,
    high_warn_c: float = DEFAULT_HIGH_WARN_C,
) -> Dict[str, float]:
    """Summarise a temperature trace for cold-chain reporting.

    "In range" uses the strict rule ``low_warn_c < temp < high_warn_c`` so that
    a sample exactly on a threshold counts as an excursion, matching the
    hardware alarm entry rule (``>=`` high, ``<=`` low).
    """
    n = len(samples_c)
    if n == 0:
        return {
            "samples": 0,
            "min_c": float("nan"),
            "max_c": float("nan"),
            "mean_c": float("nan"),
            "mkt_c": float("nan"),
            "time_in_range_ms": 0,
            "time_below_warn_ms": 0,
            "time_above_warn_ms": 0,
            "excursion_pct": 0.0,
        }
    vals = [float(v) for v in samples_c]
    in_range = sum(1 for v in vals if low_warn_c < v < high_warn_c)
    below = sum(1 for v in vals if v <= low_warn_c)
    above = sum(1 for v in vals if v >= high_warn_c)
    return {
        "samples": n,
        "min_c": min(vals),
        "max_c": max(vals),
        "mean_c": sum(vals) / n,
        "mkt_c": mean_kinetic_temperature(vals),
        "time_in_range_ms": in_range * sample_period_ms,
        "time_below_warn_ms": below * sample_period_ms,
        "time_above_warn_ms": above * sample_period_ms,
        "excursion_pct": (n - in_range) * 100.0 / n,
    }
