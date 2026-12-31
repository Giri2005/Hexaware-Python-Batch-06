"""
Set 2: Utility Billing Calculator
Computes tiered electricity charges, category fixed charges, late surcharges,
and online rebates with formatted statement reporting.
"""


def compute_slab_charge(units: float) -> float:
    # 4 slabs: 0-100 @ 3.0, 101-200 @ 5.0, 201-400 @ 7.5, >400 @ 10.0
    if units <= 100.0:
        return units * 3.0
    elif units <= 200.0:
        return (100.0 * 3.0) + ((units - 100.0) * 5.0)
    elif units <= 400.0:
        return (100.0 * 3.0) + (100.0 * 5.0) + ((units - 200.0) * 7.5)
    else:
        return (100.0 * 3.0) + (100.0 * 5.0) + (200.0 * 7.5) + ((units - 400.0) * 10.0)


def get_fixed_charge(category: str) -> float:
    match category.strip().lower():
        case "domestic":
            return 50.0
        case "commercial":
            return 200.0
        case "industrial":
            return 500.0
        case _:
            raise ValueError(f"Unsupported consumer category '{category}'. Choose domestic, commercial, or industrial.")


def generate_bill(units: float, category: str, late_payment: bool, online_payment: bool) -> float:
    if units < 0:
        raise ValueError("Meter reading cannot be negative.")

    energy_cost: float = compute_slab_charge(units)
    fixed_cost: float = get_fixed_charge(category)
    base_total: float = energy_cost + fixed_cost

    # Operator precedence note:
    # In `base_total + base_total * 0.05 * late_payment - base_total * 0.02 * (online_payment and not late_payment)`,
    # `not` evaluates first, then `and`, then multiplication `*` (left-to-right), and finally `+` and `-`.
    # Parentheses around `(online_payment and not late_payment)` ensure the boolean eligibility resolves
    # before multiplying against the 2% rebate factor.
    surcharge: float = base_total * 0.05 * late_payment
    rebate: float = base_total * 0.02 * (online_payment and not late_payment)
    net_payable: float = base_total + surcharge - rebate

    print(f"\n{'--- Electricity Bill Summary ---':^36}")
    print(f"{'Consumer Type':<18}: {category.strip().capitalize():>14}")
    print(f"{'Units Consumed':<18}: {units:>10.2f} kWh")
    print(f"{'Energy Charges':<18}: Rs.{energy_cost:>11.2f}")
    print(f"{'Fixed Charges':<18}: Rs.{fixed_cost:>11.2f}")
    print(f"{'Late Surcharge':<18}: +Rs.{surcharge:>10.2f}")
    print(f"{'Online Rebate':<18}: -Rs.{rebate:>10.2f}")
    print(f"{'-' * 36}")
    print(f"{'Total Payable':<18}: Rs.{net_payable:>11.2f}")
    print(f"{'-' * 36}")
    return net_payable


def print_annual_statement() -> None:
    months: list[str] = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
    # Includes boundary readings (100, 101, 200, 201, 400, 401) across the year
    readings: list[float] = [95.0, 100.0, 101.0, 160.0, 200.0, 201.0, 320.0, 400.0, 401.0, 460.0, 185.0, 110.0]

    print(f"\n=== 12-Month Consumption Statement (Domestic | On-Time Online) ===")
    print(f"{'Month':<8} | {'Units (kWh)':>12} | {'Slab Charge':>13} | {'Net Bill (with Fixed & 2% Rebate)':>33}")
    print(f"{'-' * 74}")

    for idx in range(12):
        u: float = readings[idx]
        slab_amt: float = compute_slab_charge(u)
        gross: float = slab_amt + 50.0
        final_amt: float = gross - gross * 0.02
        print(f"{months[idx]:<8} | {u:>12.2f} | Rs.{slab_amt:>10.2f} | Rs.{final_amt:>30.2f}")


def run_interactive_counter() -> None:
    print(f"\n=== Interactive Billing Counter (type 'q' at units prompt to exit) ===")
    while True:
        user_entry: str = input("\nEnter meter units (or 'q' to quit): ").strip()
        if user_entry.lower() == "q":
            print("Billing session closed.")
            break

        try:
            units: float = float(user_entry)
            category: str = input("Consumer category (domestic / commercial / industrial): ")
            is_late: bool = input("Is payment past due date? (y/n): ").strip().lower() == "y"
            is_online: bool = input("Paying via online portal? (y/n): ").strip().lower() == "y"
            generate_bill(units, category, is_late, is_online)
        except ValueError as err:
            print(f"[Input Error] {err}. Please try again.")


if __name__ == "__main__":
    print_annual_statement()
    run_interactive_counter()
