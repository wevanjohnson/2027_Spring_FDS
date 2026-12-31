"""Calculate rates."""


def rate_per(count, population, per=100000):
    """Rate per 100,000 people.

    count: number of events, such as cases or deaths
    population: number of people, above 0
    per: the rate is per this many people

    >>> rate_per(5, 250000)
    2.0
    """
    if population <= 0:
        raise ValueError("population must be above 0")
    return count / population * per


def region_rate(data, name):
    """Overall events per 100,000 people in one region.

    data: a data frame with region, total, and population
    name: the region, for example "South"
    """
    d = _keep_region(data, name)
    return float(rate_per(d["total"].sum(), d["population"].sum()))


def _keep_region(data, name):
    d = data[data["region"] == name]
    if len(d) == 0:
        raise ValueError(f"No region named {name}")
    return d
