WEAK_THRESHOLD = 15
OVEREXPRESS_THRESHOLD = 38
IDEAL_BALANCE = 25


def build_element_distribution(elements):
    """
    Converts:
    [{element: Fire, percent: 40}, ...]
    into:
    {Fire: 40, Earth: 35, ...}
    """
    return {
        e["element"]: e["percent"]
        for e in elements
    }


def get_weak_elements(distribution):
    return [
        element
        for element, percent in distribution.items()
        if percent <= WEAK_THRESHOLD
    ]


def get_overexpressed_elements(distribution):
    return [
        element
        for element, percent in distribution.items()
        if percent >= OVEREXPRESS_THRESHOLD
    ]


def calculate_element_gap(distribution):
    """
    Difference from ideal elemental balance (25%)
    """
    return {
        element: percent - IDEAL_BALANCE
        for element, percent in distribution.items()
    }


def determine_balance_focus(weak_elements, overexpressed_elements):
    if weak_elements and overexpressed_elements:
        return "Rebalance"
    if weak_elements:
        return "Strengthen"
    if overexpressed_elements:
        return "Soften"
    return "Maintain"
