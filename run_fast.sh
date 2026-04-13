#!/bin/bash

# A curated "fast" test suite for DRAM evaluation (6 traces x 2 configs = 12 jobs)
# Each trace will take ~5-10 minutes. Total time: ~30-60 mins with parallel execution.

BASE_DIR="RESULTS/RESULT_FAST"
mkdir -p $BASE_DIR

# 1. Representative Traces
# SPEC2017: mcf (mem-int), lbm (bandwidth), roms (irregular)
# GAP: bc, bfs (irregular)
# STREAM: triad (seq-bw)
TRACES=("mcf_17" "lbm_17" "roms_17" "bc" "bfs" "triad")

# 2. Key Configurations
# - Baseline: DDR5 SB
# - Mitigated: DREAM (rand8, trhd1000)
CONFIGS=("DRAMsim3/configs/fig15/DDR5_32Gb_mop4_sb.ini" "DRAMsim3/configs/fig15/DDR5_32Gb_mop4_dream_rand8_trhd1000.ini")

echo "Starting Fast Evaluation..."
echo "Total Jobs: $((${#CONFIGS[@]} * ${#TRACES[@]}))"

for cfg in "${CONFIGS[@]}"; do
    for trace in "${TRACES[@]}"; do
        # Use our updated scripts/run.sh with the -t filter
        ./scripts/run.sh -cfg "$cfg" -out "$BASE_DIR" -lim 16 -t "$trace"
    done
done

echo "Waiting for all jobs to finish..."
wait
echo "Done! Results are in $BASE_DIR"
