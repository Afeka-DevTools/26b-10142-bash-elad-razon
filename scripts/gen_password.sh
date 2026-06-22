#!/bin/bash
#
# gen_password.sh - Generate a random 10-character password.
#
# Usage: ./gen_password.sh
#
# The password is always 10 characters long and is guaranteed to contain at
# least one uppercase letter, one lowercase letter, one digit and one symbol.

LENGTH=10

UPPER='ABCDEFGHIJKLMNOPQRSTUVWXYZ'
LOWER='abcdefghijklmnopqrstuvwxyz'
DIGITS='0123456789'
SYMBOLS='!@#$%^&*()-_=+'
ALL="$UPPER$LOWER$DIGITS$SYMBOLS"

# Pick a single random character from a given set of characters.
random_char() {
    local set="$1"
    local index=$(( RANDOM % ${#set} ))
    printf '%s' "${set:index:1}"
}

# Start by guaranteeing one character from each required group.
password=""
password+="$(random_char "$UPPER")"
password+="$(random_char "$LOWER")"
password+="$(random_char "$DIGITS")"
password+="$(random_char "$SYMBOLS")"

# Fill the rest of the password with random characters from all groups.
for (( i = 4; i < LENGTH; i++ )); do
    password+="$(random_char "$ALL")"
done

# Shuffle the characters so the guaranteed ones are not always at the start.
shuffled="$(printf '%s' "$password" | fold -w1 | shuf | tr -d '\n')"

echo "Generated password: $shuffled"
