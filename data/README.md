# Dataset

This project uses a hospital patient satisfaction dataset containing information about patient experiences and satisfaction indicators.

The original CSV file is **not included in this GitHub repository** because the file is approximately 191 MB and exceeds GitHub's standard individual file size limit.

## Dataset File

The R analysis expects the following file:

```text
cms_hospital_patient_satisfaction_2016_redesigned_v2.csv
```

Place the dataset directly inside this `data/` directory:

```text
data/
└── cms_hospital_patient_satisfaction_2016_redesigned_v2.csv
```

## Reproducing the Analysis

After obtaining the dataset from its original source:

1. Place the CSV file inside this directory.
2. Ensure the filename exactly matches the filename above.
3. Run the analysis from the project root:

```bash
Rscript scripts/Ordinal_Logistic_Regression.R
```

The generated model outputs will be saved in the `results/` directory.
