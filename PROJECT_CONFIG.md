# Project Configuration

## Overview

This document explains the project configuration and its intended purpose.

---

## Project Purpose

### What This Project Does

This project is a **regularization path explorer** for logistic regression. It demonstrates how model coefficients change as regularization strength varies, comparing two common penalty types:

| Penalty Type | Behavior | Use Case |
|--------------|----------|----------|
| **L1 (Lasso)** | Drives coefficients to exactly zero | Automatic feature selection |
| **L2 (Ridge)** | Shrinks coefficients toward zero | Reduce overfitting while keeping all features |

### Key Objectives

1. **Visualize** how each feature's coefficient changes across 20 values of C (0.001 to 100)
2. **Compare** L1 and L2 regularization behavior side-by-side
3. **Identify** which features are most important for predicting churn
4. **Understand** how regularization strength affects model interpretability

### Input Data

- **Dataset**: Telecom churn data (`data/telecom_churn.csv`)
- **Target**: Customer churn (0 = stayed, 1 = churned)
- **Features**: Demographics, account info, services, support calls

### Output

1. `regularization_path.png` — Side-by-side visualization of L1 vs L2 coefficient paths
2. `regularization_path_annotated.png` — L1 path with feature annotations
3. Analysis of which features are driven to zero first

---

## Configuration Files

### `pyproject.toml`

Modern Python project configuration file that defines:

```toml
[project]
name = "regularization-explorer"
version = "1.0.0"
requires-python = ">=3.9"
dependencies = [
    "numpy>=1.24.0",      # Numerical computing
    "pandas>=2.0.0",      # Data manipulation
    "matplotlib>=3.7.0",  # Visualization
    "scikit-learn>=1.3.0",# Machine learning
    "jupyter>=1.0.0",     # Notebook environment
]
```

#### Why This Format?

- **Modern standard**: Replaces `setup.py` and `requirements.txt`
- **Single file**: All configuration in one place
- **Tool agnostic**: Works with pip, uv, poetry, hatch

### `.gitignore`

Excludes files that should not be versioned:

| Category | What's Ignored |
|----------|----------------|
| Python bytecode | `__pycache__/`, `*.pyc`, `*.pyo` |
| Virtual environments | `.venv/`, `venv/`, `env/` |
| Jupyter checkpoints | `.ipynb_checkpoints/` |
| IDE settings | `.vscode/`, `.idea/` |
| Testing artifacts | `.pytest_cache/`, `.coverage` |
| OS files | `.DS_Store`, `Thumbs.db` |

---

## Project Structure

```
m5-Stretch-Regularization-Explorer/
├── README.md                       # Project summary
├── PROJECT_CONFIG.md               # This file — detailed configuration
├── pyproject.toml                  # Project dependencies and build config
├── .gitignore                      # Files to exclude from version control
├── regularization_explorer.ipynb   # Main analysis notebook
├── regularization_path.png         # Primary visualization
├── regularization_path_annotated.png  # Annotated L1 path
└── data/
    └── telecom_churn.csv           # Dataset
```

---

## Installation & Setup

### Prerequisites

- Python 3.9 or higher
- pip or uv package manager

### Setup Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd m5-Stretch-Regularization-Explorer
   ```

2. **Create virtual environment**
   ```bash
   python -m venv .venv
   source .venv/bin/activate  # Linux/macOS
   # or: .venv\Scripts\activate  # Windows
   ```

3. **Install dependencies**
   ```bash
   pip install -e .
   # or: pip install numpy pandas matplotlib scikit-learn jupyter
   ```

4. **Run the notebook**
   ```bash
   jupyter notebook regularization_explorer.ipynb
   ```

---

## Technical Details

### Regularization Parameter C

The parameter `C` is the **inverse** of regularization strength:

- **Small C** (e.g., 0.001) → Strong regularization → Coefficients shrink toward zero
- **Large C** (e.g., 100) → Weak regularization → Coefficients can grow larger

### Values Used

```python
import numpy as np
C_values = np.logspace(-3, 2, 20)  # 20 values from 0.001 to 100
```

This logarithmic spacing ensures we capture behavior across multiple orders of magnitude.

### Solver Choice

We use `solver='liblinear'` because:

- Compatible with both L1 and L2 penalties
- Efficient for small to medium datasets
- Well-documented and stable

### Feature Preprocessing

| Feature Type | Transformation |
|--------------|----------------|
| Numerical | `StandardScaler()` (mean=0, std=1) |
| Categorical | `OneHotEncoder(drop='first')` (avoid multicollinearity) |
| Binary | Passed through unchanged |

---

## Expected Results

### L1 Regularization Path

- Coefficients become **exactly zero** for less important features
- Features enter the model **sequentially** as C increases
- Clear ranking of feature importance

### L2 Regularization Path

- Coefficients **shrink smoothly** toward zero
- No coefficients become exactly zero
- All features contribute to predictions

### Feature Importance Ranking

Based on the analysis, features enter the L1 model in this order:

1. **tenure** — Most predictive of churn
2. **contract_type** — Contract duration matters
3. **monthly_charges** — Pricing impacts churn
4. ... (other features enter later or stay zero)

---

## Troubleshooting

### Common Issues

| Issue | Solution |
|-------|----------|
| `ModuleNotFoundError` | Run `pip install -e .` |
| Plot not displaying | Ensure matplotlib is installed |
| Convergence warnings | Increase `max_iter` in LogisticRegression |
| Jupyter not found | Run `pip install jupyter` |

### Getting Help

If you encounter issues:

1. Check Python version: `python --version` (need 3.9+)
2. Verify dependencies: `pip list`
3. Reinstall: `pip install --force-reinstall -e .`

---

## License

This project is for educational purposes as part of Module 5 Week A coursework.
