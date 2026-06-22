#!/bin/bash
#
# count_by_extension.sh - Count how many files exist for each extension.
#
# Usage: ./count_by_extension.sh [folder]
#
# Scans the given folder (default: current folder) recursively and prints how
# many files there are for every file extension, sorted from most to least.

DIR="${1:-.}"

# Validate the folder.
if [ ! -d "$DIR" ]; then
    echo "Error: '$DIR' is not a directory or does not exist." >&2
    exit 1
fi

# Associative array that holds the count for each extension.
declare -A counts

# Loop over every regular file under the folder.
# Using -print0 with read -d '' handles file names that contain spaces.
while IFS= read -r -d '' file; do
    name="$(basename "$file")"
    if [[ "$name" == *.* ]]; then
        ext="${name##*.}"        # the text after the last dot
    else
        ext="(no extension)"
    fi
    counts["$ext"]=$(( ${counts["$ext"]:-0} + 1 ))
done < <(find "$DIR" -type f -print0)

# Nothing found?
if [ "${#counts[@]}" -eq 0 ]; then
    echo "No files found in '$DIR'."
    exit 0
fi

# Print the results, sorted by count (highest first).
echo "File count by extension in '$DIR':"
for ext in "${!counts[@]}"; do
    echo "${counts[$ext]} $ext"
done | sort -rn
