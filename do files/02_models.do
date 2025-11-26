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