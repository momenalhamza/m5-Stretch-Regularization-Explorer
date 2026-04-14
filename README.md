# Module 5 Week A — Stretch: Regularization Explorer

## Overview

This project explores how logistic regression coefficients change as regularization strength varies using the telecom churn dataset. The goal is to visualize the regularization path for both **L1** and **L2** penalties and interpret how each regularization method affects feature coefficients.

## Objective

Train `LogisticRegression` models using **20 logarithmically spaced values of C** from **0.001 to 100**, record the coefficient values for each feature, and create a visualization showing how coefficients change across the regularization spectrum.

## Key Findings

### L1 vs L2 Regularization Behavior

| Aspect | L1 (Lasso) | L2 (Ridge) |
|--------|-----------|-----------|
| **Sparsity** | Drives coefficients to exactly zero | Shrinks but rarely zeros coefficients |
| **Feature Selection** | Automatic — eliminates weak features | Retains all features |
| **Path Shape** | Piecewise linear, step-like | Smooth, continuous |
| **Interpretability** | High — clear feature ranking | Moderate — all features contribute |

### Most Important Features (Strongest Predictors of Churn)

These features enter the model first under L1 regularization, indicating high predictive power:

1. **tenure** — Most important predictor
2. **contract_type** (One year / Two year)
3. **monthly_charges**

### Features Driven to Zero First (Weak Predictors)

These features require stronger regularization to become non-zero:

| Feature | First Non-Zero C |
|---------|------------------|
| `has_dependents` | Never enters (stays zero) |
| `payment_method_Electronic check` | 4.83 |
| `senior_citizen` | 2.64 |
| `payment_method_Credit card` | 1.44 |
| `internet_service_No` | 0.43 |
| `total_charges` | 0.43 |

## Files

```
├── README.md                        # Project summary and explanation
├── regularization_explorer.ipynb    # Main Jupyter notebook
├── regularization_path.png          # Final plot showing coefficient trajectories
├── regularization_path_annotated.png # Annotated L1 path (generated in notebook)
└── data/
    └── telecom_churn.csv            # Telecom churn dataset
```

## Methodology

1. **Load and preprocess** the telecom churn dataset
2. **Encode categorical features** using one-hot encoding
3. **Standardize** the feature matrix using `StandardScaler`
4. **Generate 20 values of C** using:
   ```python
   np.logspace(-3, 2, 20)  # 0.001 to 100
   ```
5. **Train separate models** for L1 and L2 penalties using `solver='liblinear'`
6. **Record coefficients** for each feature at each C value
7. **Visualize** the regularization paths

## Visualization

The main plot (`regularization_path.png`) shows:
- **Left panel**: L1 (Lasso) regularization path
- **Right panel**: L2 (Ridge) regularization path
- **X-axis**: C (inverse regularization strength) on log scale
- **Y-axis**: Coefficient value
- **Each line**: One feature's coefficient trajectory

## Interpretation

### L1 (Lasso) Regularization
- Produces **sparse solutions**: many coefficients become exactly zero
- At strong regularization (small C), only the most important features have non-zero coefficients
- Features enter the model progressively as regularization strength decreases (C increases)
- Provides **automatic feature selection** — useful for identifying the most predictive features

### L2 (Ridge) Regularization
- Shrinks coefficients toward zero but rarely makes them exactly zero
- All features typically retain some influence
- More stable coefficient paths (smoother transitions)
- Better for situations where all features have some predictive power

### Practical Implications
- **Use L1** when you want to identify the most important features or reduce model complexity
- **Use L2** when you want to keep all features but reduce overfitting
- The optimal C value can be found through cross-validation

## Requirements

```bash
pip install numpy pandas matplotlib scikit-learn jupyter
```

## Running the Project

### Option 1: Jupyter Notebook
```bash
source .venv/bin/activate
jupyter notebook regularization_explorer.ipynb
```

### Option 2: Run as Python Script
Convert the notebook to a script and run:
```bash
jupyter nbconvert --to script regularization_explorer.ipynb
python regularization_explorer.py
```

## Dataset

The **telecom churn dataset** contains customer information including:
- Demographics: gender, senior_citizen, has_partner, has_dependents
- Account info: tenure, contract_type, payment_method
- Services: internet_service, monthly_charges, total_charges
- Support: num_support_calls
- Target: churned (0 = stayed, 1 = churned)

## Author

Module 5 Week A — Stretch Assignment

## License

This project is for educational purposes.
