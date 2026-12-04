import random
import csv
from datetime import date, timedelta
from pathlib import Path
#============================================
# 1.define the project parameters(basic not including the monthly price--plans)
project_name = "B2B SaaS Revenue & Customer Retention Analysis"
number_of_customers = 500
project_start_date = date(2024, 1, 1)
project_end_date = date(2026, 11, 30)
is_synthetic_data = True
currency = "EUR"
#============================================
# 2.Subscription Plan Configuration
plans = {
    "Starter": {
        "monthly_price": 49.00,
        "annual_price": 490.00},
    "Professional": {
        "monthly_price": 149.00,
        "annual_price": 1490.00},
    "Enterprise": {
        "monthly_price": 499.00,
        "annual_price": 4990.00}}
#============================================
# 3.Display Project Information
print("Project:", project_name)
print("Customers:", number_of_customers)
print("Start date:", project_start_date)
print("End date:", project_end_date)
print("Synthetic data:", is_synthetic_data)
print("Currency:", currency)
# ==========================================
# 4. Display Subscription Plans
for plan_name, prices in plans.items():
    print("Plan:", plan_name)
    print("Monthly price:", prices["monthly_price"])
    print("Annual price:", prices["annual_price"])
    print("--------------------")