	*******************************************************
* PROJECT  : Poverty Panel – Indonesia Districts 2011–2018
* PURPOSE  : Cleaning, analysis, and exporting tables
* AUTHOR   : Yusuf Taqy Mubarak
* DATE     : 26/11/2025
*******************************************************

clear all
set more off

*------------------------------------------------------
* 0. SET WORKING DIRECTORY
*------------------------------------------------------
cd "C:\Taqy\Portofolio\Stata Project"

* Buat folder output kalau belum ada
capture mkdir "outputs"
capture mkdir "outputs\tables"

*------------------------------------------------------
* 1. IMPORT & CLEANING DATA
*------------------------------------------------------

* 1.1 Import CSV asli
import delimited using "econ_data_set_07.csv", clear

* 1.2 Keep variabel yang diperlukan
keep fips year district pov mys unemp gdpgr shr_ind gdi gdp

* 1.3 Rename ke nama yang lebih jelas
rename pov        poverty_rate
rename mys        school_years
rename unemp      unemployment_rate
rename gdpgr      gdp_growth
rename shr_ind    industry_share
rename gdi        gdi_index
rename gdp        gdp_total
rename district   district_name
rename fips       district_id

* 1.4 Drop observasi yang missing di variabel kunci
drop if missing(poverty_rate, school_years, unemployment_rate, ///
gdp_growth, industry_share, gdi_index, gdp_total)

* 1.5 Set struktur panel
xtset district_id year

* Simpan versi bersih
save "poverty_panel_clean.dta", replace

*------------------------------------------------------
* 2. MUAT DATA BERSIH
*------------------------------------------------------
use "poverty_panel_clean.dta", clear
xtset district_id year


*------------------------------------------------------
* 3. DESCRIPTIVE STATISTICS  (Appendix: Descriptive statistics)
*------------------------------------------------------

* Descriptive: mean, sd, min, max
estpost summarize poverty_rate school_years unemployment_rate ///
gdp_growth industry_share gdi_index

* Export ke RTF (bagus buat Word) dan TEX (buat LaTeX)
esttab using "outputs\tables\desc_stats.rtf", ///
    cells("mean sd min max") ///
    label replace title("Descriptive Statistics")

esttab using "outputs\tables\desc_stats.tex", ///
    cells("mean sd min max") ///
    label replace title("Descriptive Statistics")

*------------------------------------------------------
* 4. CORRELATION MATRIX (Appendix: Correlation matrix)
*------------------------------------------------------

estpost correlate poverty_rate school_years unemployment_rate ///
                   gdp_growth industry_share gdi_index, matrix

* Export
esttab using "outputs\tables\corr_matrix.rtf", ///
    unstack not noobs label replace title("Correlation Matrix")

esttab using "outputs\tables\corr_matrix.tex", ///
    unstack not noobs label replace title("Correlation Matrix")

*------------------------------------------------------
* 5. MAIN MODELS: FE & RE (Appendix: FE & RE tables)
*------------------------------------------------------

est clear

* 5.1 Fixed Effects (cluster robust) – main model
xtreg poverty_rate school_years unemployment_rate gdp_growth ///
      industry_share gdi_index i.year, fe vce(cluster district_id)
est store FE_robust

* 5.2 Random Effects (cluster robust) – comparison
xtreg poverty_rate school_years unemployment_rate gdp_growth ///
      industry_share gdi_index i.year, re vce(cluster district_id)
est store RE_robust

* 5.3 Export FE & RE ke tabel rapi
esttab FE_robust RE_robust using "outputs\tables\fe_re_models.rtf", ///
      se b(3) se(3) r2 ar2 star(* 0.10 ** 0.05 *** 0.01) ///
      label replace title("Fixed Effects and Random Effects Models")

esttab FE_robust RE_robust using "outputs\tables\fe_re_models.tex", ///
      se b(3) se(3) r2 ar2 star(* 0.10 ** 0.05 *** 0.01) ///
      label replace title("Fixed Effects and Random Effects Models")

*------------------------------------------------------
* 6. HAUSMAN TEST (Appendix: Hausman test output)
*------------------------------------------------------

* Hausman harus pakai versi TANPA vce(cluster)
xtreg poverty_rate school_years unemployment_rate gdp_growth ///
      industry_share gdi_index i.year, fe
est store FE

xtreg poverty_rate school_years unemployment_rate gdp_growth ///
      industry_share gdi_index i.year, re
est store RE

hausman FE RE

* NOTE:
* Output hausman paling enak dicapture manual (screenshot)
* atau copy dari Results window ke LaTeX/Word.
* Kalau mau simpan matrix-nya:
matrix H = r(table)
matrix list H

*------------------------------------------------------
* 7. FUNCTIONAL FORM EXTENSIONS
*    (quadratic + interaction, untuk Appendix)
*------------------------------------------------------

est clear

* 7.1 Quadratic (school_years^2) + log GDP
gen school_years_sq = school_years^2
gen ln_gdp_total    = log(gdp_total)

xtreg poverty_rate school_years school_years_sq unemployment_rate ///
      ln_gdp_total gdi_index industry_share i.year, fe vce(cluster district_id)
est store QuadLog

* 7.2 Interaction: unemployment_rate x gdp_growth
gen unemp_gdp_growth = unemployment_rate * gdp_growth

xtreg poverty_rate school_years unemployment_rate gdp_growth ///
      unemp_gdp_growth gdi_index industry_share i.year, fe vce(cluster district_id)
est store Interact

* 7.3 Export functional forms
esttab QuadLog Interact using "outputs\tables\functional_forms.rtf", ///
      se b(3) se(3) r2 ar2 star(* 0.10 ** 0.05 *** 0.01) ///
      label replace title("Functional Form Extensions")

esttab QuadLog Interact using "outputs\tables\functional_forms.tex", ///
      se b(3) se(3) r2 ar2 star(* 0.10 ** 0.05 *** 0.01) ///
      label replace title("Functional Form Extensions")

*------------------------------------------------------
* END OF DO-FILE
* Semua tabel ada di folder: outputs\tables\
*******************************************************
