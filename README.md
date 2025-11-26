
# Determinants of Poverty in Indonesian Districts (2011–2018)
A reproducible econometrics project analyzing the determinants of poverty in Indonesia using STATA.  
This study explores how education, unemployment, industrial structure, economic growth, and gender development shape poverty outcomes at the district level.

---

## 📄 Project Summary
This project uses panel data from **514 districts (2011–2018)** and applies:

- Descriptive statistics  
- Correlation analysis  
- Fixed Effects (FE) model  
- Random Effects (RE) model  
- Hausman specification test  
- Functional form extensions (quadratic, interactions)

Full mini research PDF:  
📎 `docs/Determinant_of_Poverty_MiniResearch.pdf`

---

## 🧠 Main Findings

- **Education significantly reduces poverty**  
- **Gender Development Index strongly predicts poverty reduction**  
- Unemployment, GDP growth, and industrial share show **no significant direct effects**

These results emphasize human capital as the core driver of poverty reduction in Indonesia.

---

## 🛠 Replication Instructions

### **1. Open `master.do`**
This file automatically runs:

- Setup  
- Data cleaning  
- Descriptive statistics  
- Regression models  
- Hausman test  
- Functional form extensions  

### **2. Make sure dataset path is set correctly:**
```stata
cd "your/local/path/stata-poverty-determinants"

📦 Requirements

STATA 14+

👤 Author

Yusuf Taqy Mubarak
Economics & Applied Econometrics

