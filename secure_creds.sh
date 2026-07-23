#!/bin/bash

echo "========================================"
echo "Securing operator credentials..."
echo "========================================"

# Extract the operator ID
operator_id=$(grep "operator_id" secrets/credentials.txt | cut -d ":" -f2 | xargs)

# Extract the passphrase
passphrase=$(grep "passphrase" secrets/credentials.txt | cut -d ":" -f2 | xargs)

# Generate the SHA-256 hash
pass_hash=$(echo -n "$passphrase" | sha256sum | cut -d " " -f1)

# Save only the operator ID and hash
cat << EOF > secrets/operator.hash
operator_id: $operator_id
pass_hash: $pass_hash
EOF

echo "Credentials secured successfully."
echo "Stored:"
echo "  Operator ID : $operator_id"
echo "  SHA-256 Hash: $pass_hash"