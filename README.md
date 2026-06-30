# Development Tools - Home Assignment 1
## Bash Scripting, Git and GitHub

This repository contains a set of Bash scripts written for Home Assignment 1
of the Development Tools course (Semester B, 2026).

## Team Members

| Name       | Scripts |
|------------|---------|
| Elad Razon | `backup_folder.sh`, `net_check.sh`, `gen_password.sh`, `count_by_extension.sh`, `word_frequency.sh` |

> This assignment was submitted individually (approved by the course staff).

## Scripts

All scripts are located in the `scripts/` folder. Each script starts with a
`#!/bin/bash` shebang and was tested on a Linux/Bash environment.

### 1. backup_folder.sh
Creates a compressed `.tar.gz` backup of a given folder. The archive name
includes a timestamp, so older backups are never overwritten.

- **Usage:** `./backup_folder.sh <source_folder> [destination_folder]`
- **Input:** the folder to back up, and an optional destination folder
  (defaults to the current folder).
- **Example:** `./backup_folder.sh ~/Documents ~/backups`

### 2. net_check.sh
Checks whether the machine has internet connectivity by pinging a host and
prints a timestamped log line with the result.

- **Usage:** `./net_check.sh [host]`
- **Input:** an optional host name or IP address to test (defaults to `8.8.8.8`).
- **Example:** `./net_check.sh google.com`

### 3. gen_password.sh
Generates a random 10-character password that always contains at least one
uppercase letter, one lowercase letter, one digit and one special symbol.

- **Usage:** `./gen_password.sh`
- **Input:** none.
- **Example:** `./gen_password.sh`

### 4. count_by_extension.sh
Scans a folder recursively and prints how many files exist for each file
extension, sorted from the most common to the least common.

- **Usage:** `./count_by_extension.sh [folder]`
- **Input:** an optional folder to scan (defaults to the current folder).
- **Example:** `./count_by_extension.sh ~/Downloads`

### 5. word_frequency.sh
Counts how often each word appears in a text file and prints the words from
the most frequent to the least frequent.

- **Usage:** `./word_frequency.sh <file> [top_n]`
- **Input:** a text file, and an optional number to show only the top N words.
- **Example:** `./word_frequency.sh notes.txt 10`

## How to Run

1. Clone the repository and enter its folder:
   ```bash
   git clone https://github.com/Afeka-DevTools/26b-10142-bash-elad-razon.git
   cd 26b-10142-bash-elad-razon
   ```
2. Give the scripts execute permission:
   ```bash
   chmod +x scripts/*.sh
   ```
3. Run any script from the `scripts` folder, for example:
   ```bash
   cd scripts
   ./gen_password.sh
   ```
