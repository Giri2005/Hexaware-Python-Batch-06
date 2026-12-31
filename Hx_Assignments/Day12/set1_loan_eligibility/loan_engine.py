"""
Set 1: Loan Eligibility Engine
Pre-screens loan applicants based on age, income-to-EMI ratio, credit score,
employment type, and existing loan count.
"""

from typing import Any


def get_credit_band(score: int) -> str:
    if score >= 750:
        return "Excellent"
    elif score >= 700:
        return "Good"
    elif score >= 650:
        return "Fair"
    return "Poor"


def get_loan_terms(band: str) -> tuple[float, str]:
    # Map credit band to interest rate and product using match/case
    match band:
        case "Excellent":
            return 8.50, "Prime Platinum Loan"
        case "Good":
            return 10.25, "Standard Personal Loan"
        case "Fair":
            return 12.75, "Secured Starter Loan"
        case _:
            return 0.0, "Not Eligible"


def run_loan_screening() -> None:
    daily_limit: int = 4
    approved_today: int = 0

    applicants: list[dict[str, Any]] = [
        {"id": "APP-01", "name": "Aarav", "age": 30, "income": 80000.0, "emi": 15000.0, "score": 790, "emp": "salaried", "loans": 1},
        {"id": "APP-02", "name": "Kiran", "age": -5, "income": 60000.0, "emi": 10000.0, "score": 720, "emp": "salaried", "loans": 0},
        {"id": "APP-03", "name": "Neha", "age": 28, "income": 0.0, "emi": 5000.0, "score": 700, "emp": "salaried", "loans": 0},
        {"id": "APP-04", "name": "Suresh", "age": 35, "income": 70000.0, "emi": 10000.0, "score": 950, "emp": "salaried", "loans": 1},
        {"id": "APP-05", "name": "Meera", "age": 42, "income": 120000.0, "emi": 20000.0, "score": 730, "emp": "self-employed", "loans": 2},
        {"id": "APP-06", "name": "Rohan", "age": 25, "income": 45000.0, "emi": 25000.0, "score": 710, "emp": "salaried", "loans": 1},
        {"id": "APP-07", "name": "Karthik", "age": 50, "income": 95000.0, "emi": 15000.0, "score": 665, "emp": "salaried", "loans": 1},
        {"id": "APP-08", "name": "Priya", "age": 33, "income": 110000.0, "emi": 10000.0, "score": 810, "emp": "salaried", "loans": 0},
        {"id": "APP-09", "name": "Vikram", "age": 29, "income": 85000.0, "emi": 10000.0, "score": 760, "emp": "salaried", "loans": 1},
        {"id": "APP-10", "name": "Sneha", "age": 31, "income": 90000.0, "emi": 12000.0, "score": 775, "emp": "salaried", "loans": 1},
    ]

    header: str = f"{'ID':<8} | {'Name':<10} | {'Decision':<10} | {'Band':<10} | {'Rate':<7} | {'Product / Remarks'}"
    print(header)
    print(f"{'-' * len(header)}")

    for person in applicants:
        app_id: str = person["id"]
        name: str = person["name"]
        age: int = person["age"]
        income: float = person["income"]
        emi: float = person["emi"]
        score: int = person["score"]
        emp_type: str = person["emp"].strip().lower()
        active_loans: int = person["loans"]

        # Skip corrupted or out-of-bounds records
        if age <= 0 or income <= 0 or not (300 <= score <= 900):
            print(f"{app_id:<8} | {name:<10} | {'SKIPPED':<10} | {'N/A':<10} | {'N/A':<7} | Invalid input (age/income/score out of bounds)")
            continue

        # Rule 1: Working age check (21 to 60)
        if age < 21 or age > 60:
            print(f"{app_id:<8} | {name:<10} | {'REJECTED':<10} | {'N/A':<10} | {'N/A':<7} | Age {age} outside allowed 21-60 range")
            continue

        # Rule 2: EMI burden check (max 40% of monthly income)
        emi_pct: float = (emi / income) * 100.0
        if emi_pct > 40.0:
            print(f"{app_id:<8} | {name:<10} | {'REJECTED':<10} | {'N/A':<10} | {'N/A':<7} | EMI burden too high ({emi_pct:.1f}% > 40%)")
            continue

        # Rule 3: Credit band classification
        band: str = get_credit_band(score)

        # Rule 4 & 5: Employment type & existing loan limits (nested conditions)
        is_qualified: bool = False
        reject_note: str = ""

        if emp_type == "salaried":
            if active_loans <= 2:
                is_qualified = True
            else:
                reject_note = "Salaried applicants limited to 2 active loans"
        elif emp_type == "self-employed":
            if active_loans <= 1:
                if score >= 700:
                    is_qualified = True
                else:
                    reject_note = "Self-employed applicants need score >= 700"
            else:
                reject_note = "Self-employed applicants limited to 1 active loan"
        else:
            reject_note = f"Unsupported employment category: {emp_type}"

        # Rule 6: Final decision
        if is_qualified and band != "Poor":
            rate, product = get_loan_terms(band)
            approved_today += 1
            print(f"{app_id:<8} | {name:<10} | {'APPROVED':<10} | {band:<10} | {rate:>5.2f}% | {product}")

            if approved_today >= daily_limit:
                print(f"\nDaily approval target ({daily_limit}) reached. Stopping further processing.")
                break
        else:
            final_note: str = reject_note if reject_note else "Credit score below minimum threshold (650)"
            print(f"{app_id:<8} | {name:<10} | {'REJECTED':<10} | {band:<10} | {'N/A':<7} | {final_note}")
    else:
        print(f"\nQueue finished cleanly. Total applications approved today: {approved_today}")


if __name__ == "__main__":
    run_loan_screening()
