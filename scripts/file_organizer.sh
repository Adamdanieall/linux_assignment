#!/bin/bash

BASE_DIR="$HOME/linux_assignment"

mkdir -p "$BASE_DIR/Images"
mkdir -p "$BASE_DIR/Documents"
mkdir -p "$BASE_DIR/Others"

doc_count=0
other_count=0

echo "Starting file organization..."

for file in "$BASE_DIR"/documents/*; do
    if [ -f "$file" ]; then
        case "$file" in
            *.txt|*.md|*.pdf)
                mv "$file" "$BASE_DIR/Documents/"
                echo "Moved to Documents: $(basename "$file")"
                doc_count=$((doc_count + 1))
                ;;
            *.csv|*.conf)
                mv "$file" "$BASE_DIR/Others/"
                echo "Moved to Others: $(basename "$file")"
                other_count=$((other_count + 1))
                ;;
        esac
    fi
done

echo
echo "Summary:"
echo "Files moved to Documents: $doc_count"
echo "Files moved to Others: $other_count"
echo "File organization completed."
