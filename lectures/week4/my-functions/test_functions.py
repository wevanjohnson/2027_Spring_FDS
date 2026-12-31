# Run in the terminal with: pytest
import pandas as pd
import pytest
from functions import rate_per, region_rate


def test_rate_per_known_answers():
    assert rate_per(5, 100000) == 5
    assert rate_per(1, 200, per=100) == 0.5
    assert rate_per(0, 1000) == 0


def test_rate_per_stops_when_population_is_zero():
    with pytest.raises(ValueError, match="above 0"):
        rate_per(5, 0)


def test_region_rate_adds_up_the_region_first():
    d = pd.DataFrame({"region": ["A", "A", "B"], "total": [1, 7, 7],
                      "population": [100000, 300000, 100000]})
    assert region_rate(d, "A") == pytest.approx(2)
    with pytest.raises(ValueError, match="No region"):
        region_rate(d, "C")
