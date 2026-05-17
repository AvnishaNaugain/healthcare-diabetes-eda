# Healthcare Diabetes EDA 🏥

## Project Overview
Exploratory Data Analysis on the Pima Indians Diabetes Dataset to identify 
key risk factors associated with diabetes using Python, SQL, and Tableau.

## Dataset
- **Source:** Pima Indians Diabetes Database (UCI / Kaggle)
- **Records:** 768 patients
- **Features:** 9 columns (Pregnancies, Glucose, BMI, Age, Insulin etc.)
- **Target:** Outcome (1 = Diabetic, 0 = Non-Diabetic)

## Tools Used
| Tool | Purpose |
|---|---|
| Python (pandas, NumPy) | Data loading, cleaning, analysis |
| Matplotlib & Seaborn | Data visualization |
| SQL Server & SSMS | Database querying & analysis |
| Tableau Public | Interactive dashboard |
| Git & GitHub | Version control |

## Project Structure
healthcare-diabetes-eda/
├── data/
│   ├── diabetes.csv
│   └── diabetes_cleaned.csv
├── notebooks/
│   ├── 01_data_loading_exploration.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_statistical_analysis.ipynb
├── sql/
│   └── analysis_queries.sql
├── dashboard/
│   └── diabetes_dashboard.twbx
├── outputs/
│   ├── outcome_distribution.png
│   ├── boxplots_outliers.png
│   ├── feature_distributions.png
│   ├── diabetic_vs_nondiabetic.png
│   ├── correlation_heatmap.png
│   └── top_features_vs_outcome.png
└── README.md

## Key Findings

### 1. Glucose is the #1 Diabetes Predictor
- Diabetic patients have average glucose of **142** vs **111** for non-diabetic
- Patients with glucose > 125 have **59% diabetes rate** vs only **7%** for normal glucose
- Glucose showed highest correlation with diabetes outcome **(0.49)**

### 2. BMI Strongly Linked to Diabetes
- Obese patients (BMI ≥ 30) have **45.76% diabetes rate**
- Normal BMI patients have only **6.86% diabetes rate**
- **6.7x higher risk** for obese vs normal weight patients

### 3. Age Increases Risk Significantly
- Patients aged 21-30 have **21.6% diabetes rate**
- Patients aged 51-60 have **57.4% diabetes rate**
- Risk nearly **triples** from 20s to 50s

### 4. High Risk Patient Profile
- Patients with High Glucose + Obesity + Age > 40
- **77.9% diabetes rate** — nearly 8 in 10 are diabetic
- This is **3x higher** than the dataset average of 34.9%

## Data Cleaning Steps
- Replaced medically impossible zero values in Glucose, BloodPressure,
  SkinThickness, Insulin and BMI with column medians
- Capped outliers using IQR method — 106 extreme values adjusted
- Zero rows deleted — all 768 records preserved

## Visualizations
![Feature Distributions](outputs/feature_distributions.png)
![Correlation Heatmap](outputs/correlation_heatmap.png)
![Diabetic vs Non-Diabetic](outputs/diabetic_vs_nondiabetic.png)

## Tableau Dashboard
🔗 [View Live Dashboard](https://public.tableau.com/app/profile/avnisha.naugain/vizzes)

## Author
**Avnisha Naugain**
📧 avnishanaugain@gmail.com
🔗 [GitHub](https://github.com/AvnishaNaugain)