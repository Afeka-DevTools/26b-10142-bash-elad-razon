#!/bin/bash
#
# backup_folder.sh - Create a compressed tar.gz backup of a folder.
#
# Usage: ./backup_folder.sh <source_folder> [destination_folder]
#
# Backs up the given folder into a .tar.gz archive. The archive name contains
# a timestamp, so running the script again does not overwrite older backups.
# If no destination is given, the archive is created in the current folder.

# --- Check the arguments ---
if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    echo "Usage: $0 <source_folder> [destination_folder]" >&2
    exit 1
fi

SOURCE="$1"
DEST="${2:-.}"   # default destination is the current folder

# --- Validate the source folder ---
if [ ! -d "$SOURCE" ]; then
    echo "Error: '$SOURCE' is not a directory or does not exist." >&2
    exit 1
fi

# Make sure the destination folder exists (create it if needed).
mkdir -p "$DEST"

# --- Build a timestamped archive name ---
# Example: documents_2026-06-22_14-30-05.tar.gz
BASENAME="$(basename "$SOURCE")"
TIMESTAMP="$(date +%Y-%m-%d_%H-%M-%S)"
ARCHIVE="$DEST/${BASENAME}_${TIMESTAMP}.tar.gz"

# --- Create the archive ---
# -c create, -z gzip, -f file. The -C option makes tar store only the folder
# itself instead of its full path.
echo "Creating backup of '$SOURCE'..."
tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$BASENAME"

echo "Backup created successfully:"
echo "  $ARCHIVE"

# Show the final size of the archive.
SIZE="$(du -h "$ARCHIVE" | cut -f1)"
echo "Archive size: $SIZE"
