# Machine Learning-Based Virtual Screening of *Nigella sativa* Phytochemicals for Antidiabetic Drug Discovery

## Overview

This project explores the application of machine learning and molecular docking for the computational screening of bioactive phytochemicals from *Nigella sativa* (black seed) against diabetes-related protein targets.

The workflow combines publicly available bioactivity data, molecular fingerprint-based machine learning models, phytochemical screening and structure-based molecular docking to investigate potential candidate compounds for further research.

**This is an entirely in silico research project. The computational findings are exploratory and have not been experimentally validated.**

## Objectives

- Collect and curate bioactivity data from ChEMBL for selected diabetes-related targets.
- Develop machine learning regression models to predict compound activity using pIC50 values.
- Generate molecular fingerprints using RDKit.
- Screen *Nigella sativa* phytochemicals against trained models.
- Perform molecular docking of selected compounds against target protein structures.
- Compare machine learning predictions with docking results.

## Methodology

### 1. Bioactivity Data Collection

Bioactivity datasets were collected from ChEMBL for:

- DPP-4 — CHEMBL284
- PPARγ — CHEMBL235
- α-glucosidase-related datasets — exploratory analysis

The data were curated using activity measurements, molecular structures and SMILES representations.

### 2. Molecular Feature Generation

RDKit was used to generate Morgan fingerprints:

- Radius: 2
- Fingerprint size: 2048 bits

Experimental IC50 values were converted into pIC50 values for regression modelling.

### 3. Machine Learning Modelling

Random Forest and XGBoost regression models were investigated to predict pIC50 values.

Model evaluation included cross-validation and paper-grouped validation to examine generalization across different literature sources.

### 4. Phytochemical Screening

A library of 269 *Nigella sativa* phytochemicals was assembled using IMPPAT-derived compound information.

The trained target-specific models were used to prioritize compounds for further computational investigation.

### 5. Molecular Docking

Selected phytochemicals were subjected to molecular docking using AutoDock Vina.

Protein structures used:

- DPP-4: PDB ID 3W2T
- PPARγ: PDB ID 6MS7

Docking results were examined alongside machine learning predictions to support computational prioritization.

## Results

The paper-grouped validation results were:

| Target | Paper-split R² |
|---|---:|
| DPP-4 | 0.508 |
| PPARγ | 0.290 |
| α-glucosidase | -0.158 |

The DPP-4 model showed the strongest generalization among the evaluated targets.

The PPARγ model showed more limited predictive performance. The α-glucosidase model did not demonstrate adequate generalization and was therefore excluded from the final virtual screening workflow.

Detailed evaluation metrics, prediction files and visualizations are available in the `results/` directory.

## Repository Structure

```text
nigella-sativa-ml-drug-discovery/
│
├── data/
│   └── docking/
│       ├── configs/
│       ├── ligands/
│       ├── ligands_pdbqt/
│       ├── receptors/
│       ├── redock/
│       └── results/
│
├── notebooks/
│   ├── 01_V2_DPP4_data_collection.ipynb
│   ├── 02_V2_DPP4_features_and_baseline.ipynb
│   ├── 03_AlphaGlucosidase_data.ipynb
│   ├── 04_Nigella_library_and_screening.ipynb
│   ├── 05_PPARgamma_data.ipynb
│   └── archive/
│
├── results/
│
├── .gitignore
├── requirements.txt
└── README.md
```

## Technologies Used

- Python
- RDKit
- ChEMBL Web Resource Client
- Pandas and NumPy
- Scikit-learn
- XGBoost
- Matplotlib and Seaborn
- Jupyter Notebook
- AutoDock Vina

## Reproducibility

The notebooks contain the main data collection, preprocessing, feature generation, modelling and screening workflows.

To explore the project:

1. Clone this repository.
2. Set up a compatible Python environment.
3. Install the required Python dependencies.
4. Run the notebooks in the appropriate workflow order.
5. Regenerate model outputs before running downstream screening steps where required.

Some datasets are not included in the repository and must be obtained or regenerated from their respective sources. Molecular docking also requires the appropriate docking software and prepared input structures.

## Limitations

- Model performance varies across protein targets.
- Paper-grouped validation indicates limited generalization for some targets.
- The α-glucosidase model was not used for final screening due to inadequate predictive performance.
- Molecular docking scores are computational estimates and do not establish experimental binding affinity.
- No in vitro, in vivo or clinical validation has been performed.

## Data Sources

- [ChEMBL Database](https://www.ebi.ac.uk/chembl/)
- [IMPPAT Database](https://cb.imsc.res.in/imppat/)
- [RCSB Protein Data Bank](https://www.rcsb.org/)

## Disclaimer

This project is intended for academic and research purposes. The predicted activities and docking results should not be interpreted as evidence of therapeutic efficacy or clinical suitability.

## Author

**Wasif Ali**

GitHub: [Wasif-06](https://github.com/Wasif-06)

Project Repository: [nigella-sativa-ml-drug-discovery](https://github.com/Wasif-06/nigella-sativa-ml-drug-discovery)