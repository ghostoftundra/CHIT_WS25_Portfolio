#!/bin/bash
# Script to convert all Jupyter notebooks to PDF

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Use the Python from virtual environment
PYTHON="$SCRIPT_DIR/.venv/bin/python"

# Check if virtual environment exists
if [ ! -f "$PYTHON" ]; then
    echo "Error: Virtual environment not found at .venv/"
    echo "Please create it first with: python3 -m venv .venv"
    exit 1
fi

echo "Converting Jupyter notebooks to PDF..."
echo "======================================="

# Convert each notebook
for notebook in ex*.ipynb; do
    if [ -f "$notebook" ]; then
        echo ""
        echo "Converting: $notebook"
        "$PYTHON" -m jupyter nbconvert --to pdf "$notebook"
        if [ $? -eq 0 ]; then
            echo "✓ Successfully converted $notebook"
        else
            echo "✗ Failed to convert $notebook"
        fi
    fi
done

echo ""
echo "======================================="
echo "PDF conversion complete!"
echo ""
echo "Generated PDF files:"
ls -lh *.pdf 2>/dev/null || echo "No PDF files found"
