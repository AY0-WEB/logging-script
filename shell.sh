#!/bin/bash

echo "A list of all the log files within the last 24 hours"
LOG_FILES=$(find "/home/olawale/logs" -name "*.log" -mtime -1)
echo "($LOG_FILES)"
ERROR_PATTERNS=(ERROR CRITICAL FATAL)

for LOG in $LOG_FILES; do
echo "==========================================================================================================="
echo "==========================================$LOG===================================================="
echo "==========================================================================================================="
NO_OF_ERR=$(grep -c ${ERROR_PATTERNS[0]} $LOG)
echo -e "\nThe number of ${ERROR_PATTERNS[0]} found at $LOG = $NO_OF_ERR"
echo "A list of the ${ERROR_PATTERNS[0]}"
grep ${ERROR_PATTERNS[0]} $LOG

NO_OF_CRI=$(grep -c ${ERROR_PATTERNS[1]} $LOG)
echo -e "\nThe number of ${ERROR_PATTERNS[1]} faults found at $LOG = $NO_OF_CRI"
echo "A list of the ${ERROR_PATTERNS[1]} faults"
grep ${ERROR_PATTERNS[1]} $LOG

NO_OF_FT=$(grep -c ${ERROR_PATTERNS[2]} $LOG)
echo -e "\nThe number of ${ERROR_PATTERNS[2]} faults found at $LOG = $NO_OF_FT"
echo "A list of the ${ERROR_PATTERNS[2]} faults"
grep ${ERROR_PATTERNS[2]} $LOG

done

