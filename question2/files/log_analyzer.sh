#!/bin/bash


if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

LOGFILE=$1


if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' does not exist."
    exit 1
fi

if [ ! -r "$LOGFILE" ]; then
    echo "Error: Cannot read '$LOGFILE'. Check permissions."
    exit 1
fi


TOTAL_ENTRIES=$(grep -c "^[0-9]" "$LOGFILE")
INFO_COUNT=$(grep -c "INFO" "$LOGFILE")
WARN_COUNT=$(grep -c "WARNING" "$LOGFILE")
ERR_COUNT=$(grep -c "ERROR" "$LOGFILE")


RECENT_ERROR=$(grep "ERROR" "$LOGFILE" | tail -n 1)


REPORT_FILE="logsummary_$(date +%Y-%m-%d).txt"


{
    echo "Log Analysis"
    echo "Total number of log entries: $TOTAL_ENTRIES"
    echo "INFO messages: $INFO_COUNT"
    echo "WARNING messages: $WARN_COUNT"
    echo "ERROR messages: $ERR_COUNT"
    echo "Most Recent ERROR: ${RECENT_ERROR:-None found}"
} | tee "$REPORT_FILE"

echo "Report saved to $REPORT_FILE"
