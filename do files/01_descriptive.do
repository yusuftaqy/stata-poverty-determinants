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