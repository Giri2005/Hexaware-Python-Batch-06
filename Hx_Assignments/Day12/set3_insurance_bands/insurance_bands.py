"""
Set 3: Insurance Premium Bands
Classifies applicants by BMI (nested if), determines base rates via guarded
match/case, documents operator precedence, and validates batch applicants.
"""

from typing import Any


def evaluate_bmi(weight_kg: float, height_m: float) -> tuple[float, str, float]:
    bmi: float = weight_kg / (height_m ** 2)
    band: str = ""
    loading: float = 0.0

    # Nested if statements for BMI classification and risk loading
    if bmi < 25.0:
        if bmi < 18.5:
            band = "Underweight"
            loading = 0.10
        else:
            band = "Normal"
            loading = 0.00
    else:
        if bmi < 30.0:
            band = "Overweight"
            loading = 0.15
        else:
            band = "Obese"
            loading = 0.30

    return bmi, band, loading


def lookup_base_premium(age: int, term_years: int) -> float:
    # match/case with guard clauses (case pattern if condition)
    match (age, term_years):
        case (a, t) if 18 <= a <= 35 and t <= 15:
            return 5000.0
        case (a, t) if 18 <= a <= 35 and t > 15:
            return 6500.0
        case (a, t) if 36 <= a <= 55 and t <= 15:
            return 8500.0
        case (a, t) if 36 <= a <= 55 and t > 15:
            return 10500.0
        case (a, _) if 56 <= a <= 65:
            return 14000.0
        case _:
            return -1.0  # Outside insurable age range (18-65)


def process_policy_batch(records: list[dict[str, Any]], strict_mode: bool = True) -> None:
    header: str = f"{'Applicant':<10} | {'Age':>3} | {'BMI':>5} | {'BMI Band':<12} | {'Base':>9} | {'Final Premium':>13}"
    print(header)
    print(f"{'-' * len(header)}")

    for entry in records:
        try:
            # Explicit conversions to catch string-to-int or empty string errors
            name: str = str(entry["name"])
            age: int = int(entry["age"])
            weight: float = float(entry["weight"])
            height: float = float(entry["height"])
            term: int = int(entry["term"])
            smoker: bool = bool(entry["smoker"])

            if weight <= 0 or height <= 0 or term <= 0:
                raise ValueError("Weight, height, and term must be greater than zero.")

            base_premium: float = lookup_base_premium(age, term)
            if base_premium < 0:
                print(f"[INELIGIBLE] {name} (Age {age}) falls outside insurable age window (18-65).")
                if strict_mode:
                    print("Strict batch validation halted due to ineligible applicant.")
                    break
                continue

            bmi, bmi_band, bmi_loading = evaluate_bmi(weight, height)

            # Precedence documentation:
            # Expression 1: `smoker and age > 45`
            #   -> Comparison (`>`) evaluates before logical `and`.
            # Expression 2: `base_premium * (1.0 + bmi_loading + smoker_loading) + senior_smoker_fee`
            #   -> Parentheses `(...)` evaluate inner additions first;
            #   -> Multiplication `*` evaluates next (higher precedence than `+`);
            #   -> Final addition `+ senior_smoker_fee` executes last.
            smoker_loading: float = 0.25 if smoker else 0.0
            senior_smoker_fee: float = 1500.0 if (smoker and age > 45) else 0.0
            final_premium: float = base_premium * (1.0 + bmi_loading + smoker_loading) + senior_smoker_fee

            print(f"{name:<10} | {age:>3} | {bmi:>5.1f} | {bmi_band:<12} | Rs.{base_premium:>6.2f} | Rs.{final_premium:>10.2f}")

        except ValueError as err:
            print(f"[TYPE/VALUE ERROR] Record '{entry.get('name', 'Unknown')}' failed: {err}")
            if strict_mode:
                print("Strict batch validation halted due to invalid record.")
                break
    else:
        print(f"\nBatch complete: All {len(records)} applicants validated and priced successfully.")


if __name__ == "__main__":
    eight_applicants: list[dict[str, Any]] = [
        {"name": "Ananya", "age": 26, "weight": 55.0, "height": 1.65, "term": 10, "smoker": False},
        {"name": "Bala", "age": 32, "weight": 82.0, "height": 1.70, "term": 20, "smoker": True},
        {"name": "Charan", "age": 48, "weight": 95.0, "height": 1.72, "term": 15, "smoker": True},
        {"name": "Divya", "age": 41, "weight": 60.0, "height": 1.60, "term": 20, "smoker": False},
        {"name": "Eshan", "age": 59, "weight": 75.0, "height": 1.75, "term": 10, "smoker": False},
        {"name": "Farah", "age": 22, "weight": 45.0, "height": 1.65, "term": 10, "smoker": False},
        {"name": "Gopal", "age": 50, "weight": 78.0, "height": 1.74, "term": 15, "smoker": False},
        {"name": "Hema", "age": 37, "weight": 68.0, "height": 1.68, "term": 20, "smoker": True},
    ]

    print("=== Run 1: Standard Batch of 8 Valid Applicants ===")
    process_policy_batch(eight_applicants, strict_mode=True)

    print("\n=== Run 2: Type Conversion & Ineligibility Edge Cases ===")
    bad_string_record = [{"name": "TestStr", "age": "twenty-five", "weight": 65.0, "height": 1.70, "term": 10, "smoker": False}]
    empty_input_record = [{"name": "TestEmpty", "age": "", "weight": 65.0, "height": 1.70, "term": 10, "smoker": False}]
    underage_record = [{"name": "TestMinor", "age": 16, "weight": 58.0, "height": 1.65, "term": 10, "smoker": False}]

    process_policy_batch(bad_string_record, strict_mode=True)
    print()
    process_policy_batch(empty_input_record, strict_mode=True)
    print()
    process_policy_batch(underage_record, strict_mode=True)
