#!/bin/bash
#
# word_frequency.sh - Count how often each word appears in a text file.
#
# Usage: ./word_frequency.sh <file> [top_n]
#
# Prints the words sorted from the most frequent to the least frequent.
# If 'top_n' is given, only the top N words are shown.

if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <file> [top_n]" >&2
    exit 1
fi

FILE="$1"
TOP="${2:-0}"   # 0 means "show all words"

# Validate the input file.
if [ ! -f "$FILE" ]; then
    echo "Error: '$FILE' is not a file or does not exist." >&2
    exit 1
fi

echo "Word frequency for '$FILE':"

# Pipeline, step by step:
#   tr -cs  -> turn every run of non-letters into a newline (one word per line)
#   tr      -> convert everything to lowercase
#   grep    -> drop the empty lines
#   sort    -> group identical words together
#   uniq -c -> count each group
#   sort    -> order by count, highest first
result="$(tr -cs '[:alpha:]' '\n' < "$FILE" \
    | tr '[:upper:]' '[:lower:]' \
    | grep -v '^$' \
    | sort \
    | uniq -c \
    | sort -rn)"

# Show all words, or only the top N if requested.
if [ "$TOP" -gt 0 ]; then
    echo "$result" | head -n "$TOP"
else
    echo "$result"
fi
