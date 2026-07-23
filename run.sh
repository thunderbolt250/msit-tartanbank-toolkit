#!/bin/bash

echo "========================================"
echo "TartanBank Nightly Operations"
echo "========================================"

# Step 1: Run the setup script
./setup.sh

# Step 2: Check if the transaction file exists
if [ ! -f data/transactions.csv ]; then
    echo "ERROR: data/transactions.csv not found."
    echo "Please add the transaction file before running the toolkit."
    exit 1
fi

# Step 3: Build today's report filename
today=$(date +%F)
report_file="reports/report_${today}.txt"

# Step 4: Run the Python processing script
python3 src/process.py data/transactions.csv "$report_file"

# Step 5: Print a summary

echo
echo "============= SUMMARY ============="

# Count transactions (excluding header)
transaction_count=$(tail -n +2 data/transactions.csv | wc -l)

echo "Transactions processed : $transaction_count"

echo
echo "Flagged Withdrawals:"

if grep -A 20 "Flagged Withdrawals" "$report_file" | tail -n +3 | grep -qv "^None$"; then
    grep -A 20 "Flagged Withdrawals" "$report_file" | tail -n +3
else
    echo "None"
fi

echo
echo "Full report saved to:"
echo "$report_file"

echo "==================================="
echo "Nightly run completed successfully."