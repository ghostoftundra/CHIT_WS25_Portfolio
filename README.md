# Cargo Handling and Intermodal Transportation - Exercise Solutions

**Name:** Nandini Byregowda Nagaraju  
**Matriculation Number:** 5236321

## Overview

This repository contains solutions to exercises in cargo handling and intermodal transportation

## Getting Started

### Clone the Repository

```bash
git clone <YOUR_REPOSITORY_URL_HERE>
cd <repository-name>
```

> **Note:** Replace `<YOUR_REPOSITORY_URL_HERE>` with your actual repository URL and `<repository-name>` with the cloned directory name.

## Setup Instructions

### 1. Create Virtual Environment

```bash
python3 -m venv .venv
```

### 2. Activate Virtual Environment

```bash
source .venv/bin/activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

## Running the Notebooks

Open and run any notebook using Jupyter:

```bash
jupyter notebook
```

Or use JupyterLab:

```bash
jupyter lab
```

Alternatively, open the notebooks directly in VS Code with the Jupyter extension installed.

## Exporting Notebooks to PDF

### System Requirements

To export notebooks as PDF, you need:
- Pandoc (document converter)
- LaTeX distribution (for PDF generation)

Install on Ubuntu/Debian:

```bash
sudo apt update
sudo apt install -y pandoc texlive-xetex texlive-fonts-recommended texlive-plain-generic
```

### Converting to PDF

**Convert a single notebook:**

```bash
jupyter nbconvert --to pdf ex01-unitizing.ipynb
```

**Convert all notebooks at once:**

```bash
./convert_to_pdf.sh
```

This will generate PDF files for all exercise notebooks in the directory.

## Exercise Files

- `ex01-unitizing.ipynb` - Packing problems and unitization
- `ex02-floorStorage.ipynb` - Floor storage optimization
- `ex03-rackStorage.ipynb` - Rack storage systems
- `ex04-orderPicking.ipynb` - Order picking strategies
- `ex05-floorConveyor.ipynb` - Floor conveyor systems
- `ex06-crossDocking.ipynb` - Cross-docking operations
- `ex07-evrp.ipynb` - Electric Vehicle Routing Problem
- `ex08-arcRouting.ipynb` - Arc routing optimization
- `ex09-lashingDown.ipynb` - Cargo lashing techniques
- `ex10-loadDistribution-directLashing.ipynb` - Load distribution with direct lashing
- `ex11-combinedTransport.ipynb` - Combined transport modes
- `ex12-networkCT.ipynb` - Combined transport networks
- `ex13-schedulingClassificationYard.ipynb` - Classification yard scheduling

## Dependencies

- matplotlib==3.10.8
- numpy==2.4.2
- pandas==3.0.0
- scipy==1.17.0
