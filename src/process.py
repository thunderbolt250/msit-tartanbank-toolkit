import sys
from bank import Ledger


def main():
    # Check command-line arguments
    if len(sys.argv) != 3:
        print("Usage: python3 process.py <input_csv> <output_report>")
        sys.exit(1)

    input_file = sys.argv[1]
    output_file = sys.argv[2]

    ledger = Ledger()

    total_deposits = 0
    deposit_count = 0

    # Read the transaction file
    with open(input_file, "r") as file:
        next(file)  # Skip the header

        for line in file:
            line = line.strip()

            if not line:
                continue

            account_id, transaction_type, amount = line.split(",")

            amount = float(amount)

            ledger.apply(account_id, transaction_type, amount)

            if transaction_type == "deposit":
                total_deposits += amount
                deposit_count += 1

    # Compute statistics
    if deposit_count > 0:
        average_deposit = total_deposits / deposit_count
    else:
        average_deposit = 0

    # Write the report
    with open(output_file, "w") as report:

        report.write("===== TartanBank Daily Report =====\n\n")

        report.write("Account Balances\n")
        report.write("----------------------------\n")

        for account in ledger.accounts.values():
            report.write(
                f"{account.account_id}: "
                f"Balance = {account.balance:.2f}, "
                f"Transactions = {account.transaction_count}\n"
            )

        summary = ledger.summary()

        report.write("\n")

        report.write(f"Total Transactions: {summary['transactions']}\n")

        report.write(f"Total Deposits: {total_deposits:.2f}\n")

        report.write(f"Average Deposit: {average_deposit:.2f}\n")

        report.write("\n")

        report.write("Flagged Withdrawals\n")
        report.write("----------------------------\n")

        if summary["flagged"]:
            for item in summary["flagged"]:
                report.write(item + "\n")
        else:
            report.write("None\n")

    print("Report successfully generated.")


if __name__ == "__main__":
    main()