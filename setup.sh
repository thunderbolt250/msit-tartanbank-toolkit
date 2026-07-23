#!/bin/bash

echo "========================================"
echo "Setting up TartanBank Toolkit..."
echo "========================================"

# Create the required directories
mkdir -p data reports src secrets

echo "✓ Directories are ready:"
echo "  - data"
echo "  - reports"
echo "  - src"
echo "  - secrets"

# Check whether the transaction file exists
if [ -f data/transactions.csv ]; then
    echo "✓ Found data/transactions.csv"
else
    echo "⚠ WARNING: data/transactions.csv not found."
    echo "  Please place transactions.csv inside the data folder."
fi

echo "Setup complete."