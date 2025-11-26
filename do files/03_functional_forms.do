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
