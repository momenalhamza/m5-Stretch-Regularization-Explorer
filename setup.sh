#!/bin/bash

# =============================================================================
# Regularization Explorer - Setup Script
# =============================================================================
# This script sets up the project environment and installs all dependencies.
# Run this script once after cloning the repository.
#
# Usage:
#   chmod +x setup.sh
#   ./setup.sh
# =============================================================================

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Project name
PROJECT_NAME="Regularization Explorer"

echo -e "${BLUE}============================================${NC}"
echo -e "${BLUE}  $PROJECT_NAME - Setup Script${NC}"
echo -e "${BLUE}============================================${NC}"
echo ""

# Check Python version
echo -e "${YELLOW}[1/6] Checking Python version...${NC}"
PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
PYTHON_MAJOR=$(echo $PYTHON_VERSION | cut -d. -f1)
PYTHON_MINOR=$(echo $PYTHON_VERSION | cut -d. -f2)

if [ "$PYTHON_MAJOR" -lt 3 ] || ([ "$PYTHON_MAJOR" -eq 3 ] && [ "$PYTHON_MINOR" -lt 9 ]); then
    echo -e "${RED}Error: Python 3.9 or higher is required. Found $PYTHON_VERSION${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Python $PYTHON_VERSION detected${NC}"

# Create virtual environment
echo -e "${YELLOW}[2/6] Creating virtual environment...${NC}"
if [ -d ".venv" ]; then
    echo -e "${GREEN}✓ Virtual environment already exists${NC}"
else
    python3 -m venv .venv
    echo -e "${GREEN}✓ Virtual environment created${NC}"
fi


# Activate virtual environment
echo -e "${YELLOW}[3/6] Activating virtual environment...${NC}"
source .venv/bin/activate
echo -e "${GREEN}✓ Virtual environment activated${NC}"

# Upgrade pip
echo -e "${YELLOW}[4/6] Upgrading pip...${NC}"
pip install --upgrade pip -q
echo -e "${GREEN}✓ Pip upgraded${NC}"

# Install dependencies
echo -e "${YELLOW}[5/6] Installing dependencies...${NC}"
pip install -r requirements.txt -q
echo -e "${GREEN}✓ Dependencies installed${NC}"

# Install Jupyter kernel
echo -e "${YELLOW}[6/6] Setting up Jupyter kernel...${NC}"
pip install ipykernel -q
python -m ipykernel install --user --name=m5-regularization --display-name="Python (m5-regularization)" 2>/dev/null || true
echo -e "${GREEN}✓ Jupyter kernel installed${NC}"

# Verify installation
echo ""
echo -e "${BLUE}============================================${NC}"
echo -e "${BLUE}  Verifying Installation${NC}"
echo -e "${BLUE}============================================${NC}"
echo ""

# Check if required packages are installed
python3 -c "import numpy; print(f'  numpy: {numpy.__version__}')" || { echo -e "${RED}✗ numpy not installed${NC}"; exit 1; }
python3 -c "import pandas; print(f'  pandas: {pandas.__version__}')" || { echo -e "${RED}✗ pandas not installed${NC}"; exit 1; }
python3 -c "import matplotlib; print(f'  matplotlib: {matplotlib.__version__}')" || { echo -e "${RED}✗ matplotlib not installed${NC}"; exit 1; }
python3 -c "import sklearn; print(f'  scikit-learn: {sklearn.__version__}')" || { echo -e "${RED}✗ scikit-learn not installed${NC}"; exit 1; }

# Check if data file exists
echo ""
if [ -f "data/telecom_churn.csv" ]; then
    echo -e "${GREEN}✓ Dataset found: data/telecom_churn.csv${NC}"
else
    echo -e "${RED}✗ Dataset not found: data/telecom_churn.csv${NC}"
    exit 1
fi

# Final message
echo ""
echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}  Setup Complete!${NC}"
echo -e "${GREEN}============================================${NC}"
echo ""
echo -e "To activate the virtual environment, run:"
echo -e "  ${BLUE}source .venv/bin/activate${NC}"
echo ""
echo -e "To start Jupyter Notebook, run:"
echo -e "  ${BLUE}jupyter notebook regularization_explorer.ipynb${NC}"
echo ""
echo -e "The notebook will use the '${BLUE}Python (m5-regularization)${NC}' kernel."
echo ""
