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