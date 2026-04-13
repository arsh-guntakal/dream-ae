#!/bin/bash

mkdir -p stats

echo "Generating stats for FAST evaluation..."

# Use scripts/stats.py to aggregate the FAST results
# We use mop4_sb as the baseline for comparison
python3 scripts/stats.py RESULTS/RESULT_FAST -baseline mop4_sb -gmean -dropna -out stats/fast.csv

echo "Stats generated: stats/fast.csv"

# Optional: Print the summary to the terminal
echo "--------------------------------------------------------"
echo "Summary of Slowdown (%) for Fast Evaluation:"
echo "--------------------------------------------------------"
column -t -s, stats/fast.csv | head -n 20
