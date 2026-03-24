#!/bin/bash
# Run the lead deduplicator from the shell.
# Usage: ./run.sh [input_file]
# Default input: data/leads.json

set -e

INPUT_FILE="${1:-data/leads.json}"

if ! command -v mvn &> /dev/null; then
    echo "Error: Maven (mvn) is not installed or not in PATH."
    echo ""
    echo "Install Maven:"
    echo "  - Ubuntu/Debian: sudo apt-get install maven"
    echo "  - macOS: brew install maven"
    echo "  - Or download from https://maven.apache.org/download.cgi"
    exit 1
fi

echo "Building and running with input: $INPUT_FILE"
mvn compile exec:java -Dexec.args="$INPUT_FILE" -q
