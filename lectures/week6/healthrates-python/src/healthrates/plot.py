"""Plot rates."""

import matplotlib.pyplot as plt

from .rates import region_rate


def plot_rates(data):
    """Bar plot of the rate in each region.

    data: a data frame with region, total, and population
    """
    regions = list(data["region"].unique())
    rates = [region_rate(data, r) for r in regions]
    fig, ax = plt.subplots()
    ax.bar(regions, rates)
    ax.set_xlabel("Region")
    ax.set_ylabel("Rate per 100,000")
    return ax
