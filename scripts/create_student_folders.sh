#!/bin/bash

BASE_DIR="$HOME/linux_assignment"
LIST_FILE="$BASE_DIR/student_list.txt"
SUBMISSION_DIR="$BASE_DIR/student_submissions"
LOG_DIR="$BASE_DIR/logs"
LOG_FILE="$LOG_DIR/folder_creation.log"

mkdir -p "$LOG_DIR"

echo "Student Folder Creation Log" > "$LOG_FILE"
echo "Timestamp: $(date)" >> "$LOG_FILE"
echo "====================================" >> "$LOG_FILE"

if [ ! -f "$LIST_FILE" ]; then
    echo "Error: student_list.txt is missing in $BASE_DIR"
    echo "Error: student_list.txt is missing in $BASE_DIR" >> "$LOG_FILE"
    exit 1
fi

mkdir -p "$SUBMISSION_DIR"

total_students=0
skipped_lines=0
declare -A groups_created

echo "Reading student list from: $LIST_FILE"
echo "Creating folders in: $SUBMISSION_DIR"

line_number=0

while IFS=',' read -r matric group name
do
    line_number=$((line_number + 1))

    # Skip header
    if [ "$line_number" -eq 1 ] && [ "$matric" = "Matric" ]; then
        continue
    fi

    # Skip empty lines
    if [ -z "$matric" ] && [ -z "$group" ] && [ -z "$name" ]; then
        skipped_lines=$((skipped_lines + 1))
        continue
    fi

    # Skip malformed lines
    if [ -z "$matric" ] || [ -z "$group" ] || [ -z "$name" ]; then
        echo "Skipped malformed line: $matric,$group,$name"
        echo "Skipped malformed line: $matric,$group,$name" >> "$LOG_FILE"
        skipped_lines=$((skipped_lines + 1))
        continue
    fi

    group=$(echo "$group" | tr ' ' '_')

    mkdir -p "$SUBMISSION_DIR/$group/$matric"

    {
        echo "Student Name: $name"
        echo "Matric Number: $matric"
        echo "Group: $group"
    } > "$SUBMISSION_DIR/$group/$matric/student_info.txt"

    echo "Created: $SUBMISSION_DIR/$group/$matric" >> "$LOG_FILE"

    groups_created["$group"]=1
    total_students=$((total_students + 1))

done < "$LIST_FILE"

echo
echo "SUMMARY"
echo "Total student processed: $total_students"
echo "Skipped lines: $skipped_lines"
echo "List of groups created:"
printf "%s\n" "${!groups_created[@]}"

echo
echo "SUMMARY" >> "$LOG_FILE"
echo "Total student processed: $total_students" >> "$LOG_FILE"
echo "Skipped lines: $skipped_lines" >> "$LOG_FILE"
echo "Log file saved to: $LOG_FILE" >> "$LOG_FILE"
