#!/usr/bin/env python3
"""
==============================================================================
SuperStore Sales Analysis — Automated EDA & KPI Generation Script
Author: Bharat Sharma
Description: Standalone Python script to load, clean, analyze, and generate
             executive KPI tables and profitability insights from the dataset.
==============================================================================
"""

import csv
import sys
from datetime import datetime
from collections import defaultdict

def parse_date(date_str):
    """Parse dates in DD-MM-YYYY format."""
    try:
        return datetime.strptime(date_str.strip(), "%d-%m-%Y")
    except Exception:
        return None

def load_and_clean_data(csv_filepath):
    """Loads CSV and cleans columns, dates, and numeric values."""
    records = []
    with open(csv_filepath, mode='r', encoding='utf-8-sig') as f:
        reader = csv.DictReader(f)
        for row in reader:
            # Handle possible key variations
            row_id = row.get("Row ID+O6G3A1:R6") or row.get("Row ID") or ""
            sales = float(row.get("Sales", 0) or 0)
            profit = float(row.get("Profit", 0) or 0)
            qty = int(row.get("Quantity", 0) or 0)
            order_date = parse_date(row.get("Order Date", ""))
            ship_date = parse_date(row.get("Ship Date", ""))
            
            delivery_days = None
            if order_date and ship_date:
                delivery_days = (ship_date - order_date).days

            returns_raw = row.get("Returns", "").strip()
            is_returned = 1 if returns_raw in ["1", "TRUE", "True", "Yes"] else 0

            cleaned_row = {
                "Row ID": row_id,
                "Order ID": row.get("Order ID", ""),
                "Order Date": order_date,
                "Ship Date": ship_date,
                "Delivery Days": delivery_days,
                "Ship Mode": row.get("Ship Mode", "").strip(),
                "Customer ID": row.get("Customer ID", "").strip(),
                "Customer Name": row.get("Customer Name", "").strip(),
                "Segment": row.get("Segment", "").strip(),
                "Country": row.get("Country", "").strip(),
                "City": row.get("City", "").strip(),
                "State": row.get("State", "").strip(),
                "Region": row.get("Region", "").strip(),
                "Product ID": row.get("Product ID", "").strip(),
                "Category": row.get("Category", "").strip(),
                "Sub-Category": row.get("Sub-Category", "").strip(),
                "Product Name": row.get("Product Name", "").strip(),
                "Sales": sales,
                "Quantity": qty,
                "Profit": profit,
                "Returns": is_returned,
                "Payment Mode": row.get("Payment Mode", "").strip(),
            }
            records.append(cleaned_row)
    return records

def generate_insights(records):
    """Computes high-level KPIs, dimensional aggregations, and business metrics."""
    total_sales = sum(r["Sales"] for r in records)
    total_profit = sum(r["Profit"] for r in records)
    total_qty = sum(r["Quantity"] for r in records)
    total_orders = len(set(r["Order ID"] for r in records))
    total_rows = len(records)
    
    delivery_days = [r["Delivery Days"] for r in records if r["Delivery Days"] is not None]
    avg_delivery = sum(delivery_days) / len(delivery_days) if delivery_days else 0
    profit_margin = (total_profit / total_sales) * 100 if total_sales else 0
    
    unprofitable = [r for r in records if r["Profit"] < 0]
    total_loss = sum(r["Profit"] for r in unprofitable)

    print("=" * 80)
    print("           SUPERSTORE SALES PERFORMANCE & PROFITABILITY REPORT")
    print("=" * 80)
    print(f"Total Transactions Analyzed : {total_rows:,}")
    print(f"Unique Orders               : {total_orders:,}")
    print(f"Total Gross Revenue         : ${total_sales:,.2f}")
    print(f"Total Net Profit            : ${total_profit:,.2f}")
    print(f"Overall Profit Margin       : {profit_margin:.2f}%")
    print(f"Total Units Sold            : {total_qty:,}")
    print(f"Average Delivery Days       : {avg_delivery:.2f} days")
    print(f"Unprofitable Transactions   : {len(unprofitable):,} (Total Loss: ${total_loss:,.2f})")
    print("-" * 80)

    # Year over Year
    by_year = defaultdict(lambda: {"Sales": 0.0, "Profit": 0.0, "Count": 0})
    for r in records:
        if r["Order Date"]:
            yr = r["Order Date"].year
            by_year[yr]["Sales"] += r["Sales"]
            by_year[yr]["Profit"] += r["Profit"]
            by_year[yr]["Count"] += 1

    print("\n" + "=" * 80)
    print(" YEAR-OVER-YEAR PERFORMANCE")
    print("=" * 80)
    print(f"{'Year':<8} | {'Orders':<8} | {'Sales ($)':<16} | {'Profit ($)':<14} | {'Margin %':<10}")
    print("-" * 80)
    for yr in sorted(by_year.keys()):
        s = by_year[yr]["Sales"]
        p = by_year[yr]["Profit"]
        c = by_year[yr]["Count"]
        m = (p / s) * 100 if s else 0
        print(f"{yr:<8} | {c:<8} | ${s:>14,.2f} | ${p:>12,.2f} | {m:>8.2f}%")

    # Category Breakdown
    by_cat = defaultdict(lambda: {"Sales": 0.0, "Profit": 0.0, "Qty": 0, "Orders": 0})
    for r in records:
        c = r["Category"]
        by_cat[c]["Sales"] += r["Sales"]
        by_cat[c]["Profit"] += r["Profit"]
        by_cat[c]["Qty"] += r["Quantity"]
        by_cat[c]["Orders"] += 1

    print("\n" + "=" * 80)
    print(" PERFORMANCE BY CATEGORY")
    print("=" * 80)
    print(f"{'Category':<18} | {'Sales ($)':<16} | {'Profit ($)':<14} | {'Margin %':<10} | {'Units':<8}")
    print("-" * 80)
    for cat, data in sorted(by_cat.items(), key=lambda x: x[1]["Sales"], reverse=True):
        s = data["Sales"]
        p = data["Profit"]
        m = (p / s) * 100 if s else 0
        q = data["Qty"]
        print(f"{cat:<18} | ${s:>14,.2f} | ${p:>12,.2f} | {m:>8.2f}% | {q:<8}")

    # Regional Breakdown
    by_reg = defaultdict(lambda: {"Sales": 0.0, "Profit": 0.0})
    for r in records:
        reg = r["Region"]
        by_reg[reg]["Sales"] += r["Sales"]
        by_reg[reg]["Profit"] += r["Profit"]

    print("\n" + "=" * 80)
    print(" REGIONAL PERFORMANCE")
    print("=" * 80)
    print(f"{'Region':<12} | {'Sales ($)':<16} | {'Profit ($)':<14} | {'Margin %':<10}")
    print("-" * 80)
    for reg, data in sorted(by_reg.items(), key=lambda x: x[1]["Sales"], reverse=True):
        s = data["Sales"]
        p = data["Profit"]
        m = (p / s) * 100 if s else 0
        print(f"{reg:<12} | ${s:>14,.2f} | ${p:>12,.2f} | {m:>8.2f}%")

    # Payment Mode Breakdown
    by_pm = defaultdict(lambda: {"Sales": 0.0, "Orders": 0})
    for r in records:
        pm = r["Payment Mode"]
        by_pm[pm]["Sales"] += r["Sales"]
        by_pm[pm]["Orders"] += 1

    print("\n" + "=" * 80)
    print(" PAYMENT MODE BREAKDOWN")
    print("=" * 80)
    print(f"{'Payment Mode':<15} | {'Sales ($)':<16} | {'Share %':<10} | {'Orders':<8}")
    print("-" * 80)
    for pm, data in sorted(by_pm.items(), key=lambda x: x[1]["Sales"], reverse=True):
        s = data["Sales"]
        sh = (s / total_sales) * 100 if total_sales else 0
        o = data["Orders"]
        print(f"{pm:<15} | ${s:>14,.2f} | {sh:>8.2f}% | {o:<8}")

    print("\n" + "=" * 80)
    print(" ANALYSIS COMPLETED SUCCESSFULLY")
    print("=" * 80)

if __name__ == "__main__":
    csv_file = sys.argv[1] if len(sys.argv) > 1 else "SuperStore_Sales_Dataset.csv"
    print(f"Loading and processing dataset: {csv_file}...")
    dataset = load_and_clean_data(csv_file)
    generate_insights(dataset)
