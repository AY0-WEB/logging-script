#!/bin/bash

LOG_FILES=$(find "/home/olawale/logs" -name "*.log")
echo "A list of the of files in this directory"
echo $LOG_FILES
ERROR_PATTERNS=("ERROR" "FATAL" "CRITICAL")

for LOG_FILE in $LOG_FILES; do
    echo -e "\n"
    echo "========================================================="
    echo "=========$LOG_FILE=============="
    echo "========================================================="

    for PATTERN in ${ERROR_PATTERNS[@]}; do
        echo -e "\n searching $PATTERN logs in $LOG_FILE file"
        grep "$PATTERN" "$LOG_FILE"

        echo -e "\nnumber of $PATTERN logs found in $LOG file"
        grep -c "$PATTERN" "$LOG_FILE"
    done
done