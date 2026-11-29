#!/usr/bin/env Rscript
#' FILE: sbi/DESCRIPTION
#' Package: sbi
#' Type: Package
#' Title: R package for the course Statistical Bioinformatics at the University of Potsdam
#' Version: 0.8.1
#' Date: 2026-11-29
#' Author: Detlef Groth
#' Authors@R:c(
#'   person("Detlef","Groth", role=c("aut", "cre"),
#'   email = "dgroth@uni-potsdam.de",
#'   comment=c(ORCID="0000-0002-9441-3978")),
#'   person("Laura", "Schander", role = "ctb", 
#'   email = "laura.schander@uni-potsdam.de")
#'   )
#' Maintainer: Detlef Groth <dgroth@uni-potsdam.de>
#' Description: 
#'    This is a package template for the course Statistical Bioinformatics
#'    at the University of Potsdam which is a course for the Master Bioinformatics.
#'    It contains methods introduced during the lectures and additional
#'    useful functions used at the University summer school Human Biology and
#'    Public Health which are helpful for statistical analysis.
#' URL:  https://github.com/mittelmark/sbi
#' BugReports: https://github.com/mittelmark/sbi/issues
#' Imports: cluster, rpart
#' Suggests: knitr, rmarkdown, showtext, MASS, digest, tcltk, 
#'    png, tools, quantreg, tinytex
#' VignetteBuilder: knitr
#' License: MIT + file LICENSE
#' Language: en-US
#' Encoding: UTF-8
#' NeedsCompilation: no
#' Collate: sbi.R  aaa.R assoc.R assoc_legend.R aggregate2.R angle.R angles_triangle.R
#'     bezier.R bootstrap.R
#'     ba_plot.R barrow.R btable.R berdline.R
#'     cache_image.R cdist.R chr2ord.R ci_plot.R coa.R corr.R corplot.R corrplot.R corvar.R corvars.R  
#'     cohensD.R cohensF.R cohensH.R cohensW.R conf_plot.R
#'     cramersV.R cv.R deg2rad.R  df2md.R dict.R  dpairs.R dpairs_legend.R drop_na.R epsilon_squared.R eta_squared.R 
#'     es_plot.R error_plot.R
#'     file.cat.R file.head.R fmt.R flow.R fscale.R gmean.R hmean.R 
#'     ia_plot.R import.R impute.R input.R intro_NA.R is.dict.R is.outlier.R itemchart.R join_plot.R
#'     kl.R kroki.R kurtosis.R lm_plot.R mds_stress.R mds_plot.R mhist.R mi.R mkdoc.R modus.R pastel.R packageDependencies.R
#'     marrow.R moranI.R nfig.R rfig.R ntab.R rtab.R
#'     pairwise.effect_size.R
#'     pcor.R pcor.test.R
#'     pca_biplot.R pca_corplot.R pca_oncor.R pca_pairs.R pca_plot.R pca_to_data.R pca_variances.R pca_varplot.R
#'     pssim.R
#'     qr_plot.R
#'     rad2deg.R randomize.R ref_score.R ref_table.R report_effsize.R report_pval.R 
#'     shell.R sdata.R sd_pooled.R series_trend.R sem.R shape.R skewness.R smartbind.R
#'     textplot.R ts_data.R ts_plot.R tt_plot.R tt_item.R untab.R venn.R wilcoxR.R
#'     transform.R untransform.R
#'     ni.R pipe.R
#' FILE: sbi/LICENSE
#' YEAR: 2025-2026
#' COPYRIGHT HOLDER: Detlef Groth

#' FILE: sbi/NEWS
#' 2026-11-2X: version 0.8.1
#'    - fix in function sbi$es_plot for colors and adding manual ylim declaration
#'    - adding plasma color palette to pastel function to create red-green blind aware colors
#' 2026-08-17: version 0.8.0
#'    - function sbi_moranI for network clustering detection
#'    - function es_plot for barplot of effect size values
#'    - function ts_data to create to related time series data vectors
#'    - function ts_plot to plot time series data with time points on top
#'    - argument palette for sbi_pastel function with spectral palette
#' 2026-07-24: version 0.7.0
#'    - function sbi_pssim - for pattern similarity to arbitrary patterns
#'    - function sbi_ia_plot - for interactions in a linear model
#'    - function sbi_conf_plot - for plotting a set of means and confidence intervals
#'    - function sbi_ba_plot Bland-Altman - coherence plot
#'    - function sbi_angles_triangle - calculate the angles for a given triangle
#'    - function sbi_series_trend - calculate the trend for the values of a vector
#'    - data set conscripts for Germany from 1885 to 1995 and additional socioeconomic data for that period
#'    - typo fixes with aid of Big Picke model
#'
#' 2026-07-10: version 0.6.0
#'    - support for transform and untransform signed log transformation and
#'      Yeo-Johnson transformation
#'    - removed mtex function
#' 2026-01-20: version 0.4.3
#'    - adding sbi_marrow function
#'    - adding sbi_btable and sbi_barrow function for arrows between blocks
#'    - adding sbi_berdline for drawing ERD diagrams
#' 2026-01-17: version 0.4.2
#'    - adding doc, ellipse and cylinder shape to flow charts and shape function
#'    - adding fstart, fnext, fend shapes for process charts
#' 2025-10-15: version 0.4.1
#'    - fix for kroki service not working by using local installs of
#'      GraphViz dot, plantuml and ditaa first before using kroki
#'    - fix for background color in vignette in code sections
#' 2025-10-09: version 0.4.0
#'    - new function KL divergence sbi_kl
#' 2025-09-23: version 0.3.0
#'    - new function sbi_error_plot
#'    - new function sbi_mtex to display LaTeX equations
#' 2025-09-18: version 0.2.1
#'    - fix main.cex to cex.main in vignette
#' 2025-09-17: Version 0.2.0
#'    - new commands nfig, rfig, ntab, rtab for figure and 
#'      table numbering and referencing
#'    - new command mtex for create LaTeX equations as png documents
#'    - switching from extrafont in vignette to showtext
#'    - adding timetable functions tt_plot and tt_item
#' 2025-09-01: Version 0.1.2
#'    - fixing issue with girls / boys order in ref_table
#' 2025-07-12:
#'    - adding cdc references for weight
#' 2025-07-10: Version 0.1.0
#'    - adding methods qr_plot and randomize
#'    - adding new MUAC references from Ado et. al. 2017
#' 2025-07-09: Version 0.0.9
#'    - fixes a bug in the sbi$ref_score function.
#' 2025-07-09: Version 0.0.8
#'    - adding methods sbi$ref_score and sbi$ref_table
#'      and sbi$assoc_legend   
#' 2025-07-08: Version 0.0.7
#'    - adding sd_pooled method
#'    - adding ci_plot method
#'    - extending cohensD to return matrices of pairwise groups
#' 2025-07-07: Version 0.0.6 
#'    - adding mds_plot function
#'    - improving pca_biplot with automatic 5 percent margin
#'    - renaming etaSquared and epsilonSquared to eta_squared and epsilon_squared
#'    - adding method impute and intro_NA
#' 2024-12-27: Version 0.0.5 - adding itemchart function
#' 2024-11-07: Version 0.0.4 - adding function for pairwise effect sizes
#'
#' 2024-10-07: Version 0.0.3 - many new functions sbi.R from beeproject
#'
#' 2024-09-12: Version 0.0.2 - 4 new functions
#'    - sbi_angle
#'    - sbi_bezier
#'    - sbi_bootstrap
#'    - sbi_cache_image
#'
#' 2024-08-28: Version 0.0.1 - Initial Release
#' TODO:
#'    - barrow: shape bar, circle, none
#'    - barrow: if no object draw to the center, allows arrow around empty fields with two or more barrow calls
#'    - bbox for irregular shapes on the middle of the shape

#' FILE: sbi/NAMESPACE
#' exportPattern("^[[:lower:]]+")
#' export("%>%")
#' export("%ni%")
#' importFrom("stats", "coef", "dist", "density","sd","cor","cor.test","aov","chisq.test","fisher.test","kruskal.test","lm",
#'            "model.frame","predict", "rgamma", "rnorm", "runif", "spline",
#'            "aggregate","prop.test","t.test", "formula", "na.omit", "pnorm", "prcomp",
#'            "residuals",
#'            "qnorm", "wilcox.test","cov", "qchisq", "shapiro.test")
#' importFrom("graphics", "axTicks","barplot","boxplot", "grid","hist","legend","mtext",
#'            "pairs", "par","polygon", "strwidth",
#'             "arrows", "lines", "text", "title", "rect", "plot", "axis", "box",
#'            "abline","points")
#' importFrom("grDevices", "col2rgb", "hcl.colors","rgb","png","dev.off")
#' importFrom("utils","head","read.table","installed.packages","URLencode", "download.file")
#' importFrom("tools","package_dependencies")
###' importFrom("digest","digest")
#'
#' FILE: sbi/inst/files/decathlon.tab
#' 100	long	shot	high	400	110	disq	pole	jave	1500
#' 1	32	7.43	15.48	2.27	29.4479	26.1732	49.28	4.7	61.32	20.0781
#' 2	33.1187	7.45	14.97	1.97	30.1824	27.3859	44.36	5.1	61.76	19.7788
#' 3	32.2004	7.44	14.2	1.97	29.8198	26.7387	43.66	5.2	64.16	20.5167
#' 4	33.8983	7.38	15.02	2.03	29.3518	26.9022	44.8	4.9	64.04	18.9401
#' 5	32.6679	7.43	12.92	1.97	30.3541	27.5	41.2	5.2	57.46	21.0411
#' 6	33.241	7.72	13.58	2.12	29.789	27.9267	43.06	4.9	52.18	19.703
#' 7	32.2004	7.05	14.12	2.06	29.1852	27.5191	41.68	5.7	61.6	18.544
#' 8	32.5792	6.95	15.34	2	29.8693	27.5766	41.32	4.8	63	20.3114
#' 9	32.287	7.12	14.52	2.03	29.2981	27.0123	42.36	4.9	66.46	20.0282
#' 10	32.057	7.28	15.25	1.97	29.6296	26.8293	48.02	5.2	59.48	18.478
#' 11	32.9068	7.45	15.34	1.97	28.8346	27.7895	41.86	4.8	66.64	18.25
#' 12	32.2004	7.34	14.48	1.94	29.3758	26.2078	42.76	4.7	65.84	21.033
#' 13	32.6679	7.29	12.92	2.06	29.8569	26.506	39.54	5	56.8	20.9424
#' 14	32.7571	7.37	13.61	1.97	30.1066	26.9388	43.88	4.3	66.54	20.0766
#' 15	32.6383	7.45	14.2	1.97	29.4238	25.6477	41.66	4.7	64	20.1884
#' 16	32.4617	7.08	14.51	2.03	28.8635	26.793	43.2	4.9	57.18	20.1087
#' 17	31.4136	6.75	16.07	2	28.0811	24.6575	50.66	4.8	72.6	17.856
#' 18	31.115	7	16.6	1.94	28.8925	26.4	46.66	4.9	60.2	18.8785
#' 19	32.5203	7.04	13.41	1.94	30.0188	26.4706	40.38	4.5	51.5	20.5785
#' 20	33.0579	7.07	15.84	1.79	28.9855	25.7477	45.32	4.9	60.48	19.4356
#' 21	31.25	7.36	13.93	1.94	28.8058	25.3197	38.82	4.6	67.04	20.2687
#' 22	31.3316	7.02	13.8	2.03	28.4585	26.0184	39.08	4.7	60.92	20.5378
#' 23	31.6344	7.08	14.31	2	28.6624	26.4529	46.34	4.4	55.68	19.8034
#' 24	31.8584	6.97	13.23	2.15	28.8115	25.7477	38.72	4.6	54.34	19.4356
#' 25	32.7273	7.23	13.15	2.03	28.9564	26.4706	38.06	4.5	52.82	18.9095
#' 26	31.7741	6.83	11.63	2.06	29.7705	25.731	37.52	4.6	55.42	19.9948
#' 27	32.4324	6.98	12.69	1.82	29.6114	26.1732	38.04	4.7	49.52	20.6186
#' 28	31.2772	7.01	14.17	1.94	28.147	26.087	45.84	4.6	56.28	17.8118
#' 29	31.9716	6.9	12.41	1.88	29.8507	25.3684	38.02	4.4	52.68	19.8486
#' 30	31.3043	7.09	12.94	1.82	29.2267	25.4499	42.32	4.5	53.5	18.3767
#' 31	31.4961	6.22	13.98	1.91	28.0976	24.937	46.18	4.6	57.84	18.3057
#' 32	31.3862	6.43	12.33	1.94	28.6282	26.4	38.72	4	57.26	18.3849
#' 33	31.115	7.19	10.27	1.91	28.3968	24.4444	34.36	4.1	54.94	20.0015
#' FILE: sbi/inst/files/conscripts.tab
#' year	height	infmort	birthrate	BIP	GINI	meat	segment
#' 1885	165.81	223	4.7	2248.3	0.404	44	1
#' 1886	165.98	242	4.7	2287	0.403	44	1
#' 1887	165.6	227	4.7	2407	0.405	44	1
#' 1888	166.11	215	4.7	2426.8	0.403	44	1
#' 1889	166.07	223	4.7	2448.4	0.404	44	1
#' 1890	166.17	223	4.7	2490.6	0.404	44	1
#' 1891	165.81	216	4.6	2533.4	0.404	44	1
#' 1892	166.37	227	4.6	2577	0.404	44	1
#' 1893	166.18	220	4.6	2666.4	0.404	44	1
#' 1894	166.55	209	4.6	2712.3	0.406	44	1
#' 1895	165.95	226	4.6	2758.9	0.404	44	1
#' 1896	166.6	198	4.6	2806.4	0.404	44	1
#' 1897	166.37	218	4.6	2854.7	0.404	44	1
#' 1898	166.46	208	4.6	2903.8	0.408	44	1
#' 1899	166.5	213	4.6	2953.7	0.403	44	1
#' 1900	166.8	225	4.6	3004.5	0.405	45	1
#' 1901	166.7	207	4.2	2953.7	0.408	45	1
#' 1902	166.9	183	4.2	2879.1	0.407	45	1
#' 1903	167	204	4.2	3108.8	0.405	45	1
#' 1904	166.9	196	4.2	3108.8	0.404	45	1
#' 1905	166.9	205	4.2	3108.8	0.404	45	1
#' 1906	166.8	185	4.2	3162.3	0.403	45	1
#' 1907	166.7	176	4.2	3216.7	0.409	46.7	1
#' 1908	166.7	178	4.2	3244.2	0.409	46.7	1
#' 1909	166.8	170	4.2	3272	0.408	46.7	1
#' 1910	166.8	162	4	3300	0.406	46.7	1
#' 1911	167.2	192	3.9	3328.3	0.403	46.7	1
#' 1912	167.2	147	3.9	3533	0.4	46.7	1
#' 1913	167.3	163	3.9	3593.8	0.396	46.7	1
#' 1914	166.8	176	3.9	3244.2	0.402	46.7	1
#' 1915	166.98	161	2.9	2928.6	0.454	35	1
#' 1916	167.54	151	2.1	2903.8	0.489	16	1
#' 1917	168.02	161	2	2928.6	0.489	16	NA
#' 1918	169.03	171	2	2979	0.511	10	NA
#' 1919	168.66	157	2.3	2666.4	0.499	NA	2
#' 1920	168.96	144	3.4	2806.4	0.48	NA	2
#' 1921	169.62	146	2.7	3004.5	0.474	NA	2
#' 1922	168.96	124.3	2.4	3216.7	0.423	NA	2
#' 1923	169.22	123.3	2.3	2758.9	0.383	NA	2
#' 1924	169.91	119.45	2.2	3108.8	0.404	NA	2
#' 1925	170.32	110.75	2.3	3533	0.345	NA	2
#' 1926	170.61	101	2.2	3503	0.329	45	2
#' 1927	170.71	96.1	2.1	3814.9	0.314	45	2
#' 1928	171.11	92.2	2.1	4049.6	0.302	45	2
#' 1929	171.01	95.1	2	3981.1	0.29	45	2
#' 1930	170.96	88.3	1.9	3847.6	0.287	45	2
#' 1931	171.3	81.6	1.8	3624.6	0.291	45	2
#' 1932	170.94	79.6	1.7	3385.6	0.305	45	2
#' 1933	171.48	77.7	1.7	3624.6	0.306	45	2
#' 1934	170.77	74.8	2	3782.5	0.315	45	NA
#' 1935	170.18	68.9	2.1	4119.2	0.327	45	NA
#' 1936	170.01	66.0	2.2	4410.1	0.341	45	NA
#' 1937	170.16	63.1	2.2	4681.3	0.355	45	NA
#' 1938	170.48	62.1	2.3	5011.9	0.37	46.2	NA
#' 1939	171.32	65.0	2.4	5275	0.383	41.7	NA
#' 1940	171.31	65.0	2.5	5185.8	0.389	38.9	NA
#' 1941	171.27	65.0	2.3	5458	0.393	32.6	NA
#' 1942	171.63	67	1.9	5647.4	0.4	31.2	NA
#' 1943	170.98	72.8	1.9	5793.8	0.402	28.2	NA
#' 1944	170.97	NA	1.8	5098.1	0.4	28.2	NA
#' 1945	170.6	NA	1.4	3328.3	0.403	NA	NA
#' 1946	171.08	98.0	1.7	2267.5	0.413	20	NA
#' 1947	171	92.2	1.8	2448.4	0.416	10	3
#' 1948	171.22	74.8	1.9	3056.2	0.415	NA	3
#' 1949	171.99	67	2.1	3473.3	0.425	NA	3
#' 1950	172.31	51.1	2	3913.7	0.396	NA	3
#' 1951	173.07	49.5	2.1	4298.7	0.396	NA	3
#' 1952	173.21	47.9	2.1	4681.3	0.373	NA	3
#' 1953	173.55	46.4	2	5098.1	0.359	NA	3
#' 1954	173.82	44.8	2.1	5551.9	0.342	NA	3
#' 1955	174	43.2	2.1	5843.4	0.336	NA	3
#' 1956	174.01	41.7	2.3	6046.2	0.322	NA	3
#' 1957	174.23	40.1	2.3	6256	0.308	NA	3
#' 1958	174.03	38.5	2.3	6363.6	0.296	NA	3
#' 1959	174.24	36.9	2.3	6584.4	0.282	57	3
#' 1960	174.5	35.2	2.4	7170.6	0.285	NA	3
#' 1961	174.88	33.6	2.4	7676.9	0.256	64.6	3
#' 1962	175	31.9	2.4	8079.9	0.258	65.7	3
#' 1963	175.15	30.2	2.5	8360.3	0.244	65.5	3
#' 1964	175.2	28.7	2.5	8504.1	0.225	66.4	3
#' 1965	175.13	27.2	2.5	8650.4	0.226	68.4	3
#' 1966	175.19	25.7	2.5	8724.5	0.198	68.4	3
#' 1967	175.43	24.1	2.5	9027.3	0.193	70	3
#' 1968	175.5	22.6	2.3	9420.5	0.192	74.6	3
#' 1969	175.95	22.2	2.2	9664.6	0.175	75.3	3
#' 1970	176.08	21.9	2	10000	0.17	79.2	3
#' 1971	176.25	21.5	2	10347	0.17	82.1	3
#' 1972	176.62	21.2	1.7	10525	0.155	83.5	3
#' 1973	176.8	20.8	1.5	10797.8	0.174	83.5	3
#' 1974	177.2	19.7	1.5	11077.6	0.174	86.7	4
#' 1975	177.39	18.7	1.5	11364.6	0.196	87.8	4
#' 1976	177.28	17.6	1.5	11961.3	0.192	NA	4
#' 1977	177.64	16.6	1.5	12271.3	0.189	87.4	4
#' 1978	177.86	15.5	1.5	12805.8	0.185	NA	4
#' 1979	178.16	14.6	1.5	12915.5	0.192	88.5	4
#' 1980	178.36	13.7	1.5	12915.5	0.196	92.4	4
#' 1981	178.38	12.8	1.5	12915.5	0.2	NA	4
#' 1982	178.69	11	1.5	12805.8	0.219	NA	4
#' 1983	178.97	11.1	1.4	12805.8	0.264	94	4
#' 1984	178.93	10.5	1.4	13250.2	0.283	NA	4
#' 1985	179.16	10.0	1.4	13593.6	0.268	96.3	4
#' 1986	179.31	9.4	1.4	13710	0.26	NA	4
#' 1987	179.42	8.8	1.4	13827.4	0.283	96.7	4
#' 1988	179.5	8.3	1.4	13945.8	0.275	NA	4
#' 1989	179.58	7.8	1.4	14065.3	0.287	94.9	4
#' 1990	179.6	7.4	1.4	14185.7	0.275	96.3	4
#' 1991	179.74	6.9	1.3	14429.8	0.291	96.5	4
#' 1992	179.85	6.4	1.3	14678	0.306	97.9	4
#' 1993	179.83	6.0	1.3	14930.5	0.332	98.3	4
#' 1994	179.84	5.7	1.2	15187.3	0.358	100.1	4
#' 1995	180.08	5.5	1.2	15448.6	0.377	99.9	4
#' FILE: sbi/inst/references/boys-bmi.tab
#' Age	M	L	S
#' 0	13.4069	-0.3053	0.0956
#' 0.25	16.8987	0.0068	0.08495
#' 0.5	17.3422	-0.1913	0.08234
#' 0.75	17.1662	-0.3176	0.08102
#' 1	16.7981	-0.4115	0.08009
#' 1.5	16.1392	-0.5484	0.07873
#' 2	16.0189	-0.6187	0.07785
#' 3	15.5988	-0.3101	0.07931
#' 4	15.3326	-0.3622	0.08238
#' 5	15.1916	-0.6892	0.087
#' 6	15.3062	-0.9921	0.08682
#' 7	15.5	-1.25	0.091
#' 8	15.7	-1.46	0.095
#' 9	16.0	-1.63	0.100
#' 10	16.4	-1.74	0.106
#' 11	16.9	-1.79	0.111
#' 12	17.5	-1.78	0.115
#' 13	18.2	-1.72	0.119
#' 14	19.0	-1.62	0.122
#' 15	19.8	-1.50	0.124
#' 16	20.5	-1.35	0.126
#' 17	21.1	-1.20	0.127
#' 18	21.7	-1.03	0.128
#' FILE: sbi/inst/references/boys-head.tab
#' Age	M	L	S
#' 0.000	34.4618	1	0.03686
#' 0.083	37.2759	1	0.03133
#' 0.167	39.1285	1	0.02997
#' 0.250	40.5135	1	0.02918
#' 0.333	41.6317	1	0.02868
#' 0.417	42.5576	1	0.02837
#' 0.500	43.3306	1	0.02817
#' 0.583	43.9803	1	0.02804
#' 0.667	44.53	1	0.02796
#' 0.750	44.9998	1	0.02792
#' 0.833	45.4051	1	0.0279
#' 0.917	45.7573	1	0.02789
#' 1.000	46.0661	1	0.02789
#' 1.083	46.3395	1	0.02789
#' 1.167	46.5844	1	0.02791
#' 1.250	46.806	1	0.02792
#' 1.333	47.0088	1	0.02795
#' 1.417	47.1962	1	0.02797
#' 1.500	47.3711	1	0.028
#' 1.583	47.5357	1	0.02803
#' 1.667	47.6919	1	0.02806
#' 1.750	47.8408	1	0.0281
#' 1.833	47.9833	1	0.02813
#' 1.917	48.1201	1	0.02817
#' 2.000	48.2515	1	0.02821
#' 2.083	48.3777	1	0.02825
#' 2.167	48.4989	1	0.0283
#' 2.250	48.6151	1	0.02834
#' 2.333	48.7264	1	0.02838
#' 2.417	48.8331	1	0.02842
#' 2.500	48.9351	1	0.02847
#' 2.583	49.0327	1	0.02851
#' 2.667	49.126	1	0.02855
#' 2.750	49.2153	1	0.02859
#' 2.833	49.3007	1	0.02863
#' 2.917	49.3826	1	0.02867
#' 3.000	49.4612	1	0.02871
#' 3.083	49.5367	1	0.02875
#' 3.167	49.6093	1	0.02878
#' 3.250	49.6791	1	0.02882
#' 3.333	49.7465	1	0.02886
#' 3.417	49.8116	1	0.02889
#' 3.500	49.8745	1	0.02893
#' 3.583	49.9354	1	0.02896
#' 3.667	49.9942	1	0.02899
#' 3.750	50.0512	1	0.02903
#' 3.833	50.1064	1	0.02906
#' 3.917	50.1598	1	0.02909
#' 4.000	50.2115	1	0.02912
#' 4.083	50.2617	1	0.02915
#' 4.167	50.3105	1	0.02918
#' 4.250	50.3578	1	0.02921
#' 4.333	50.4039	1	0.02924
#' 4.417	50.4488	1	0.02927
#' 4.500	50.4926	1	0.02929
#' 4.583	50.5354	1	0.02932
#' 4.667	50.5772	1	0.02935
#' 4.750	50.6183	1	0.02938
#' 4.833	50.6587	1	0.0294
#' 4.917	50.6984	1	0.02943
#' 5.000	50.7375	1	0.02946
#' FILE: sbi/inst/references/boys-height.tab
#' Age	M	SD
#' 0	49.8842	1.8931
#' 0.25	61.4292	2.0444
#' 0.5	67.6236	2.1403
#' 0.75	71.9687	2.2433
#' 1	75.7488	2.3762
#' 1.5	82.2587	2.6973
#' 2	87.1161	3.0551
#' 3	96.0835	3.7069
#' 4	103.3273	4.1941
#' 5	109.9638	4.6339
#' 6	115.9509	4.9268
#' 7	121.7	5.3
#' 8	127.3	5.6
#' 9	132.6	6.0
#' 10	137.8	6.4
#' 11	143.1	6.7
#' 12	149.1	7.1
#' 13	156.0	7.4
#' 14	163.2	7.7
#' 15	169.0	7.8
#' 16	172.9	7.8
#' 17	175.2	7.6
#' 18	176.1	7.5
#' FILE: sbi/inst/references/boys-muac.tab
#' Age	M	L	S
#' 1	15.828	-1.2654	0.0607
#' 1.5	16.0192	-1.3434	0.0629
#' 2	16.2009	-1.4215	0.0651
#' 2.5	16.3874	-1.4995	0.0674
#' 3	16.6307	-1.5768	0.0698
#' 3.5	16.8484	-1.652	0.0725
#' 4	17.0558	-1.7238	0.0753
#' 4.5	17.284	-1.7903	0.0784
#' 5	17.4935	-1.8471	0.0818
#' 5.5	17.6331	-1.8902	0.0854
#' 6	17.6969	-1.9179	0.0892
#' 6.5	17.8185	-1.9299	0.0932
#' 7	18.098	-1.9266	0.0973
#' 7.5	18.4327	-1.9084	0.1016
#' 8	18.8214	-1.876	0.1059
#' 8.5	19.1971	-1.8302	0.1101
#' 9	19.5866	-1.7726	0.1142
#' 9.5	20.0158	-1.705	0.118
#' 10	20.4757	-1.6288	0.1214
#' 10.5	20.894	-1.5454	0.1243
#' 11	21.3582	-1.4566	0.1265
#' 11.5	21.8568	-1.3646	0.128
#' 12	22.4244	-1.272	0.1288
#' 12.5	23.0236	-1.1821	0.1289
#' 13	23.6916	-1.0993	0.1282
#' 13.5	24.4146	-1.0268	0.1269
#' 14	25.1483	-0.9653	0.1252
#' 14.5	25.8222	-0.916	0.1231
#' 15	26.4633	-0.8819	0.1209
#' 15.5	27.0597	-0.8635	0.1185
#' 16	27.5911	-0.8579	0.1162
#' 16.5	28.0378	-0.8609	0.1141
#' 17	28.4863	-0.8677	0.1121
#' 17.5	28.9794	-0.8727	0.1103
#' 18	29.4727	-0.8710	0.1086
#' 18.5	29.8809	-0.8587	0.1071
#' 19	30.1808	-0.8343	0.1057
#' 19.5	30.3865	-0.7970	0.1044
#' 20	30.5285	-0.7477	0.1033
#' FILE: sbi/inst/references/boys-muac-old.tab
#' 1	15.828	-1.2654	0.0607
#' 1.5	16.0192	-1.3434	0.0629
#' 2	16.2009	-1.4215	0.0651
#' 3	16.6307	-1.5768	0.0698
#' 4	17.0558	-1.7238	0.0753
#' 5	17.4935	-1.8471	0.0818
#' 6	17.6969	-1.9179	0.0892
#' FILE: sbi/inst/references/boys-weight.tab
#' Age	M	L	S
#' 0	3.3464	0.3487	0.14602
#' 0.25	6.3762	0.1738	0.11727
#' 0.5	7.934	0.1257	0.10958
#' 0.75	8.9014	0.0917	0.10881
#' 1	9.6479	0.0644	0.10925
#' 1.5	10.9385	0.0211	0.11119
#' 2	12.1515	-0.0137	0.11426
#' 3	14.3429	-0.0689	0.12116
#' 4	16.3489	-0.1131	0.12759
#' 5	18.3366	-0.1506	0.13517
#' 6	20.5137	-0.318	0.13372
#' FILE: sbi/inst/references/girls-bmi.tab
#' Age	M	L	S
#' 0	13.3363	-0.0631	0.09272
#' 0.25	16.3574	0.0643	0.09254
#' 0.5	16.9083	-0.1429	0.09036
#' 0.75	16.7406	-0.2725	0.08898
#' 1	16.3568	-0.3667	0.08797
#' 1.5	15.7263	-0.5017	0.0865
#' 2	15.6881	-0.5684	0.08454
#' 3	15.3968	-0.5684	0.08535
#' 4	15.2602	-0.5684	0.09168
#' 5	15.2747	-0.5684	0.09789
#' 6	15.2697	-1.0794	0.10195
#' 7	15.4	-1.26	0.107
#' 8	15.7	-1.39	0.113
#' 9	16.1	-1.47	0.118
#' 10	16.6	-1.49	0.123
#' 11	17.2	-1.46	0.127
#' 12	18.0	-1.40	0.131
#' 13	18.8	-1.32	0.134
#' 14	19.6	-1.23	0.137
#' 15	20.2	-1.13	0.139
#' 16	20.7	-1.04	0.141
#' 17	21.0	-0.94	0.142
#' 18	21.3	-0.85	0.143
#' FILE: sbi/inst/references/girls-head.tab
#' Age	M	L	S
#' 0.000	33.8787	1	0.03496
#' 0.083	36.5463	1	0.0321
#' 0.167	38.2521	1	0.03168
#' 0.250	39.5328	1	0.0314
#' 0.333	40.5817	1	0.03119
#' 0.417	41.459	1	0.03102
#' 0.500	42.1995	1	0.03087
#' 0.583	42.829	1	0.03075
#' 0.667	43.3671	1	0.03063
#' 0.750	43.83	1	0.03053
#' 0.833	44.2319	1	0.03044
#' 0.917	44.5844	1	0.03035
#' 1.000	44.8965	1	0.03027
#' 1.083	45.1752	1	0.03019
#' 1.167	45.4265	1	0.03012
#' 1.250	45.6551	1	0.03006
#' 1.333	45.865	1	0.02999
#' 1.417	46.0598	1	0.02993
#' 1.500	46.2424	1	0.02987
#' 1.583	46.4152	1	0.02982
#' 1.667	46.5801	1	0.02977
#' 1.750	46.7384	1	0.02972
#' 1.833	46.8913	1	0.02967
#' 1.917	47.0391	1	0.02962
#' 2.000	47.1822	1	0.02957
#' 2.083	47.3204	1	0.02953
#' 2.167	47.4536	1	0.02949
#' 2.250	47.5817	1	0.02945
#' 2.333	47.7045	1	0.02941
#' 2.417	47.8219	1	0.02937
#' 2.500	47.934	1	0.02933
#' 2.583	48.041	1	0.02929
#' 2.667	48.1432	1	0.02926
#' 2.750	48.2408	1	0.02922
#' 2.833	48.3343	1	0.02919
#' 2.917	48.4239	1	0.02915
#' 3.000	48.5099	1	0.02912
#' 3.083	48.5926	1	0.02909
#' 3.167	48.6722	1	0.02906
#' 3.250	48.7489	1	0.02903
#' 3.333	48.8228	1	0.029
#' 3.417	48.8941	1	0.02897
#' 3.500	48.9629	1	0.02894
#' 3.583	49.0294	1	0.02891
#' 3.667	49.0937	1	0.02888
#' 3.750	49.156	1	0.02886
#' 3.833	49.2164	1	0.02883
#' 3.917	49.2751	1	0.0288
#' 4.000	49.3321	1	0.02878
#' 4.083	49.3877	1	0.02875
#' 4.167	49.4419	1	0.02873
#' 4.250	49.4947	1	0.0287
#' 4.333	49.5464	1	0.02868
#' 4.417	49.5969	1	0.02865
#' 4.500	49.6464	1	0.02863
#' 4.583	49.6947	1	0.02861
#' 4.667	49.7421	1	0.02859
#' 4.750	49.7885	1	0.02856
#' 4.833	49.8341	1	0.02854
#' 4.917	49.8789	1	0.02852
#' 5.000	49.9229	1	0.0285
#' FILE: sbi/inst/references/girls-height.tab
#' Age	M	SD
#' 0	49.1477	1.8627
#' 0.25	59.8029	2.1051
#' 0.5	65.7311	2.2664
#' 0.75	70.1435	2.4157
#' 1	74.015	2.575
#' 1.5	80.7079	2.9039
#' 2	85.7153	3.2267
#' 3	95.0515	3.8078
#' 4	102.7312	4.3075
#' 5	109.4233	4.7566
#' 6	115.1244	5.1196
#' 7	120.8	5.5
#' 8	126.6	5.8
#' 9	132.5	6.1
#' 10	138.6	6.4
#' 11	145.0	6.6
#' 12	151.2	6.8
#' 13	156.4	6.9
#' 14	159.8	6.9
#' 15	161.7	6.9
#' 16	162.5	6.8
#' 17	162.9	6.7
#' 18	163.1	6.6
#' FILE: sbi/inst/references/girls-muac.tab
#' Age	M	L	S
#' 1	15.4888	-0.6662	0.0618
#' 1.5	15.7878	-0.7745	0.0643
#' 2	16.0462	-0.8818	0.0669
#' 2.5	16.255	-0.9872	0.0696
#' 3	16.4756	-1.0889	0.0725
#' 3.5	16.7231	-1.1849	0.0755
#' 4	16.988	-1.2719	0.0789
#' 4.5	17.2485	-1.3465	0.0825
#' 5	17.4733	-1.4039	0.0863
#' 5.5	17.6657	-1.4409	0.0905
#' 6	17.7761	-1.4566	0.0949
#' 6.5	17.8944	-1.4522	0.0995
#' 7	18.1418	-1.4308	0.1042
#' 7.5	18.472	-1.3962	0.1089
#' 8	18.9023	-1.3518	0.1136
#' 8.5	19.3871	-1.3013	0.118
#' 9	19.8822	-1.2481	0.1221
#' 9.5	20.2857	-1.1956	0.1257
#' 10	20.6871	-1.1488	0.1288
#' 10.5	21.1251	-1.1121	0.1311
#' 11	21.6429	-1.0885	0.1328
#' 11.5	22.213	-1.0791	0.1337
#' 12	22.8495	-1.085	0.1339
#' 12.5	23.4701	-1.1054	0.1334
#' 13	24.0074	-1.1371	0.1325
#' 13.5	24.4522	-1.1767	0.1311
#' 14	24.8291	-1.2223	0.1295
#' 14.5	25.1492	-1.2719	0.1278
#' 15	25.4407	-1.3228	0.126
#' 15.5	25.7045	-1.3721	0.1244
#' 16	25.9214	-1.4169	0.1229
#' 16.5	26.0662	-1.4551	0.1217
#' 17	26.173	-1.4852	0.1206
#' 17.5	26.2504	-1.5066	0.1198
#' 18	26.3489	-1.5209	0.1191
#' 18.5	26.4942	-1.5289	0.1187
#' 19	26.6642	-1.5311	0.1185
#' 19.5	26.8144	-1.5276	0.1185
#' 20	26.9355	-1.5203	0.1187
#' FILE: sbi/inst/references/girls-muac-old.tab
#' Age	M	L	S
#' 1	15.4888	-0.6662	0.0618
#' 1.5	15.7878	-0.7745	0.0643
#' 2	16.0462	-0.8818	0.0669
#' 3	16.4756	-1.0889	0.0725
#' 4	16.988	-1.2719	0.0789
#' 5	17.4733	-1.4039	0.0863
#' 6	17.7761	-1.4566	0.0949
#' FILE: sbi/inst/references/girls-weight.tab
#' Age	M	L	S
#' 0	3.2322	0.3809	0.14171
#' 0.25	5.8458	0.0402	0.12619
#' 0.5	7.297	-0.0756	0.12204
#' 0.75	8.2254	-0.1507	0.12199
#' 1	8.9481	-0.2024	0.12268
#' 1.5	10.2315	-0.2637	0.12309
#' 2	11.4775	-0.2941	0.1239
#' 3	13.8503	-0.3201	0.12919
#' 4	16.0697	-0.3361	0.13884
#' 5	18.2193	-0.3518	0.14821
#' 6	20.1639	-0.5013	0.149
#' FILE: sbi/man/sbi-package.Rd
#' \name{sbi-package}
#' \alias{sbi-package}
#' \title{The sbi-package - methods for Statistical Bioinformatics}
#' \description{The sbi package contains methods used in the course
#'    Statistical Bioinformatics at the University of Potsdam
#'    as well as other useful methods useful in statistical analysis.
#' }
#' \details{
#' Here the list of functions provided by this package:
#' \describe{
#' \item{\link[sbi:sbi_aggregate2]{sbi$aggregate2(x,y,z,FUN=cor,...)}}{Aggregate two variables against one factor variable}
#' \item{\link[sbi:sbi_angle]{sbi$angle(x,y,degree=FALSE)}}{determine the angle between two vectors}
#' \item{\link[sbi:sbi_angles_triangle]{sbi$angles_triangle(A,B,C,degree=FALSE)}}{determine the angles for a triangle}
#' \item{\link[sbi:sbi_assoc]{sbi$assoc(..., shade=TRUE)}}{Create assocplots with residual coloring}
#' \item{\link[sbi:sbi_assoc_legend]{sbi$assoc_legend(pch=15,side="bottom",...)}}{Adds a legend with color codes for the residuals to a assocplot}
#' \item{\link[sbi:sbi_ba_plot]{sbi$ba_plot(x,y,...)}}{Creates a Bland-Altmann plot of the scaled sums of two variables against their difference}
#' \item{\link[sbi:sbi_bezier]{sbi$bezier(p1,p2,p3)}}{create bezier lines using three coordinates}
#' \item{\link[sbi:sbi_barrow]{sbi$barrow(from,to,...)}}{connect btable objects with arrows (plot)}
#' \item{\link[sbi:sbi_berdline]{sbi$berdline(from,to,...)}}{connect btable objects with ERD arrows with crowfoot notation (plot)}
#' \item{\link[sbi:sbi_bootstrap]{sbi$bootstrap(x,FUN=NULL,n=1000,...)}}{perform a resampling for the given data set and function}
#' \item{\link[sbi:sbi_btable]{sbi$btable(pos,...)}}{display table definitions (plot)}
#' \item{\link[sbi:sbi_cache_image]{sbi$cache_image(url,extension="png")}}{create a crc32 image for a downloaded image from the internet if not yet there}
#' \item{\link[sbi:sbi_cdist]{sbi$cdist(x,method="spearman",type="abs")}}{calculate correlation distances}
#' \item{\link[sbi:sbi_chr2ord]{sbi$chr2ord(x,map)}}{convert factors or characters to ordinal numbers}
#' \item{\link[sbi:sbi_coa]{sbi$coa(x,map)}}{co-occurence analysis}
#' \item{\link[sbi:sbi_cohensD]{sbi$cohensD(x,y)}}{Effect size comparing two means}
#' \item{\link[sbi:sbi_cohensF]{sbi$cohensF(x,y)}}{Effect size comparing for an ANOVA}
#' \item{\link[sbi:sbi_cohensH]{sbi$cohensH(x)}}{Effect size for 2x2 contingency tables}
#' \item{\link[sbi:sbi_conf_plot]{sbi$conf_plot(x)}}{Visualize a set of confidence intervals}
#' \item{\link[sbi:sbi_corplot]{sbi$corplot(x, y, col="red", pch=19,...)}}{Visualize a correlation with abline.}
#' \item{\link[sbi:sbi_corr]{sbi$corr(data,method="pearson",use="pairwise.complete.obs")}}{Calculate pairwise correlations for a given data frame or matrix}
#' \item{\link[sbi:sbi_corrplot]{sbi$corrplot(mt,...)}}{Visualize a correlation matrix.}
#' \item{\link[sbi:sbi_corvar]{sbi$corvar(x,r,mean=0,sd=1)}}{create a vector with a given correlation to an other vector}
#' \item{\link[sbi:sbi_corvars]{sbi$corvars(n,r.matrix,mu.vec)}}{create a data frame with a given correlation structure}
#' \item{\link[sbi:sbi_cramersV]{sbi$cramersV(tab)}}{Calculate Cramer's V for a contingency table as an effect size measure.}
#' \item{\link[sbi:sbi_cv]{sbi$cv(x,na.rm=FALSE)}}{Calculate the coefficient of variation.}
#' \item{\link[sbi:sbi_deg2rad]{sbi$deg2rad(x)}}{Convert an angle in degrees to radians.}
#' \item{\link[sbi:sbi_df2md]{sbi$df2md(x, rownames=TRUE, caption="")}}{Convert a data frame or matrix into a Markdown table}
#' \item{\link[sbi:sbi_dict]{sbi$dict(...)}}{Create a dictionary (list with unique keys)}
#' \item{\link[sbi:sbi_dpairs]{sbi$dpairs(...)}}{Improved pairs plot with xyplot, boxplot or assocplot depending on the variable types}
#' \item{\link[sbi:sbi_dpairs_legend]{sbi$dpairs_legend(...)}}{adding legends to pairs and dpairs plots}
#' \item{\link[sbi:sbi_drop_na]{sbi$drop_na(...)}}{remove all rows where any of the given columns contain a NA - so missing values}
#' \item{\link[sbi:sbi_epsilon_squared]{sbi$epsilon_squared(x, y=NULL)}}{Calculate the effect size epsilon-squared for variables of a Kruskal-Wallis test.}
#' \item{\link[sbi:sbi_error_plot]{sbi$error_plot(message, filename)}}{create a png file with an error message}
#' \item{\link[sbi:sbi_es_plot]{sbi$es_plot(x,names=NULL)}}{barplot for effect size values}
#' \item{\link[sbi:sbi_eta_squared]{sbi$eta_squared(x, y=NULL)}}{Calculate the effect size eta-squared for an Anova or a linear model.}
#' \item{\link[sbi:sbi_file.cat]{sbi$file.cat(filename)}}{Displays a file to the terminal, not to stdout.}
#' \item{\link[sbi:sbi_file.head]{sbi$file.head(filename,n=6)}}{Displays the first n lines of a file to the terminal.}
#' \item{\link[sbi:sbi_flow]{sbi$flow(x, y=NULL, z=NULL, ...)}}{Very simple flowcharter to create flow diagrams}
#' \item{\link[sbi:sbi_fmt]{sbi$fmt(str,...)}}{Python like string formatting}
#' \item{\link[sbi:sbi_fscale]{sbi$fscale(x,from=0,to=1)}}{Feature scaling into the given value range}
#' \item{\link[sbi:sbi_gmean]{sbi$gmean(x)}}{geometric mean}
#' \item{\link[sbi:sbi_hmean]{sbi$hmean(x)}}{harmonic mean}
#' \item{\link[sbi:sbi_ia_plot]{sbi$ia_plot(x,y,z)}}{interaction plot for a linear model with a grouping variable}
#' \item{\link[sbi:sbi_import]{sbi$import(basename)}}{load other R files, relative to the current script file}
#' \item{\link[sbi:sbi_impute]{sbi$impute(x,method="rpart",k=5,cor.method="spearman")}}{impute missing values}
#' \item{\link[sbi:sbi_input]{sbi$input(prompt)}}{get input from the user, as well in Rscript files}
#' \item{\link[sbi:sbi_intro_NA]{sbi$intro_NA(x,prop="0.05")}}{introduce missing values into data frames or matrices}
#' \item{\link[sbi:sbi_is.dict]{sbi$is.dict(x)}}{Check if the given object is a dictionary (list with unique keys)}
#' \item{\link[sbi:sbi_is.outlier]{sbi$is.outlier(x)}}{check if a given value within a vector is an outlier}
#' \item{\link[sbi:sbi_itemchart]{sbi$itemchart(labels)}}{visualization of short item lists with 3 to four items}
#' \item{\link[sbi:sbi_kl]{sbi$kl(p,q)}}{calculate Kulback-Leibler divergence}
#' \item{\link[sbi:sbi_kroki]{sbi$kroki(text,type="ditaa",ext="png")}}{create flowcharts using the kroki online tool}
#' \item{\link[sbi:sbi_kurtosis]{sbi$kurtosis(x)}}{fourth central moment of a distribution}
#' \item{\link[sbi:sbi_lm_plot]{sbi$lm_plot(x,y)}}{XY-plot with linear model and the confidence intervals}
#' \item{\link[sbi:sbi_marrow]{sbi$marrow(x,y,...)}}{improved arrow function (plot)}
#' \item{\link[sbi:sbi_mds_plot]{sbi$mds_plot(x,method="euclidean",...)}}{plot a multidimensional scaling (plot)}
#' \item{\link[sbi:sbi_mds_stress]{sbi$mds_stress(d,p=2)}}{determine the Kruskal stress value for a MDS on the given distance matrix with p dimensions (ordination)}
#' \item{\link[sbi:sbi_mhist]{sbi$mhist(x,y)}}{lattice like histogram}
#' \item{\link[sbi:sbi_mi]{sbi$mi(x,y)}}{mutual information for two numerical variables or a binned table}
#' \item{\link[sbi:sbi_mkdoc]{sbi$mkdoc(infile)}}{convert mkdoc documentation to HTML}
#' \item{\link[sbi:sbi_modus]{sbi$modus(catvar)}}{return the most often level in a categorical variable}
#' \item{\link[sbi:sbi_moranI]{sbi$moranI(A,x)}}{effect size for graph clustering of node properties}
#' \item{\link[sbi:sbi_nfig]{sbi$nfig(label)}}{return the current figure number in Markdown documents}
#' \item{\link[sbi:sbi_ntab]{sbi$ntab(label)}}{return the current table number in Markdown documents}
#' \item{\link[sbi:sbi_pastel]{sbi$pastel(n)}}{create up to 20 pastel colors}
#' \item{\link[sbi:sbi_packageDependencies]{sbi$packageDependencies(pkgname)}}{return the dependencies of the given package}
#' \item{\link[sbi:sbi_pairwise.effect_size]{sbi$pairwise.effect_size(x,y=NULL)}}{pairwise effect size measures for more than two factors}
#' \item{\link[sbi:sbi_pca_biplot]{sbi$pca_biplot(x)}}{improved biplot for pca objects (plot)}
#' \item{\link[sbi:sbi_pca_corplot]{sbi$pca_corplot(x)}}{correlation plot for original variables and PCs}
#' \item{\link[sbi:sbi_pca_oncor]{sbi$pca_oncor(x)}}{perform a PCA on a squared (correlation) matrix (stats)}
#' \item{\link[sbi:sbi_pca_pairs]{sbi$pca_pairs(x)}}{improved pairs plot for pca objects (plot)}
#' \item{\link[sbi:sbi_pca_plot]{sbi$pca_plot(x)}}{improved screeplot for pca objects (plot)}
#' \item{\link[sbi:sbi_pca_to_data]{sbi$pca_to_data(pca)}}{transform prcomp PCA objects  back to data (pca, data)}
#' \item{\link[sbi:sbi_pca_variances]{sbi$pca_variances(pca)}}{absolute variance contributions of variables to PC's (pca, data)}
#' \item{\link[sbi:sbi_pca_varplot]{sbi$pca_varplot(pca)}}{PCA variance plot (pca, plot)}
#' \item{\link[sbi:sbi_pcor]{sbi$pcor(x,y,z,method="pearson")}}{partial correlation}
#' \item{\link[sbi:sbi_pcor.test]{sbi$pcor.test(x,y,z,method="pearson")}}{partial correlation test}
#' \item{\link[sbi:sbi_pssim]{sbi$pssim(x,points)}}{pattern similarity matching with arbitary patterns}
#' \item{\link[sbi:sbi_qr_plot]{sbi$qr_plot(x,data)}}{plot quantile regression models}
#' \item{\link[sbi:sbi_randomize]{sbi$randomize(x)}}{randomize column data within matrix or data frame (data)}
#' \item{\link[sbi:sbi_rad2deg]{sbi$rad2deg(x)}}{Convert angle in radian into angle in degree}
#' \item{\link[sbi:sbi_ref_score]{sbi$ref_score(x,age,sex,type)}}{reference score for the given age, sex and type (data)}
#' \item{\link[sbi:sbi_ref_table]{sbi$ref_table(sex,type)}}{reference table for WHO for the given sex and measure type (data)}
#' \item{\link[sbi:sbi_report_effsize]{sbi$report_effsize(x,p.value=NULL)}}{Report the effect size for the given number and p.value}
#' \item{\link[sbi:sbi_report_pval]{sbi$report_pval(p, star=FALSE)}}{Report a p-value with optional stars based on significance thresholds}
#' \item{\link[sbi:sbi_rfig]{sbi$rfig(label)}}{return the figure number for the given label in Markdown documents}
#' \item{\link[sbi:sbi_rtab]{sbi$rtab(label)}}{return the table number for the given label in Markdown documents}
#' \item{\link[sbi:sbi_sd_pooled]{sbi$sd_pooled(x,y)}}{pooled standard deviation for a numerical vector and two or more groups}
#' \item{\link[sbi:sbi_sdata]{sbi$sdata(name)}}{Load small data sets like 'c20' or 'azt'.}
#' \item{\link[sbi:sbi_sem]{sbi$sem(x, na.rm=FALSE)}}{standard error of the mean}
#' \item{\link[sbi:sbi_series_trend]{sbi$series_trend(x, method="spearman",alpha=0.1,n=5)}}{calculate if a series of numbers is going up or down overall}
#' \item{\link[sbi:sbi_shape]{sbi$shape(x,y)}}{Create random polygon shapes centered at given x and y coordinates}
#' \item{\link[sbi:sbi_shell]{sbi$shell(script)}}{Executes a given shell script in text format (Unix only)}
#' \item{\link[sbi:sbi_skewness]{sbi$skewness(x)}}{third central moment of a distribution}
#' \item{\link[sbi:sbi_smartbind]{sbi$smartbind(x,y)}}{Bind two data frames by matching column names, filling in missing columns with NAs.}
#' \item{\link[sbi:sbi_textplot]{sbi$textplot(x,caption=NULL)}}{Display a data frame or matrix in a plot.}
#' \item{\link[sbi:sbi_transform]{sbi$transform(x,method="slog",lambda=NULL)}}{transform data using signed log or Yeo-Johnson transformation}
#' \item{\link[sbi:sbi_ts_data]{sbi$ts_data(n,noise=1,sin=FALSE)}}{create two vectors of related time series data}
#' \item{\link[sbi:sbi_tt_item]{sbi$tt_item(x,y,label)}}{place an item to a timetable plot}
#' \item{\link[sbi:sbi_tt_plot]{sbi$tt_plot(xlabels,ylabels)}}{display a timetable plot ready to take items}
#' \item{\link[sbi:sbi_untab]{sbi$untab(x)}}{expand a contingency table to a data frame one item per row (data)}
#' \item{\link[sbi:sbi_untransform]{sbi$untransform(x,method="slog",lambda=NULL)}}{back transform data transformed before using signed log or Yeo-Johnson transformation}
#' \item{\link[sbi:sbi_venn]{sbi$venn(x)}}{Venn diagram for logical relations between two and three sets (plot)}
#' \item{\link[sbi:sbi_wilcoxR]{sbi$wilcoxR(x)}}{calculate effect size r, for a wilcox test object (effect size, stats)}
#' \item{\link[sbi:sbi_pipe]{lhs \%>\% rhs}}{pipe operator}
#' \item{\link[sbi:sbi_ni]{lhs \%ni\% rhs}}{not in operator}
#' }
#' }
#' \value{returns the result of addition of x and y} 
#' \examples{
#' library(sbi)
#' data(iris)
#' data(swiss)
#' sbi_aggregate2(iris$Sepal.Length, iris$Sepal.Width, iris$Species)
#' lapply(sbi$corr(swiss)[1:2], round, 2)
#' sbi$assoc(margin.table(HairEyeColor, c(1, 2)))
#' sbi$textplot(head(swiss), caption="Table 1: Swiss data first six lines")
#' par(mai=rep(0.1,4))
#' sbi$flow(x = "A1", y = "B2", lab = "Test", type = "rect")
#' } %exend
#' \author{
#' Detlef Groth, University of Potsdam, \email{dgroth@uni-potsdam.de},
#' Laura Schander, University of Potsdam, \email{laura.schander@example.com}
#' }
#'  
#' FILE: sbi/man/sbi.Rd
#' \name{sbi}  
#' \alias{sbi} 
#' \alias{sbi-class} 
#' \title{Environment object with functions for ...} 
#' \description{ 
#' The functions within the sbi environment are functions used in ...
#' }
#' \section{Methods}{ 
#' \itemize{ 
#' \item \code{\link[sbi:sbi_aggregate2]{sbi$aggregate2(x,y,z,FUN=cor,...)}} aggregate two variables against one factor variable
#' \item \code{\link[sbi:sbi_angle]{sbi$angle(x,y, degree=FALSE)}} determine the angle between two vectors
#' \item \code{\link[sbi:sbi_angles_triangle]{sbi$angles_triangle(A,B,C,degree=FALSE)}} determine the angles for a triangle
#' \item \code{\link[sbi:sbi_assoc]{sbi$assoc(..., shade=TRUE)}} Create assocplots with residual coloring
#' \item \code{\link[sbi:sbi_assoc_legend]{sbi$assoc_legend(pch=15,side="bottom",...)}} Adds a legend with color codes for the residuals to a assocplot
#' \item \code{\link[sbi:sbi_ba_plot]{sbi$ba_plot(x,y,...)}} Creates a Bland-Altmann plot of the scaled sums of two variables against their difference
#' \item \code{\link[sbi:sbi_barrow]{sbi$barrow(from,to,...)}} connect btable objects with arrows (plot)
#' \item \code{\link[sbi:sbi_berdline]{sbi$berdline(from,to,...)}} connect btable objects with ERD arrows with crowfoot notation (plot)
#' \item \code{\link[sbi:sbi_bezier]{sbi$bezier(p1,p2,p3)}} create bezier lines using three coordinates
#' \item \code{\link[sbi:sbi_bootstrap]{sbi$bootstrap(x,FUN=NULL,n=1000,...)}} perform a resampling for the given data set and function
#' \item \code{\link[sbi:sbi_btable]{sbi$btable(pos,...)}} display table definitions (plot)
#' \item \code{\link[sbi:sbi_cache_image]{sbi$cache_image(url,extension="png")}} create a crc32 image for a downloaded image from the internet if not yet there
#' \item \code{\link[sbi:sbi_cdist]{sbi$cdist(x,method="spearman",type="abs")}} calculate correlation distances
#' \item \code{\link[sbi:sbi_chr2ord]{sbi$chr2ord(x,map)}} convert factors or characters to ordinal numbers
#' \item \code{\link[sbi:sbi_coa]{sbi$coa(x,map)}} co-occurence analysis 
#' \item \code{\link[sbi:sbi_cohensD]{sbi$cohensD(x,y)}} Effect size comparing two means
#' \item \code{\link[sbi:sbi_cohensF]{sbi$cohensF(x,y)}} Effect size comparing for an ANOVA
#' \item \code{\link[sbi:sbi_cohensH]{sbi$cohensH(x)}} Effect size for 2x2 contingency tables
#' \item \code{\link[sbi:sbi_conf_plot]{sbi$conf_plot(x)}} Visualize a set of confidence intervals
#' \item \code{\link[sbi:sbi_corplot]{sbi$corplot(x, y, col="red", pch=19,...)}} Visualize a correlation with abline.
#' \item \code{\link[sbi:sbi_corr]{sbi$corr(data,method="pearson",use="pairwise.complete.obs")}} calculate pairwise correlations for a given data frame or matrix
#' \item \code{\link[sbi:sbi_corrplot]{sbi$corrplot(mt,...)}} Visualize a correlation matrix.
#' \item \code{\link[sbi:sbi_corvar]{sbi$corvar(x,r,mean=0,sd=1)}} create a vector with a given correlation to an other vector
#' \item \code{\link[sbi:sbi_corvars]{sbi$corvars(n,r.matrix,mu.vec)}} create a data frame with a given correlation structure
#' \item \code{\link[sbi:sbi_cramersV]{sbi$cramersV(tab)}} Calculate Cramer's V for a contingency table as an effect size measure
#' \item \code{\link[sbi:sbi_cv]{sbi$cv(x,na.rm=FALSE)}} Calculate the coefficient of variation
#' \item \code{\link[sbi:sbi_deg2rad]{sbi$deg2rad(x)}} Convert an angle in degrees to radians.
#' \item \code{\link[sbi:sbi_df2md]{sbi$df2md(x, rownames=TRUE, caption="")}} convert a data frame or matrix into a Markdown table  
#' \item \code{\link[sbi:sbi_dict]{sbi$dict(...)}} create a dictionary (list with unique keys)  
#' \item \code{\link[sbi:sbi_dpairs]{sbi$dpairs(...)}} Improved pairs plot with xyplot, boxplot or assocplot depending on the variable types
#' \item \code{\link[sbi:sbi_dpairs_legend]{sbi$dpairs_legend(...)}} adding legends to pairs and dpairs plots
#' \item \code{\link[sbi:sbi_drop_na]{sbi$drop_na(...)}} remove all rows where any of the given columns contain a NA - so missing values
#' \item \code{\link[sbi:sbi_epsilon_squared]{sbi$epsilon_squared(x, y=NULL)}} Calculate the effect size epsilon-squared for variables of a Kruskal-Wallis test.
#' \item \code{\link[sbi:sbi_error_plot]{sbi$error_plot(message, filename)}} create a png file with an error message
#' \item \code{\link[sbi:sbi_es_plot]{sbi$es_plot(x,names=NULL)}} barplot for effect size values
#' \item \code{\link[sbi:sbi_eta_squared]{sbi$eta_squared(x, y=NULL)}} Calculate the effect size eta-squared for an Anova or a linear model.
#' \item \code{\link[sbi:sbi_file.cat]{sbi$file.cat(filename)}} Displays a file to the terminal, not to stdout.
#' \item \code{\link[sbi:sbi_file.head]{sbi$file.head(filename, n=6)}} Displays the first n lines of a file to the terminal.
#' \item \code{\link[sbi:sbi_flow]{sbi$flow(x, y=NULL, z=NULL, ...)}} Create flowcharts with rectangles, arrows, and lines
#' \item \code{\link[sbi:sbi_fmt]{sbi$fmt(str,...)}} Python like string formatting
#' \item \code{\link[sbi:sbi_fscale]{sbi$fscale(x,from=0,to=1)}} Feature scaling into the given value range
#' \item \code{\link[sbi:sbi_gmean]{sbi$gmean(x)}} geometric mean
#' \item \code{\link[sbi:sbi_hmean]{sbi$hmean(x)}} harmonic mean
#' \item \code{\link[sbi:sbi_ia_plot]{sbi$ia_plot(x,y,z)}} interaction plot for a linear model with a grouping variable
#' \item \code{\link[sbi:sbi_import]{sbi$import(basename)}} load other R files, relative to the current script file
#' \item \code{\link[sbi:sbi_impute]{sbi$impute(x,method="rpart",k=5,cor.method="spearman")}} impute missing values
#' \item \code{\link[sbi:sbi_input]{sbi$input(prompt)}} get input from the user, as well in Rscript files
#' \item \code{\link[sbi:sbi_intro_NA]{sbi$intro_NA(x,prop="0.05")}} introduce missing values into data frames or matrices
#' \item \code{\link[sbi:sbi_is.dict]{sbi$is.dict(x)}} check if an object is a dictionary (list with unique keys)
#' \item \code{\link[sbi:sbi_is.outlier]{sbi$is.outlier(x)}} check if a given value within a vector is an outlier
#' \item \code{\link[sbi:sbi_itemchart]{sbi$itemchart(labels)}} visualization of short item lists with 3 to four items
#' \item \code{\link[sbi:sbi_kl]{sbi$kl(p,q)}} calculate Kulback-Leibler divergence
#' \item \code{\link[sbi:sbi_kroki]{sbi$kroki(text,type="ditaa",ext="png")}} create flowcharts using the kroki online tool
#' \item \code{\link[sbi:sbi_lm_plot]{sbi$lm_plot(x,y)}} XY-plot with linear model and the confidence intervals.
#' \item \code{\link[sbi:sbi_marrow]{sbi$marrow(x,y,...)}} improved arrow function (plot)
#' \item \code{\link[sbi:sbi_mds_plot]{sbi$mds_plot(x,method="euclidean",...)}} plot a multidimensional scaling.
#' \item \code{\link[sbi:sbi_mds_stress]{sbi$mds_stress(d,p=2)}} determine the Kruskal stress value for a MDS on the given distance matrix with p dimensions (ordination)
#' \item \code{\link[sbi:sbi_mhist]{sbi$mhist(x,y)}} lattice like histogram
#' \item \code{\link[sbi:sbi_mi]{sbi$mi(x,y)}} mutual information for two numerical variables or a binned table
#' \item \code{\link[sbi:sbi_mkdoc]{sbi$mkdoc(infile)}} convert mkdoc documentation to HTML
#' \item \code{\link[sbi:sbi_modus]{sbi$modus(catvar)}} return the most often level in a categorical variable
#' \item \code{\link[sbi:sbi_moranI]{sbi$moranI(A,x)}} effect size for graph clustering of node properties
#' \item \code{\link[sbi:sbi_nfig]{sbi$nfig(label)}} return the current figure number in Markdown documents
#' \item \code{\link[sbi:sbi_ntab]{sbi$ntab(label)}} return the current table number in Markdown documents
#' \item \code{\link[sbi:sbi_pastel]{sbi$pastel(n)}} create up to 20 pastel colors
#' \item \code{\link[sbi:sbi_packageDependencies]{sbi$packageDependencies(pkgname)}} return the dependencies of the given package
#' \item \code{\link[sbi:sbi_pairwise.effect_size]{sbi$pairwise.effect_size(x,y=NULL)}} pairwise effect size measures for more than two factors
#' \item \code{\link[sbi:sbi_pca_biplot]{sbi$pca_biplot(x)}} improved biplot for pca objects (plot)
#' \item \code{\link[sbi:sbi_pca_corplot]{sbi$pca_corplot(x)}} correlation plot for original variables and PCs (plot)
#' \item \code{\link[sbi:sbi_pca_oncor]{sbi$pca_oncor(x)}} perform a PCA on a squared (correlation) matrix (stats)
#' \item \code{\link[sbi:sbi_pca_pairs]{sbi$pca_pairs(x)}} improved pairs plot for pca objects (plot)
#' \item \code{\link[sbi:sbi_pca_plot]{sbi$pca_plot(x)}} improved screeplot for pca objects (plot)
#' \item \code{\link[sbi:sbi_pca_to_data]{sbi$pca_to_data(pca)}} transform prcomp PCA objects  back to data (pca, data)
#' \item \code{\link[sbi:sbi_pca_variances]{sbi$pca_variances(pca)}} absolute variance contributions of variables to PC's (pca, data)
#' \item \code{\link[sbi:sbi_pca_varplot]{sbi$pca_varplot(pca)}} PCA variance plot (pca, plot)
#' \item \code{\link[sbi:sbi_pcor]{sbi$pcor(x,y,z,method="pearson")}} partial correlation
#' \item \code{\link[sbi:sbi_pcor.test]{sbi$pcor.test(x,y,z,method="pearson")}} partial correlation test
#' \item \code{\link[sbi:sbi_pssim]{sbi$pssim(x,points)}} pattern similarity matching with arbitary patterns
#' \item \code{\link[sbi:sbi_qr_plot]{sbi$qr_plot(x,data)}} plot quantile regression models
#' \item \code{\link[sbi:sbi_randomize]{sbi$randomize(x)}} randomize column data within matrix or data frame (data)
#' \item \code{\link[sbi:sbi_rad2deg]{sbi$rad2deg(x)}} convert angle in radian into angle in degree
#' \item \code{\link[sbi:sbi_ref_score]{sbi$ref_score(x,age,sex,type)}} reference score for the given age, sex and type
#' \item \code{\link[sbi:sbi_ref_table]{sbi$ref_table(sex,type)}} reference table for WHO for the given sex and measure type
#' \item \code{\link[sbi:sbi_report_effsize]{sbi$report_effsize(x,p.value=NULL)}} Report the effect size for the given number and p.value
#' \item \code{\link[sbi:sbi_report_pval]{sbi$report_pval(p, star = FALSE)}} report a p-value with optional stars based on significance thresholds
#' \item \code{\link[sbi:sbi_rfig]{sbi$rfig(label)}} return the figure number for the given label in Markdown documents
#' \item \code{\link[sbi:sbi_rtab]{sbi$rtab(label)}}return the table number for the given label in Markdown documents
#' \item \code{\link[sbi:sbi_sd_pooled]{sbi$sd_pooled(x,y)}} pooled standard deviation for a numerical vector and two or more groups
#' \item \code{\link[sbi:sbi_sdata]{sbi$sdata(name)}} load small data sets like 'c20' or 'azt'.
#' \item \code{\link[sbi:sbi_sem]{sbi$sem(x, na.rm=FALSE)}} standard error of the mean
#' \item \code{\link[sbi:sbi_series_trend]{sbi$series_trend(x, method="spearman",alpha=0.1,n=5)}} calculate if a series of numbers is going up or down overall
#' \item \code{\link[sbi:sbi_shape]{sbi$shape(x,y)}} create random polygon shapes centered at given x and y coordinates
#' \item \code{\link[sbi:sbi_shell]{sbi$shell(script)}} executes a given shell script in text format (Unix only)
#' \item \code{\link[sbi:sbi_smartbind]{sbi$smartbind(x,y)}} bind two data frames by matching columns and filling missing values with NA.
#' \item \code{\link[sbi:sbi_textplot]{sbi$textplot(x,caption=NULL)}} display a small data frame or matrix inside a plot.
#' \item \code{\link[sbi:sbi_transform]{sbi$transform(x,method="slog",lambda=NULL)}} transform data using signed log or Yeo-Johnson transformation (data)
#' \item \code{\link[sbi:sbi_ts_data]{sbi$ts_data(n,noise=1,sin=FALSE)}} create two vectors of related time series data
#' \item \code{\link[sbi:sbi_tt_item]{sbi$tt_item(x,y,label)}} place an item to a timetable plot (plot)
#' \item \code{\link[sbi:sbi_tt_plot]{sbi$tt_plot(xlabels,ylabels)}} display a timetable plot ready to take items (plot)
#' \item \code{\link[sbi:sbi_untab]{sbi$untab(x)}} expand a contingency table to a data frame one item per row (data)
#' \item \code{\link[sbi:sbi_untransform]{sbi$untransform(x,method="slog",lambda=NULL)}} back transform data transformed before using signed log or Yeo-Johnson transformation (data)
#' \item \code{\link[sbi:sbi_venn]{sbi$venn(x)}} Venn diagram for logical relations between two and three sets (plot)
#' \item \code{\link[sbi:sbi_wilcoxR]{sbi$wilcoxR(x)}} calculate effect size r, for a wilcox test object (effect size, stats)
#' \item \code{\link[sbi:sbi_pipe]{lhs \%>\% rhs}} pipe operator
#' \item \code{\link[sbi:sbi_ni]{lhs \%ni\% rhs}} not in operator
#' }
#' } 
#' \examples{ 
#' class(sbi)
#' ls(sbi) ## methods
#' } 

#' FILE: sbi/R/sbi.R
## sbi-environment

sbi=new.env()
sbi$bbox=list() # various block object positions

## Actual code starts
## Functions documentation, protect percent signs % with backslashes \%

#' FILE: sbi/R/aaa.R
.sbi_env <- new.env(parent = emptyenv())
.sbi_env$figs <- list(N=0)
.sbi_env$tabs <- list(N=0)
.sbi_env$tt_xlabs = NULL
.sbi_env$tt_ylabs = NULL

#' FILE: sbi/man/sbi_aggregate2.Rd
#' \name{sbi$aggregate2}
#' \alias{sbi$aggregate2}
#' \alias{sbi_aggregate2}
#' \title{Aggregate two variables against one factor variable}
#' \description{Aggregate two variables (usually numerical) against one factor variable using the given function.}
#' \usage{sbi_aggregate2(x, y, z, FUN = cor, ...)}
#' \arguments{
#'   \item{x}{a numeric vector}
#'   \item{y}{a numeric vector}
#'   \item{z}{a factor vector}
#'   \item{FUN}{a function to apply, default is \code{cor}}
#'   \item{...}{additional arguments to pass to \code{FUN}}
#' }
#' \details{
#' This function splits the data by the factor \code{z} and applies the function \code{FUN}
#' to the two numeric vectors \code{x} and \code{y}. The result is a named numerical vector
#' where names correspond to the levels of \code{z}.
#' }
#' \value{A named numerical vector with results of applying \code{FUN} to each split group.}
#' \examples{
#' data(iris)
#' sbi$aggregate2(iris$Sepal.Length, iris$Sepal.Width, iris$Species)
#' sbi$aggregate2(iris$Sepal.Length, iris$Sepal.Width, iris$Species, FUN = cov)
#' sbi$aggregate2(iris$Sepal.Length, iris$Sepal.Width, iris$Species, FUN = sbi$mi)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/aggregate2.R
sbi$aggregate2 <- function (x, y, z, FUN = cor, ...) {
  return(unlist(lapply(split(data.frame(x = x, y = y), z), function(X) FUN(X[,1], X[,2]))))
}

sbi_aggregate2 = sbi$aggregate2

#' FILE: sbi/man/sbi_angle.Rd
#' \name{sbi$angle}
#' \alias{sbi$angle}
#' \alias{sbi_angle}
#' \title{determine the angle between two vectors}
#' \description{Determine the angle between two vectors either in rad (default) or degrees}
#' \usage{sbi_angle(x, y, degree=FALSE)}
#' \arguments{
#'   \item{x}{numeric vector with x and y positions}
#'   \item{y}{numeric vector with x and y positions}
#'   \item{degree}{should the angle returned in degrees, default: FALSE}
#' }
#' \details{
#'   This function should be used to calculate angles in geometry problems.
#' }
#' \value{angle either in rad or in degrees}
#' \examples{
#' x=c(1,2)
#' y=c(2,1)
#' sbi$angle(x,y)
#' sbi$angle(x,y,degree=TRUE)
#' plot(0,type="n",xlim=c(0,2.2),ylim=c(0,2),xlab="",ylab="")
#' grid()
#' arrows(0,0,x[1],x[2],col="red",lwd=3)
#' arrows(0,0,y[1],y[2],col="blue",lwd=3)
#' text(x[1]+0.1,x[2],"x",col="red",cex=2)
#' text(y[1]+0.1,y[2],"y",col="blue",cex=2)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, 
#' \link[sbi:sbi_deg2rad]{sbi$deg2rad},
#' \link[sbi:sbi_rad2deg]{sbi$rad2deg}.}
#' FILE: sbi/R/angle.R
sbi$angle <- function (x,y,degree=FALSE) {
    euc = function(x) {
        x <- matrix(x, ncol = 1)
        return(sqrt(colSums(x^2)))
    }
    theta <- acos(x %*% y/(euc(x) * euc(y)))
    if (degree) {
        theta <- sbi$rad2deg(theta)
    }
    return(theta[1,1])
}

sbi_angle = sbi$angle

#' FILE: sbi/man/sbi_angles_triangle.Rd
#' \name{sbi$angles_triangle}
#' \alias{sbi$angles_triangle}
#' \alias{sbi_angles_triangle}
#' \title{determine the angles  of a triangle}
#' \description{Determine the angles for a given triangle which is defined by three coordinates in a 2D space.}
#' \usage{sbi_angles_triangle(A, B, C, degree=FALSE)}
#' \arguments{
#'   \item{A}{numeric vector with x and y positions for point A}
#'   \item{B}{numeric vector with x and y positions for point B}
#'   \item{C}{numeric vector with x and y positions for point C}
#'   \item{degree}{should the angle returned in degrees, default: FALSE}
#' }
#' \details{
#'   This function should be used to calculate angles in geometry problems.
#' }
#' \value{angle either in rad or in degrees}
#' \examples{
#' pA <- c(0, 0)
#' pB <- c(1, 0)
#' pC <- c(1, 0.5)
#' sbi$angles_triangle(pA, pB, pC)
#' sbi$angle(pB,pC)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, 
#' \link[sbi:sbi_angle]{sbi$angle},
#' \link[sbi:sbi_deg2rad]{sbi$deg2rad},
#' \link[sbi:sbi_rad2deg]{sbi$rad2deg}.}
#' FILE: sbi/R/angles_triangle.R

sbi$angles_triangle <- function(A, B, C, degree = FALSE) {
  # pA, pB, pC: numeric vectors c(x, y)

  # helper: angle at vertex P formed by points Q and R (i.e., angle Q-P-R)
  angle_at <- function(P, Q, R) {
    v1 <- Q - P
    v2 <- R - P
    cosang <- sum(v1 * v2) / (sqrt(sum(v1^2)) * sqrt(sum(v2^2)))

    # guard against tiny numerical errors pushing cos outside [-1, 1]
    cosang <- max(-1, min(1, cosang))

    ang <- acos(cosang)
    ang
  }

  a <- angle_at(A, B, C) # at A
  b <- angle_at(B, A, C) # at B
  c <- angle_at(C, A, B) # at C

  if (degree) {
    a <- a * 180 / pi
    b <- b * 180 / pi
    c <- c * 180 / pi
  }

  c(angleA = a, angleB = b, angleC = c)
}
sbi_angles_triangle = sbi$angles_triangle

#' FILE: sbi/man/sbi_ba_plot.Rd
#' \name{sbi$ba_plot}
#' \alias{sbi$ba_plot}
#' \alias{sbi_ba_plot}
#' \title{Create a Bland-Altmann Plot for two variables.}
#' \description{
#'   Create a Bland-Altmann for two correlated variables to check their agreement.
#'   This version of the plot, plots the sum of the z-scored data on the x-axis
#'   against the difference on the y-axis.
#' }
#' \usage{sbi_ba_plot(x,y,col=1,plot=TRUE,...)}
#' \arguments{
#'   \item{x}{numerical vector x}
#'  \item{y}{numerical vector y}
#'  \item{col}{color to be used for the plots, either a single color or a vector of colors}
#'  \item{plot}{should we create a plot, if not a list object with the coordinates of the plot will be returned.}
#'  \item{...}{Arguments delegated to the standard \code{plot} function.}
#' }
#' \details{
#'   The Bland-Altman plot shows the agreement between two vectors, so their correlations,
#'   by plotting the difference of the two variables against their sums. This allows
#'   to detect regions of better or worse fits. It was used to check the agreement
#'   between two different types of measurements using medical instruments.
#' }
#' \references{
#'   \itemize{
#'     \item Bland, M,  Altman, D. G.: Measuring agreement in method comparison studies. 
#'      In: Stat Methods Med Res. 8, Jun 1999, S. 135-160.
#'   }
#' }
#' \value{
#'   Creates a Bland-Altman xy-plot and returns an invisible list object
#'   with the following components:
#'   \item{coordinates}{the data coordinates in the Bland-Altman plot.}
#'   \item{pca.scores}{PCA scores of that coordinates.}
#'   \item{pca.rotation}{PCA rotations, loadings for the first PC, if both values are positive, 
#'    the variables are associated in the same direction,
#'   if the have different signs the are negatively associated.}
#'   \item{pc1.importance}{importance of PC1, if high the ellipse is strongly compressed.}
#' }
#' \examples{
#' x=rnorm(100)
#' y=x+rnorm(100)
#' cor(x,y)
#' par(mfrow=c(2,2))
#' sbi$corplot(x,y)
#' sbi$ba_plot(x,y)
#' pca=prcomp(scale(data.frame(x=x,y=y)))
#' summary(pca)
#' pca$rotation
#' y=y*-1
#' sbi$corplot(x,y)
#' sbi$ba_plot(x,y)
#' pca=prcomp(scale(data.frame(x=x,y=y)))
#' summary(pca)
#' pca$rotation
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/ba_plot.R

sbi$ba_plot = function (x,y,col=1,plot=TRUE,...) {
    sx=scale(x)+scale(y);
    sy=scale(x)-scale(y);
    r=cor(x,y)
    pca=prcomp(data.frame(x=sx,y=sy))
    if (plot) {
        plot(sx,sy,
             ylim=c(-4,4),xlim=c(-4,4),xlab="x+y",ylab="x-y",type="n",...)
        grid(lwd=2)
        abline(h=0,lty=2,lwd=1)
        abline(v=0,lty=2,lwd=1)    
        C=cov(data.frame(x=sx,y=sy))  
        d85=qchisq(0.85, df = 2)    
        M=colMeans(data.frame(x=x,y=y)) 
        el=cluster::ellipsoidPoints(C, d85, loc=M) 
        polygon(el,col="grey80",border=NA)
        lines(el,col="grey20",lwd=1.5,lty=2)   
        points(sx,sy,pch=15,col=col)
        title(sprintf("PCA 1: %.2f%%",summary(pca)$importance[2,1]*100))
    }
    invisible(list(coordinates=data.frame(x=sx,y=sy),
                   r=r,
                   pca.scores=pca$x,
                   pca.rotation=pca$rotation,
                   pca.pc1=summary(pca)$importance[2,1]))
}
sbi_ba_plot=sbi$ba_plot

#' FILE: sbi/man/sbi_corr.Rd
#' \name{sbi$corr}
#' \alias{sbi$corr}
#' \alias{sbi_corr}
#' \title{Calculate pairwise correlations for a given data frame or matrix}
#' \description{Calculate pairwise correlations for a given data frame or matrix.}
#' \usage{sbi_corr(data, method = "pearson", use = "pairwise.complete.obs")}
#' \arguments{
#'   \item{data}{A matrix or data frame where the variables are in the columns, NA's are allowed.}
#'   \item{method}{The type of correlation to be determined, either 'pearson', 'spearman', or 'kendall'. Default: 'pearson'.}
#'   \item{use}{How to deal with NA's. Default: 'pairwise.complete.obs'.}
#' }
#' \details{
#'   This function calculates pairwise correlations for each combination of variables in the given data frame or matrix.
#'   The method for calculating correlation can be specified, and the handling of missing values can be controlled using the \code{use} argument.
#' }
#' \value{
#'   A list with the following components:
#'   \item{estimate}{A matrix of correlation values.}
#'   \item{p.value}{A matrix of p-values corresponding to the correlations.}
#'   \item{method}{A character string indicating the correlation method used.}
#' }
#' \examples{
#' data(swiss)
#' lapply(sbi$corr(swiss)[1:2], round, 2)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' 
#' FILE: sbi/R/corr.R

sbi$corr <- function (data, method = "pearson", use = "pairwise.complete.obs") {
  mt <- matrix(0, nrow = ncol(data), ncol = ncol(data))
  colnames(mt) <- rownames(mt) <- colnames(data)
  mt.pval <- mt
  diag(mt) <- 1
  for (i in 1:(ncol(data) - 1)) {
    for (j in (i + 1):ncol(data)) {  # Adjusted loop to avoid self-correlation
      rt <- cor.test(data[, i], data[, j], method = method, use = use)
      mt[i, j] <- mt[j, i] <- rt$estimate
      mt.pval[i, j] <- mt.pval[j, i] <- rt$p.value
    }
  }
  return(list(estimate = mt, p.value = mt.pval, method = method))
}

sbi_corr = sbi$corr

#' FILE: sbi/man/sbi_assoc.Rd
#' \name{sbi$assoc}
#' \alias{sbi$assoc}
#' \alias{sbi_assoc}
#' \title{Create assocplots with residual coloring}
#' \description{
#'   Create assocplots with residual coloring. This function updates the standard \code{assocplot}
#'   function from the \code{graphics} package with the ability to display residual colors.
#' }
#' \usage{sbi_assoc(..., shade = TRUE)}
#' \arguments{
#'   \item{...}{Arguments delegated to the standard \code{assocplot} function.}
#'   \item{shade}{Logical; should the residuals be shown, default: \code{TRUE}.}
#' }
#' \details{
#'   In blue and red are shown groups with residuals above +4 or below -4; in lighter colors are shown residuals between +2 and +4, and -4 and -2, respectively.
#' }
#' \value{
#'   Creates an association plot with optional residual coloring.
#' }
#' \examples{
#' x <- margin.table(HairEyeColor, c(1, 2))
#' sbi$assoc(x)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/assoc.R
sbi$assoc <- function (..., shade = TRUE) {
  # https://stackoverflow.com/questions/38732663/how-to-insert-expression-into-the-body-of-a-function-in-r
  funins = function(f, expr = expression(x <- 2 * x), after = 1) {
    body(f) <- as.call(append(as.list(body(f)), expr, after = after))
    f
  }
  
  expr = expression({
    # DG: changed for shade
    residuals = chisq.test(x)$residuals
    cols = c('#CF3761', '#E18E9E', '#E0E0E0', '#96A2DF', '#4267E0')
    resis = c()
    # R plots from top right to lower left ...
    # we rearrange the colors
    for (c in ncol(x):1) {
      resis = c(resis, residuals[, c])
    }
    acols = cols[cut(resis,
                     breaks = c(-Inf, -4, -2, 2, 4, Inf),
                     labels = c(1, 2, 3, 4, 5))]
    rect(z[, 1] - e/2, z[, 2], z[, 1] + e/2, z[, 2] + d, col = acols)
  })
  if (shade) {
    g <- funins(graphics::assocplot, expr, after = length(body(graphics::assocplot)))
    g(...)
  } else {
    graphics::assocplot(...)
  }

}

sbi_assoc = sbi$assoc
#' FILE: sbi/man/sbi_assoc_legend.Rd
#' \name{sbi$assoc_legend}
#' \alias{sbi$assoc_legend}
#' \alias{sbi_assoc_legend}
#' \title{Adds a legend with color codes for the residuals to a assocplot}
#' \description{
#'   The function adds a legend at the bottom of a sbi$assoc plot a legend which
#'   displays the color codes for the Pearson residuals.
#' }
#' \usage{sbi_assoc_legend(pch=15,side="bottom",cex=1,pt.cex=cex*2,...)}
#' \arguments{
#'   \item{pch}{plotting character used for the residual colors, default: 15}
#'   \item{side}{where to place the legend, default: "bottom"}
#'   \item{cex}{character size of the residual ranges, default: 1}
#'   \item{pt.cex}{character size for the plotting character, default: 2*cex}
#'   \item{...}{Arguments delegated to the standard \code{legend} function}
#' }
#' \details{
#'   In blue and red are shown groups with residuals above +4 or below -4; 
#'   in lighter colors are shown residuals between +2 and +4, and -4 and -2, respectively.
#' }
#' \value{
#'   Adds residual color codes for an existing association plot as legend.
#' }
#' \examples{
#' x <- margin.table(HairEyeColor, c(1, 2))
#' par(mai=c(1.2,0.8,0.8,0.2))
#' sbi$assoc(x)
#' sbi$assoc_legend()
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}

#' FILE: sbi/R/assoc_legend.R

sbi$assoc_legend <- function (pch=15,side="bottom",cex=1,pt.cex=cex*2,...) {
    opar=par()
    options(warn=-1)
    cols = rev(c('#CF3761', '#E18E9E', '#E0E0E0', '#96A2DF', '#4267E0'))
    par(fig = c(0.25, 0.75, 0, 1), oma = c(0, 0, 0, 0), mar = c(0, 0, 0, 0), new = TRUE)
    plot(0, 0, type = "n", bty = "n", xaxt = "n", yaxt = "n")
    legend(side, c("> 4","2..4","-2..2", "-2..-4","< -4"), xpd = TRUE, horiz = TRUE, inset = c(0,0), 
           bty = "n", pch = pch, col = cols, cex = cex,...)
    par(opar)
}
sbi_assoc_legend = sbi$assoc_legend

#' FILE: sbi/man/sbi_barrow.Rd
#' \name{sbi$barrow}
#' \alias{sbi$barrow}
#' \alias{sbi_barrow}
#' \title{Draw a line between two boxes drawn with btable}
#' \description{Used for draw arrows between structures placed on a chessboard coordinate system.}
#' \usage{sbi_barrow(from,to,type="arrow",lwd=2,x.incr=0,y.incr=0,label="",lab.cex=1,...)}
#' \arguments{
#'  \item{from}{chess board coordinate for x and y position like 'C4'}
#'  \item{to}{chess board coordinate for x and y position like 'A4', from and to must be either
#'  on the same line or column.}
#'  \item{type}{arrow type, either 'arrow', 'rect' or 'diamond', default: 'arrow'}
#'  \item{lwd}{line width of the edge, default: 2}
#'  \item{x.incr}{x increment for the edges, default: 0}
#'  \item{y.incr}{y increment for the edges, default: 0}
#'  \item{label}{label on the edge, default: ""}
#'  \item{lab.cex}{Character expansion for the label, default: 1}
#'  \item{\ldots}{arguments delegated to the sbi_marrow function}
#' }
#' \examples{ %options: fig.width=8,fig.height=2.5
#' par(mai=c(rep(0.2,4)))
#' sbi$flow(4,1)
#' sbi$btable('B1',label=c("Table1 (B1)","Col1","Col2"))
#' sbi$btable('C1',label=c("Table2 (C1)","Col1","Col2"))
#' sbi$btable('A1',label=c("Table3 (A1)","Col1","Col2"))
#' sbi$btable('D1',label=c("Table4 (D1)","Col1","Col2","Col3"))
#' sbi$barrow('B1','C1',lwd=4,size=2)
#' sbi$barrow('A1','B1',type="diamond",lwd=4,size=2)
#' sbi$barrow('C1','D1',type="rect",lwd=4,size=1.5)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_btable]{sbi$btable}}
#'

#' FILE: sbi/R/barrow.R

# arrow between objects on chessboard coordinates
sbi$barrow = function (from,to,type="arrow",lwd=2,x.incr=0,y.incr=0,label="",lab.cex=1,...) {
    if (length(which(names(sbi$bbox) %in% c(from,to))) != 2) {
        stop("Objects must be already drawn to create arrows between them")
    }
    if (substr(from,1,1) != substr(to,1,1)) {
        # different columns
        x1=sbi$bbox[[from]][3]
        x2=sbi$bbox[[to]][1]
        y=(sbi$bbox[[from]][2]+sbi$bbox[[from]][4])/2
        sbi$marrow(x=c(x1,x2),
                     y=c(y,y),lwd=lwd,type=type,...)
    } else if (substr(from,2,2) != substr(to,2,2)) {
        # different rows
        x=(sbi$bbox[[from]][1]+sbi$bbox[[from]][3])/2
        y1=sbi$bbox[[from]][2]
        y2=sbi$bbox[[to]][4]
        if (y1<y2) {
            y1=sbi$bbox[[from]][4]
            y2=sbi$bbox[[to]][2]
        }
        sbi$marrow(x=c(x,x),y=c(y1,y2),type=type,lwd=lwd,...)
    } else {
        # currently not implemented
        stop("Error: dia$barrow currently requires either rows or columns to be the same!")
    }
}
sbi_barrow = sbi$barrow

#' FILE: sbi/man/sbi_berdline.Rd
#' \name{sbi$berdline}
#' \alias{sbi$berdline}
#' \alias{sbi_berdline}
#' \title{Draw an entity relationship line between two boxes drawn with btable}
#' \description{Used for draw entity relationship lines using crow's notation between structures placed on a chessboard coordinate system.}
#' \usage{sbi_berdline(from,to,erd="1111",lwd=2,label="",lab.cex=1,...)}
#' \arguments{
#'  \item{from}{chess board coordinate for x and y position like 'C4'}
#'  \item{to}{chess board coordinate for x and y position like 'A4', from and to must be either
#'  on the same line or column.}
#'  \item{erd}{erd connection, string of four characters, '0' for zero, '1' for one, 'm' for many, default: '1111'} 
#'  \item{lwd}{line width of the edge, default: 2}
#'  \item{label}{label on the edge, default: ""}
#'  \item{lab.cex}{Character expansion for the label, default: 1}
#'  \item{\ldots}{arguments delegated to the sbi_marrow function}
#' }
#' \examples{
#' sbi$flow(6,3)
#' sbi$btable('B2',label=c('Table 1','...','...','...'),width=1.8)
#' sbi$btable('E2',label=c('Table 2','...','...','...'),width=1.8)
#' sbi$berdline('B2','E2',erd='110m')
#' sbi$marrow(x=c(3.05,3.05),y=c(1.1,1.7),col='black',size=2,lwd=2)
#' sbi$marrow(x=c(3.95,3.95),y=c(1.1,1.7),col='black',size=2,lwd=2)
#' text(3.5,y=0.85,adj=c(0.5,0),'maximum',cex=1.5)
#' text(3.5,y=3.05,adj=c(0.5,0),'minimum',cex=1.5)
#' sbi$marrow(x=c(3.19,3.19),y=c(2.85,2.25),col='black',size=2,lwd=2)
#' sbi$marrow(x=c(3.80,3.80),y=c(2.85,2.25),col='black',size=2,lwd=2)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_btable]{sbi$btable}}
#'

#' FILE: sbi/R/berdline.R


sbi$berdline = function (from,to,erd='1111',lwd=2,
                         label='',lab.cex=1,...) {
    items=names(sbi$bbox)
    if (length(which(items %in% c(from,to))) != 2) {
        stop("erdline can be only displayed between existing tab items")
    } 
    
    c.from=which(LETTERS==substr(from,1,1))
    r.from=as.numeric(substr(from,2,2))
    c.to=which(LETTERS==substr(to,1,1))
    r.to=as.numeric(substr(to,2,2))
    if (c.from > c.to) {
        # reverse
        ct=c.to
        c.to = c.from
        c.from=ct
        erd=paste(rev(strsplit(erd,"")[[1]]),collapse="")
        tmp=from
        from=to
        to=tmp
        
    } else if  (r.from > r.to) {
        rt=r.to
        r.to=r.from
        r.from=rt
        erd=paste(rev(strsplit(erd,"")[[1]]),collapse="")
    }
    if (r.from != r.to) {
        # top to bottom
        y1=sbi$bbox[[from]][2]
        y2=sbi$bbox[[to]][4]            
        x1=c.from
        incr=0.1 #*(dchess$ncol/1.5)
        width=0.1
        lines(c(x1,x1),c(y1,y2),lwd=lwd)
        for (i in c(1,3)) {
            if (i == 1) {
                ya=y1;yb=y1-incr;yc=y1-2*incr
            } else {
                ya=y2;yb=y2+incr;yc=y2+2*incr
            }
            if (any(substr(erd,i,i+1) %in% c("0m","m0"))) {
                lines(c(x1-width,x1),c(ya,yc))
                lines(c(x1+width,x1),c(ya,yc))
                points(x1,yc,pch=19,col="black",cex=2.3)
                points(x1,yc,pch=19,col="white",cex=2)
                
            } else if (any(substr(erd,i,i+1) %in% c("1m","m1"))) {
                # one
                lines(c(x1+width,x1-width),c(yc,yc))
                # many
                lines(c(x1,x1-width),c(yc,ya))
                lines(c(x1,x1+width),c(yc,ya))
            } else if (any(substr(erd,i,i+1) %in% c("11"))) {
                lines(c(x1+width,x1-width),c(yc,yc))
                lines(c(x1+width,x1-width),c(yb,yb))                    
            } else if (any(substr(erd,i,i+1) %in% c("01","10"))) {
                lines(c(x1+width,x1-width),c(yb,yb))
                points(x1,yc,pch=19,col="black",cex=2.3)
                points(x1,yc,pch=19,col="white",cex=2)
            } 
        }
        
        #            stop("vertical erd mode not yet implemented")
    }
    if (c.from != c.to) {
        # left to right
        x1=sbi$bbox[[from]][3]
        x2=sbi$bbox[[to]][1]            
        y1=r.from
        lines(c(x1,x2),c(y1,y1),lwd=lwd)
        incr=0.15
        height=0.1
        for (i in c(1,3)) {
            if (i == 1) {
                xa=x1;xb=x1+incr;xc=x1+2*incr
            } else {
                xa=x2;xb=x2-incr;xc=x2-2*incr
            }
            # left 
            if (any(substr(erd,i,i+1) %in% c("0m","m0"))) {
                lines(c(xc,xa),c(y1,y1+2*height))
                lines(c(xc,xa),c(y1,y1-2*height))
                points(xc,y1,pch=19,col="black",cex=2.3)
                points(xc,y1,pch=19,col="white",cex=2)
                
            } else if (any(substr(erd,i,i+1) %in% c("1m","m1"))) {
                lines(c(xc,xc),c(y1+2*height,y1-2*height))
                lines(c(xc,xa),c(y1,y1+2*height))
                lines(c(xc,xa),c(y1,y1-2*height))
                
            } else if (any(substr(erd,i,i+1) %in% c("11"))) {
                lines(c(xc,xc),c(y1+2*height,y1-2*height))
                lines(c(xb,xb),c(y1+2*height,y1-2*height))
                
            } else if (any(substr(erd,i,i+1) %in% c("01","10"))) {
                lines(c(xb,xb),c(y1+2*height,y1-2*height))
                points(xc,y1,pch=19,col="black",cex=2.3)
                points(xc,y1,pch=19,col="white",cex=2)
                
            } 
        }
    }
    return()
}
sbi_berdline=sbi$berdline

#' FILE: sbi/man/sbi_bezier.Rd
#' \name{sbi$bezier}
#' \alias{sbi_bezier}
#' \alias{sbi$bezier}
#' \title{create bezier lines using three coordinates}
#' \description{
#'   This function creates bezier lines based on three coordinates.
#'   For more background information consult this discussion on
#'   [stats.stackexchange](https://stats.stackexchange.com/questions/294824/r-understanding-bezier-curves).
#' }
#' \usage{sbi_bezier(p1,p2,p3,plot=FALSE, arrow=FALSE,
#'                      arrow.pos=0.55,lwd=2,lty=1,...)}
#' \arguments{
#'   \item{p1}{starting point as vector of x and y}
#'   \item{p2}{curve point as vector of x and y}
#'   \item{p3}{end point as vector of x and y}
#'   \item{plot}{should the curve added to an existing plot, default: FALSE}
#'   \item{arrow}{should an error be plotted if plot=TRUE, default: FALSE}
#'   \item{arrow.pos}{where the place the arrow, between 0 and 1, default: 0.55}
#'   \item{lwd}{line width for line and arrow, default: 2}
#'   \item{lty}{line type for the bezier line if plotted, default: 1}
#'   \item{...}{other arguments forwarded to the line and the arrows function}
#' }
#' \value{if plot=FALSE returns list with x and y coordinates}
#' \examples{
#' plot(1,type="n",xlim=c(0,10),ylim=c(0,10))
#' sbi$bezier(c(1,3),c(3,5),c(5,3),plot=TRUE,arrow=TRUE,col="red")
#' sbi$bezier(c(1,3),c(3,7),c(5,3),plot=TRUE,arrow=TRUE,col="red",lty=2)
#' sbi$bezier(c(5,3),c(3,1),c(1,3),plot=TRUE,arrow=TRUE,col="red",lty=1)
#' sbi$bezier(c(5,3),c(3,-1),c(1,3),plot=TRUE,arrow=TRUE,col="red",lty=2)
#' sbi$bezier(c(8,2),c(6,7),c(0,8),plot=TRUE,arrow=TRUE,col="blue", lty=2,arrow.pos=0.8)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package},
#' \url{https://stats.stackexchange.com/questions/294824/r-understanding-bezier-curves}}

#' FILE: sbi/R/bezier.R
sbi$bezier <- function (p1,p2,p3,plot=FALSE, arrow=FALSE, arrow.pos=0.55,lwd=2,lty=1,...) {
    B = function( t, P0, P1, P2 ) {
        (1 - t) * ( (1 - t)*P0 + t*P1 ) +
        t       * ( (1 - t)*P1 + t*P2 ) 
    }
    idx=arrow.pos
    steps=seq(0,1,by=0.02)
    x=c()
    y=c()
    for (s in steps) { 
        p=B(s,p1,p2,p3);
        x=c(x,p[1])
        y=c(y,p[2])
    }
    if (is.null(idx)) {
        idx=round(length(x)/2)-1
    } else {
        idx=round(length(x)*idx)
    }
    if (plot) {
        points(x,y,type="l",lwd=lwd,lty=lty,...)

        if (arrow) {
            for (i in c(15,10,5,2)) {
                arrows(x[idx],y[idx],x[idx+1],y[idx+1],length=0.2,angle=i,lwd=2,lty=1,...)
            }
        }
    } else {
        return(list(x=x,y=y))
    }
}
sbi_bezier = sbi$bezier

#' FILE: sbi/man/sbi_bootstrap.Rd
#' \name{sbi$bootstrap}
#' \alias{sbi$bootstrap}
#' \alias{sbi_bootstrap}
#' \title{Perform a resampling for the given data set and function}
#' \description{
#'  The function allows you to perform a resampling method without replacement to perform
#'   a bootstrap analysis for instance to compute a p-value or a confidence interval.
#' }
#' \usage{sbi_bootstrap(x,FUN=NULL,n=1000,...)}
#' \arguments{
#'   \item{x}{a vector, a data frame or a matrix}
#'   \item{FUN}{function handling the given data set type but performing before executing  FUN a sampling with replacement, please note that the function must return a scalar value, default=NULL}
#'   \item{n}{the number of resamplings to perform, default: 1000}
#'   \item{...}{remaining arguments are delegated to the given function *FUN*}
#' }
#' \value{vector with the resampled values from the given function}
#' \examples{
#' rn=rnorm(100,mean=10,sd=2)
#' t.test(rn)$conf.int
#' vals=sbi$bootstrap(rn,FUN=mean)
#' summary(vals)
#' quantile(vals,c(0.025,0.975)) # 95% CI is very close
#' # confidence interval for spearman correlation
#' cor.test(swiss[,1],swiss[,2],method="spearman")
#' vals=sbi$bootstrap(swiss[,c(1,2)],
#'    FUN=function(x) cor(x[,1],x[,2],method="spearman"))
#' summary(vals)
#' quantile(vals,c(0.025,0.975)) # 95% CI shows insignifcant
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}

#' FILE: sbi/R/bootstrap.R
sbi$bootstrap <- function (x,FUN=NULL,n=1000,...) {
    if (class(FUN)!="function") {
        stop("Error: Argument FUN with a function is missing!")
    }
    vals=c()
    for (i in 1:n) {
        if (is.matrix(x) | is.data.frame(x))  {
            idx=sample(1:nrow(x),nrow(x),replace=TRUE)
            vals=c(vals,FUN(x[idx,],...))
        } else {
            idx=sample(1:length(x),length(x),replace=TRUE)
            vals=c(vals,FUN(x[idx],...))
        }
    }
    return(vals)
}

sbi_bootstrap = sbi$bootstrap
#' FILE: sbi/man/sbi_btable.Rd
#' \name{sbi$btable}
#' \alias{sbi$btable}
#' \alias{sbi_btable}
#' \title{Draw a spreadsheet like table on a plot}
#' \description{Used for draw database structures with given table names.}
#' \usage{sbi_btable(pos, x.incr=0,y.incr=0, label=c("Title","Item1","Item2"),
#'                       cex=1,width=0,height=0,bg.col=c("grey70","grey90"))}
#' \arguments{
#'  \item{pos}{chess board coordinates for x and y position like 'C4'}
#'  \item{x.incr}{shift on the x-axis, default=0}
#'  \item{y.incr}{shift on the y-axis, default=0}
#'  \item{label}{list of labels for the table, first is the table name, default: c("Title","Item1","Item2")}
#'  \item{cex}{Character expansion, default: 1}
#'  \item{width}{table width if not given it is calculated based on the label lengths, default: 0}
#'  \item{height}{table height if not given it is calculated based on the label number, default: 0}
#'  \item{bg.col}{colors for the header and the following items, default: c("grey70","grey90")}
#' }
#' \examples{
#' plot(1,type='n',axes=FALSE,xlim=c(0,3),
#'   ylim=c(0,3),asp=1,xlab='',ylab='')
#' sbi$btable('B2',label=c("Table1","Col1","Col2"))
#' sbi$btable('C2',label=c("Table2","Col1","Col2"))
#' sbi$barrow('B2','C2',lwd=4)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_barrow]{sbi$barrow}}
#'

#' FILE: sbi/R/btable.R
sbi$btable <- function (pos, x.incr=0,y.incr=0, label=c("Title","Item1","Item2"),
                        cex=1,width=0,height=0,bg.col=c("grey70","grey90")) {
    f2v = function(x) {
        col = substr(x, 1, 1)
        col = as.integer(which(LETTERS == col)) + x.incr
        row = as.integer(substr(x, 2, 2)) + y.incr
        return(c(col, row))
    }
    xy=f2v(pos)
    x=xy[1]
    y=xy[2]
    strheight=strheight("I",cex=cex)
    yunit=strheight*2
    if (width==0) {
        # width is auto
        lw=0
        for (i in 1:length(label)) {
            if (strwidth(label[i])>lw) {
                lw=strwidth(label[i],cex=cex)
            }
        }
        width=lw*1.2
    }
    if (height==0) {
        # width is auto
        height=yunit*length(label)
    }
    xtop=x-width*0.5
    ytop=y+height*0.5
    xbot=x+width*0.5
    ybot=y-height*0.5
    rect(xtop,ytop,xbot,ybot,col=bg.col[2])
    # header
    rect(xtop,ytop,xbot,ytop-yunit,col=bg.col[1],lty=1)
    startx=xtop+0.1*(xbot-xtop)
    starty=ytop-0.1*yunit
    # again borders only
    rect(xtop,ytop,xbot,ybot) 
    indent=0
    for (i in 1:length(label)) {
        if (grepl("^(PK|FK) ",label[i])) {
            text(startx,starty-yunit*0.18,label[i],adj=c(0,1),cex=cex)
            indent=strwidth("PK ",cex=cex)
        } else {
            text(startx+indent,starty-yunit*0.18,label[i],adj=c(0,1),cex=cex)
        }
        starty=starty-yunit
        
    }
    sbi$bbox[[pos]]=c(xtop,ybot,xbot,ytop)
    invisible(list(bbox=c(xtop,ybot,xbot,ytop)))
}
sbi_btable=sbi$btable


#' FILE: sbi/man/sbi_cache_image.Rd
#' \name{sbi$cache_image}
#' \alias{sbi$cache_image}
#' \alias{sbi_cache_image}
#' \title{Create a crc32 image for a downloaded image from the internet if not yet there}
#' \description{The function allows you to cache image files from the internet.}
#' \usage{sbi_cache_image(url,extension="png")}
#' \arguments{
#'   \item{url}{image web url}
#'   \item{extension}{image type, default: "png"}
#' }
#' \value{the local image filename}
#' \examples{
#' url=sbi$cache_image("https://www.plantuml.com/plantuml/png/SoWkIImgAStDuIfEojGBKj2rKyXDBqeio02ohHIAyqkBabEv75BpKe1A0000")
#' url
#' # This can be then embedded into your Markdown document.
#' # like this ![ ](`r url`)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
 
#' FILE: sbi/R/cache_image.R
sbi$cache_image <- function (url,extension="png") {
    if (!requireNamespace("digest")) {
        stop("You need to install the digest library")
    } 
    if (!dir.exists("img")) {
        dir.create("img")
    }
    filename=paste(digest::digest(url,"crc32"),".",extension,sep="")
    imgname=file.path("img",filename)
    if (!file.exists(imgname)) {
        utils::download.file(url,imgname)
    }
    return(imgname)
}

sbi_cache_image = sbi$cache_image

#' FILE: sbi/man/sbi_cdist.Rd
#' \name{sbi$cdist}
#' \alias{sbi$cdist}
#' \alias{sbi_cdist}
#' \title{ correlation distances }
#' \description{
#'     Calculate correlation distance.
#' }
#' \usage{ sbi_cdist(x,method="pearson",type="abs") }
#' \arguments{
#'   \item{x}{
#'     data frame or matrix 
#'   }
#'   \item{method}{
#'     correlation measure, either 'pearson', 'spearman','kendall', default: 'pearson'
#'   }
#'   \item{type}{
#'     either absolute, squared or negative (negativly correlated items are far away, default: 'absolute'
#'   }
#' }
#' \value{Object of class dist.}
#' \examples{
#' sbi$cdist(t(iris[,1:4]))
#' sbi$cdist(t(iris[,1:4]),method="spearman",type="square")
#' }
#' \seealso{
#' \link[sbi:sbi-package]{sbi-package} 
#' }
#'

#' FILE: sbi/R/cdist.R
sbi$cdist <- function (x,method="pearson",type="abs") {
    D=cor(t(x),method=method,use="pairwise.complete.obs")
    if (type=="abs") {
        D=stats::as.dist(1-abs(D))
    } else if (type == "square") {
        D=stats::as.dist(1-D^2)
    } else if (type == "negative") {
        D = stats::as.dist(1-((D+1)/2))
    } else {
        stop("Error: Unknown cdist type, valid types are 'abs',  'square' or 'negative'!")
    }
    return(D)
}
sbi_cdist = sbi$cdist

#' FILE: sbi/man/sbi_chr2ord.Rd
#' \name{sbi$chr2ord}
#' \alias{sbi$chr2ord}
#' \alias{sbi_chr2ord}
#' \title{Create ordinal numerical variables from character or factor variables}
#' \description{
#' This functions creates ordinal numerical variables out of character or factor variables 
#' based on a given mapping provided as a list.
#' }
#' \usage{sbi_chr2ord(x,map)}
#' \arguments{
#' \item{x}{character or factor vector}
#' \item{map}{list with keys for the given x vector and numbers for the matching values}
#' }
#' \value{numerical values for the mapping}
#' \examples{
#' status=c("never","rare","often","always")
#' x=sample(status,100,replace=TRUE)
#' x=c(NA,x,NA)
#' table(x,useNA='ifany')
#' map=c(never=0, rare=1, often=2,always=3)
#' table(sbi$chr2ord(x,map),useNA='ifany')
#' }
#'
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/chr2ord.R
sbi$chr2ord <- function (x,map) {
    return(unlist(
                  lapply(as.character(x),
                  function(x) {
                         if (is.na(x)) { return(NA) }
                         return(map[[x]])
                  }
                  )))
}
sbi_chr2ord = sbi$chr2ord    

#' FILE: sbi/man/sbi_ci_plot.Rd
#' \name{sbi$ci_plot}
#' \alias{sbi$ci_plot}
#' \alias{sbi_ci_plot}
#' \title{Confidence interval plots in style of Tukey plots}
#' \description{
#' The function sbi$ci_plot creates a TukeyHSD like plot, plotting
#' points for the mean and lines between the lower and upper confidence interval or any other ranges. In contrast to Tukey's plot, this function
#' can take any confidence interval, for instance as well confidence intervals from effect sizes.
#' }
#' \usage{sbi_ci_plot(x,col="black",xlim=NULL,...)}
#' \arguments{
#' \item{x}{either a data matrix or a data frame with three columns, 
#'           first column showing the lower bound, second column showing the mean,
#'           and third column giving the lower bound.}
#' \item{col}{color used for lines and plotting character, can be as well the string "auto"
#'            where colors are red, black or blue depending where the confidence interval
#'            is located, can be as well a vector of same length as we 
#'            we have number of rows, default: 'black'}
#' \item{xlim}{if not given R will choose the limits based on the given data, default: NULL}
#' \item{\ldots}{arguments delegated to the plot function}
#' }
#' \examples{
#' df=data.frame(
#' cil= c(-0.4,-0.2,0.2,-0.5,0.1,-0.8),
#' mean=c(0.2,0.5,0.8,-0.1,0.1,-0.5),
#' ciu =c(0.5,0.9,1.2,0.4,1.3,-0.2))
#' rownames(df)=LETTERS[1:6]
#' sbi$ci_plot(df,col="auto")
#' box()
#' }
#'
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/ci_plot.R

sbi$ci_plot <- function (x,col="black",xlim=NULL,...) {
    if (!(is.data.frame(x) | is.matrix(x)) | ncol(x) != 3) {
        stop("Error: Given X must be a data frame or matrix with 3 columns!")
    }
    if (length(col)==1) {
        if (col == "auto") {
            col=rep("black",nrow(x))
            col[x[,1]>0] = "blue"
            col[x[,3]<0] = "red"
        } else {
            col=rep(col,nrow(x))
        }
    }
    if (missing("xlim")) {
        limits = range(x)
        diff=diff(limits)*0.05
        xlim=c(limits[1]-diff,limits[2]+diff)
    }
    plot(1,type="n",xlim=xlim,axes=FALSE,ylim=c(0.5,nrow(x)+0.5),ylab="",...)
    axis(1)
    axis(2,labels=rownames(x),at=1:nrow(x),las=2)
    grid(lty=3)
    abline(v=0,lty=2)
    points(x=x[,2],y=1:nrow(x),pch=15,cex=2,col=col)
    for (i in 1:nrow(x)) {
        lines(x=c(x[i,1],x[i,3]),y=c(i,i),lwd=3,col=col[i])
    }
}
sbi_ci_plot = sbi$ci_plot

#' FILE: sbi/man/sbi_coa.Rd
#' \name{sbi$coa}
#' \alias{sbi$coa}
#' \alias{sbi_coa}
#' \title{Co-Occurence analysis}
#' \description{
#' The function sbi$coa performs a co-occurence analysis.
#'   for small effects, values from 0.5 to 0.8 represent medium effects and values above 0.8 represent large effects. 
#' }
#' \usage{sbi_coa(x)}
#' \arguments{
#' \item{x}{either a data matrix where columns are the variables and rows are the samples or an symmetric matrix which has in the diagonal
#'           the total number of occurence for the variable and in the off-diagonal values
#'           the number how often two variables have a measure together}
#' 
#' }
#' \value{list with the following components:
#'     \item{co.occur}{the co-occurence matrix}
#'     \item{dice}{the dice indices (Dice 1945)}
#'     \item{jaccard}{the Jaccard indeces (Jaccard 1912)}
#'     \item{residuals}{the Pearson residuals}
#'     \item{cohens.w}{the Cohen's w effect size measure (Cohen 1988)}
#'     \item{p.value}{the enrichment p-values of a fisher.test}
#' }
#' \examples{
#' set.seed(123)
#' M=matrix(rbinom(160,1,p=0.025),ncol=8)
#' colnames(M)=LETTERS[1:8]
#' # enrich A/B and C/D and D/E pairs
#' idx=sample(1:20,5)
#' M[idx,c("A","B")]=1
#' idx=sample(1:20,4)
#' M[idx,c("C","D")]=1
#' idx=sample(1:20,3)
#' M[idx,c("D","E")]=1
#' COA=sbi$coa(M)
#' lapply(COA,round, 2)
#' # compare with mutual information
#' round(sbi$mi(M),2)
#' }
#'
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/coa.R

sbi$coa <- function (x) {
    odata=x
    if (is.data.frame(x)) {
        x=as.matrix(x)
    }
    P=matrix(1,ncol=ncol(x),nrow=ncol(x))
    colnames(P)=rownames(P)=colnames(x)
    R=P
    W=P
    W[]=0
    if (!identical(t(x),x)) {
        # not yet a cooccur matrix
        x[x>0]=1
        owarn=options("warn")[[1]]
        options(warn=-1)
        for (i in 1:(ncol(x)-1)) {
            for (j in (i+1):ncol(x)) {
                if (sum(x[,i]) == 0 | sum(x[,j]) ==0) {
                    # sum(x[,i]+x[,j]) == nrow(x)/2
                    P[i,j]=P[j,i]=1
                    R[i,j]=R[j,i]=0
                    W[i,j]=W[j,i]=0
                }  else {
                    P[i,j]=P[j,i]=fisher.test(table(x[,i],x[,j]))$p.value
                    res=chisq.test(table(x[,i],x[,j]))$residuals

                    R[i,j]=R[j,i]=res[2,2]
                    W[i,j]=W[j,i]=sbi$cohensW(table(x[,i],x[,j]))
                }
            }
        }
        options(warn=owarn)
        x=t(x)
        odata=x
        x= x %*% t(x)
    }
    index <- function(x) {
        D=x
        D[]=0
        J=D
        for (i in 1:(nrow(x)-1)) {
            for (j in i:nrow(x)) {
                if (x[i,i]+x[j,j]==0) {
                    D[i,j]=D[j,i]=0
                    J[i,j]=J[j,i]=0
                } else {
                    D[i,j]=D[j,i]=(2*x[i,j])/(x[i,i]+x[j,j])
                    J[i,j]=J[j,i]=x[i,j]/(x[i,i]+x[j,j]-x[i,j])
                }
            }
        }
        return(list(D=D,J=J))
    }
    ind=index(x)
    if (FALSE && !identical(t(odata),odata)) {
        P=NULL
        # does not work
        # randomize cols
        P=ind$D
        P[]=1
        DA=array(0,dim=c(nrow(odata),nrow(odata),10))
        DD=array(0,dim=c(nrow(odata),nrow(odata),10))        
        for (i in 1:10) {
            rdata=odata
            for (j in 1:nrow(rdata)) {
                rdata[j,]=sample(rdata[j,])
            }
            rdata=rdata %*% t(rdata)
            DA[,,i]=rdata
        }
        for (i in 1:(nrow(x)-1)) {
            for (j in (i+1):nrow(x)) {
                if (x[i,j]==0) {
                    pval=1
                } else {
                    pval=t.test(DA[i,j,],mu=x[i,j])$p.value
                }
                P[i,j]=P[j,i]=pval
            }
        }
    }

    return(list(co.occur=x,dice=ind$D,jaccard=ind$J,
                residuals=R,
                cohens.w=W,p.value=P))
}

sbi_coa = sbi$coa

#' FILE: sbi/man/sbi_cohensD.Rd
#' \name{sbi$cohensD}
#' \alias{sbi$cohensD}
#' \alias{sbi_cohensD}
#' \title{Effect size for the difference between two means}
#' \description{
#'   The function cohensD calculates the effect size for the difference between two means.
#'   Due to Cohen's rule of thumb values of around 0.2 are considered to stand 
#'   for small effects, values of around 0.5 represent medium effects and values of around 0.8 
#'   and larger represent large effects. 
#' }
#' \usage{sbi_cohensD(x, y=NULL,mu=0,paired=FALSE)}
#' \arguments{
#' \item{x}{vector with numerical values}
#' \item{y}{vector with two grouping variables, having the same length as x or another vector of numbers having then the same length as y, if not given an one sample test is assumed, default: NULL}
#' \item{mu}{population mean for an one sample test, used only if no y is given, default: 0}
#' \item{paired}{are the data paired, default: FALSE}
#' }
#' \details{
#'   Please note that these rules of thumb are not useful for highly dependent outcome 
#'   variables (death for instance) these rules might not be useful and as well lower
#'   values might be of practical relevance.
#' 
#' Alternatively you could use the biserial correlation coefficient `r` as demonstrated in the example below.
#' More functionality, like computing confidence intervals for Cohen's d can be found by installing the effsize package \url{https://cran.r-project.org/web/packages/effsize}.
#' }
#' \value{Cohen's d value, either as scalar or as matrix returning all pairwise Cohen's d values}
#' \examples{
#' cohensD=sbi$cohensD
#' set.seed(125)
#' data(sleep)
#' with(sleep,cohensD(extra,group))
#' x1=rnorm(100,mean=20,sd=1)
#' x2=rnorm(100,mean=22,sd=1)
#' g1=rep('A',100)
#' g2=rep('B',100)
#' # difference should be around 2SD
#' cohensD(c(x1,x2),as.factor(c(g1,g2)))
#' # biserial correlation coefficient as alternative
#' # value is as well large
#' cor(c(x1,x2),as.numeric(as.factor(c(g1,g2))))
#' # matrix of Cohen's d values:
#' data(airquality)
#' with(airquality,sbi$cohensD(Ozone,as.factor(Month)))
#' sbi$cohensD(rnorm(100,mean=1),mu=0.5)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_cohensF]{sbi$cohensF}}
#' FILE: sbi/R/cohensD.R

sbi$cohensD <- function (x, y=NULL, mu=0,paired=FALSE) {
    if (is.null(y)) {
        return((mu-mean(x,na.rm=TRUE))/sd(x,na.rm=TRUE))
    }
    if (is.factor(y) & length(levels(y))>2) {
        M = matrix(0,nrow=length(levels(y)),ncol=length(levels(y)))
        rownames(M)=colnames(M)=levels(y)
        for (l1 in levels(y)) {
            for (l2 in levels(y)) {
                if (l2 != l1) {
                   xf = x[y %in% c(l1,l2)] 
                   yf = as.factor(as.character(y[y %in% c(l1,l2)])) 
                   d=sbi$cohensD(xf,yf,paired=paired)
                   if (which(levels(y) %in% l1) < which(levels(y) %in% l2)) {
                       M[l1,l2]=d
                   } else {
                       M[l1,l2]=-d
                   }
               }
           }
       }
       return(M)
   }
   if (is.numeric(y)) {
       cat=as.factor(c(rep(1,length(x)),rep(2,length(y))))
       num=c(x,y)
   } else {
       num=x
       cat=y
   }
    if (paired) {
        tt=t.test(num ~ cat,paired=paired)
        d = tt$statistic[[1]]/sqrt(length(num/2))
        return(d)
    }   
    tt.agg=aggregate(num,by=list(cat),
        mean,na.rm=TRUE)
    pooledSD <- function(x, y) {
        x=x[!is.na(x)]
        y=y[!is.na(y)]
        sq.devs <- (c(x - mean(x), y - mean(y)))^2
         n <- length(sq.devs)
        return(sqrt(sum(sq.devs)/(n - 2)))
    }
    d=(tt.agg$x[1]-tt.agg$x[2])/pooledSD(
        num[cat==levels(cat)[1]],
        num[cat==levels(cat)[2]])
    return(d)
} 
sbi_cohensD = sbi$cohensD

#' FILE: sbi/man/sbi_cohensF.Rd
#' \name{sbi$cohensF}
#' \alias{sbi$cohensF}
#' \alias{sbi_cohensF}
#' \title{Effect size for the difference between three or more means and for a ANOVA}
#' \description{
#'   The function cohensF calculates the effect size for two variables in an Anova.
#'   Due to Cohen's rule of thumb values of around 0.1 are considered to stand 
#'   for small effects, values of around 0.25 represent medium effects and values 
#'   of around 0.4 and above represent large effects. 
#' }
#' \usage{sbi_cohensF(x, y)}
#' \arguments{
#' \item{x}{vector with numerical values}
#' \item{y}{vector with grouping variable, at least three levels, having the same length as x}
#' }
#' \details{
#'   Please note that these rules of thumb are not useful for highly dependent outcome 
#'   variables (death for instance) these rules might not be useful and as well lower
#'   values might be of practical relevance.
#' 
#' }
#' \value{Cohen's F value}
#' \examples{
#' data(iris)
#' sbi$cohensF(iris$Sepal.Width, iris$Species)
#' sbi$cohensF(iris$Sepal.Length, iris$Species)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_cohensD]{sbi$cohensD}}
#' FILE: sbi/R/cohensF.R

sbi$cohensF <- function (x,y) {
    mod=aov(x~y)
    esq=sbi$eta_squared(mod)
    cf=sqrt(esq/(1-esq))
    return(cf[[1]])
}
sbi_cohensF = sbi$cohensF

#' FILE: sbi/man/sbi_cohensH.Rd
#' \name{sbi$cohensH}
#' \alias{sbi$cohensH}
#' \alias{sbi_cohensH}
#' \title{Effect size for 2x2  contingency tables}
#' \description{
#'   The function `sbi$cohensH` calculates the effect size for contingency tables. 
#'   Due to Cohen's rule of thumb values of around 0.2 are considered to stand 
#'   for small effects, values of around 0.5 represent medium effects and values 
#'   around 0.8 or higher represent large effects.
#' }
#' \usage{sbi_cohensH(x)}
#' \arguments{
#' \item{x}{2x2 contingency table with counts, usually created using the table 
#'           command for two variables}
#' }
#' \details{
#'   Please note that these rules of thumb are not useful for highly dependent outcome 
#'   variables (death for instance) these rules might not be useful and as well lower
#'   values might be of practical relevance.
#' }
#' \value{Cohen's h value}
#' \examples{
#' # data from New Eng. J. Med. 329:297-303, 1993
#' azt=as.table(matrix(c(76,399,129,332), byrow=TRUE,ncol=2))
#' rownames(azt)=c("AZT","Placebo")
#' colnames(azt)=c("DiseaseProgress", "NoDiseaseProgress")
#' sbi$cohensH(azt)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_cohensW]{sbi$cohensW}}
#' FILE: sbi/R/cohensH.R


sbi$cohensH <- function (x) {
    pt=prop.test(x)
    h=2*abs(asin(sqrt(pt$estimate[1]))-
        asin(sqrt(pt$estimate[2])))
    return(h[[1]])
}

sbi_cohensH = sbi$cohensH


#' FILE: sbi/man/sbi_cohensW.Rd
#' \name{sbi$cohensW}
#' \alias{sbi$cohensW}
#' \alias{sbi_cohensW}
#' \title{Effect size for 2x2 and larger contingency tables as well as for single variables}
#' \description{
#'   The function `sbi$cohensW` calculates the effect size for contingency tables. 
#'   Due to Cohen's rule of thumb values of around 0.1 are considered to stand 
#'   for small effects, values of around 0.3 represent medium effects and values 
#'   above 0.5 or higher represent large effects.
#' }
#' \usage{sbi_cohensW(x, p=NULL)}
#' \arguments{
#' \item{x}{contingency table with counts, usually created using the table 
#'           command for two variables  or vector with counts with observations
#'           for a single variable, if x is a vector p must be given}
#' \item{p}{expected proportions if x is a vector, in case *x* has length of two,
#'           a single value can be given, otherwise p must have same length as x, default: NULL}
#' }
#' \details{
#'   Please note that these rules of thumb are not useful for highly dependent outcome 
#'   variables (death for instance) these rules might not be useful and as well lower
#'   values might be of practical relevance.
#' }
#' \value{Cohen's w (omega) value}
#' \examples{
#' data(Titanic)
#' Titanic[1,1,,]
#' sbi$cohensW(Titanic[1,1,,])
#' # Data from New Eng. J. Med. 329:297-303, 1993
#' azt=as.table(matrix(c(76,399,129,332), byrow=TRUE,ncol=2))
#' rownames(azt)=c("AZT","Placebo")
#' colnames(azt)=c("DiseaseProgress", "NoDiseaseProgress")
#' sbi$cohensW(azt)
#' # number of boys (25) and girls (15) in a hospital which deviates 
#' # from 50/50 or 51/49 ratios
#' prop.table(c(25,15))
#' (prop.table(c(25,15))-0.5)*2
#' sbi$cohensW(c(25,15),p=0.5)
#' sbi$cohensW(c(25,15),p=c(0.51,0.49))
#' # most extrem case 40 boys and 0 girls
#' sbi$cohensW(c(40,0),p=0.5)
#' sbi$cohensW(c(40,0),p=c(0.51,0.49)) # max value here around 2*0.49
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_cohensW]{sbi$cohensW}}
#' FILE: sbi/R/cohensW.R

sbi$cohensW <- function (x,p=NULL) {
    if (is.table(x) | is.matrix(x)) {
        tab=x
        pe=prop.table(chisq.test(tab)$expected)
        po=prop.table(tab)
        w=sqrt(sum(((po-pe)^2)/pe))
        return(w[[1]])
    } else if (is.null(p)) {
        stop('Error: If x is a vector, p must be given!')
    } else {
        if (length(x) == 2 & length(p) == 1) {
            p=c(p,1-p)
            po=prop.table(x)
            pe=p
        } else if  (length(x) == length(p)) {
            po=prop.table(x)
            pe=p
        } else {
            stop('Error: for more than 2 categories the
                 given proportion vector p must have the
                 same length as the given count vector x')
        }
        w = sqrt(sum(((po-pe)^2)/pe))
        return(w)
    }
}

sbi_cohensW = sbi$cohensW

#' FILE: sbi/man/sbi_conf_plot.Rd
#' \name{sbi$conf_plot}
#' \alias{sbi$conf_plot}
#' \alias{sbi_conf_plot}
#' \title{confidence interval plot}
#' \description{
#' Displays a set of means and confidence intervals which should be given
#' in three columns of a data frame or matrix.
#' }
#' \usage{sbi_conf_plot(x,pch=15,cex=3,col="grey50",ylim=NULL,...)}
#' \arguments{
#'  \item{x}{data frame or matrix with three columns, first will be taken for the middle point, second and third as line limits}
#'  \item{pch}{the plotting character to be displayed for the first column value, default: 15}
#'  \item{cex}{character expansion to be used for the plotting character and the linewidth}
#'  \item{col}{single color or vector for the individual plotting characters and lines, default: 'grey50'}
#'  \item{ylim}{limits for the y axis, if not given they are determined from the given range of values in the input data, default: NULL}
#'  \item{\ldots}{arguments delegated to the plot function}
#' }
#' \examples{
#' library(MASS)
#' data(birthwt)
#' for (i in 2:(ncol(birthwt)-1)) {
#'    cr = cor.test(birthwt$bwt,birthwt[,i])
#'    if (i == 2) {
#'      df=data.frame(r=cr$estimate,lower=cr$conf.int[1],upper=cr$conf.int[2])
#'    } else {
#'      df=rbind(df,data.frame(r=cr$estimate,lower=cr$conf.int[1],upper=cr$conf.int[2]))
#'    }
#' }
#' rownames(df)=colnames(birthwt)[2:(ncol(birthwt)-1)]
#' sbi$conf_plot(df,xlab="Variables",ylab="Pearson's r")
#' grid()
#' box()
#' abline(h=0,lwd=0.5)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[stats:interaction.plot]{interaction.plot}.} 
#' FILE: sbi/R/conf_plot.R

sbi$conf_plot = function (x,pch=15,cex=3,col="grey50",ylim=NULL,...) {
    if (is.null(ylim)) {
        d = diff(range(x))
        ylim=c(min(x)-(d*0.1),max(x)+(d*0.1))
    }
    if (length(col)==1) {
        col=rep(col,nrow(x))
    }
    plot(1,type="n",xlim=c(0.5,nrow(x)+0.5),ylim=ylim,axes=FALSE,...)
    axis(2)
    axis(1,at=1:nrow(x),labels=rownames(x))
    for (i in 1:nrow(x)) {
        points(i,x[i,1],pch=pch,col=col[i],cex=cex,...)
        lines(x=c(i,i),y=c(x[i,2],x[i,3]),lwd=cex,col=col[i])
    }   
}
sbi_conf_plot = sbi$conf_plot

#' FILE: sbi/man/sbi_corplot.Rd
#' \name{sbi$corplot}
#' \title{Correlation plot with a Regression line}
#' \alias{sbi$corplot}
#' \alias{sbi_corplot}
#' \description{Visualize a correlation with a regression line using the abline function.}
#' \usage{sbi_corplot(x, y, col = 'red', pch = 19, cex=2, method = "pearson", ...)}
#' \arguments{
#'   \item{x}{numerical vector}
#'   \item{y}{numerical vector}
#'   \item{col}{plotting character color, default: 'red'}
#'   \item{pch}{the plotting symbol for the correlations, default: 19}
#'   \item{cex}{the character expansion, default: 2}
#'   \item{method}{the correlation method, 'pearson', 'spearman', or 'kendall', default: 'pearson'}
#'   \item{...}{additional arguments passed to the plot function}
#' }
#' \details{
#'   This function generates a scatter plot of two variables and displays the best-fit line (abline) for their correlation.
#' }
#' \examples{
#' data(swiss)
#' sbi$corplot(swiss$Fertility, swiss$Agriculture, xlab = "Fertility", ylab = "Agriculture")
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}

#' FILE: sbi/R/corplot.R
sbi$corplot <- function (x, y, col = 'red', pch = 19, cex = 2, method = "pearson", ...) {
   p = cor.test(x, y, method = method, use = "complete.obs")$p.value
   star = sbi$report_pval(p, star = TRUE)
   r = paste('r = ', round(cor(x, y, method = method, use = "complete.obs"), 2), star, sep = "")
   plot(x ~ y, main = r, col = col, pch = pch, cex = cex, ...)
   abline(lm(x ~ y), col = col, lwd = 2)
   box()
}

sbi_corplot = sbi$corplot


#' FILE: sbi/man/sbi_corrplot.Rd
#' \name{sbi$corrplot}
#' \alias{sbi$corrplot}
#' \alias{sbi_corrplot}
#' \title{Visualize a Correlation matrix}
#' \description{Visualize a correlation matrix.}
#' \usage{sbi_corrplot(mt, text.lower = TRUE, text.upper = FALSE, 
#'          pch = 19, p.mat = NULL, alpha = 0.05, cex.sym = 5, 
#'          cex.r = 1, cex.lab = 1.4, ...)
#' }
#' \arguments{
#'   \item{mt}{matrix with pairwise correlations}
#'   \item{text.lower}{should the correlation coefficient be shown in the lower diagonal, default: TRUE}
#'   \item{text.upper}{should the correlation coefficient be shown in the upper diagonal, default: FALSE}
#'   \item{pch}{the plotting symbol for the correlations, default: 19}
#'   \item{p.mat}{matrix with p-values to strike out insignificant correlations, default: NULL}
#'   \item{alpha}{significance threshold for p.mat, default: 0.05}
#'   \item{cex.sym}{character expansion for the correlation symbols, default: 5}
#'   \item{cex.r}{character expansion for the r-values if text.lower or text.upper is set to TRUE, default: 1}
#'   \item{cex.lab}{character expansion for the variable text labels, default: 1.4}
#'   \item{...}{additional arguments passed to the plot function}
#' }
#' \details{
#' This function creates a graphical representation of a correlation matrix with symbols and text showing the strength of correlations.
#' }
#' \value{A graphical visualization of the correlation matrix.}
#' \examples{ %options: fig.width=8,fig.height=6
#' data(swiss)
#' sw = swiss
#' colnames(sw) = abbreviate(colnames(swiss), 5)
#' cr = sbi$corr(sw, method = 'spearman')
#' par(mai=c(0.3,0.3,0.3,0.1))
#' sbi$corrplot(cr$estimate, cex.sym = 6, cex.lab=1.2,
#'  text.lower = TRUE, cex.r = 1.2, p.mat = cr$p.value)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/corrplot.R
sbi$corrplot <- function (mt, text.lower = TRUE, text.upper = FALSE, pch = 19, p.mat = NULL, alpha = 0.05, cex.sym = 5, cex.r = 1, cex.lab = 1.4, ...) {
  if (is.null(p.mat)) {
    p.mat = mt
    p.mat[] = 0
  }
  yend = nrow(mt) + 1
  xend = ncol(mt) + 1
  plot(1, type = "n", xlab = "", ylab = "", axes = FALSE, xlim = c(0, xend), ylim = c(nrow(mt), 0), ...)
  text(1:(ncol(mt)), 0.25, colnames(mt), cex = cex.lab)
  text(0, 1:nrow(mt), rownames(mt), cex = cex.lab, pos = 4)
  cols = paste("#DD3333", rev(c(15, 30, 45, 60, 75, 90, "AA", "BB", "CC", "DD")), sep = "")
  cols = c(cols, paste("#3333DD", c(15, 30, 45, 60, 75, 90, "AA", "BB", "CC", "DD"), sep = ""))
  breaks = seq(-1, 1, by = 0.1)
  sym = identical(rownames(mt), colnames(mt))
  for (i in 1:nrow(mt)) {
    for (j in 1:nrow(mt)) {
      if (sym & i == j) {
        next
      }
      coli = cut(mt[i, j], breaks = breaks, labels = 1:20)
      if (i == j & !sym & text.lower) {
        text(i, j, round(mt[i, j], 2), cex = cex.r)
        if (p.mat[i, j] > alpha) {
          text(i, j, "x", cex = cex.r * 2)
        }
      } else if (i < j & text.lower) {
        text(i, j, round(mt[i, j], 2), cex = cex.r)
        if (p.mat[i, j] > alpha) {
          text(i, j, "x", cex = cex.r * 2)
        }
      } else if (i > j & text.upper) {
        text(i, j, round(mt[i, j], 2), cex = cex.r)
        if (p.mat[i, j] > alpha) {
          text(i, j, "x", cex = cex.r * 2)
        }
      } else {
        points(i, j, pch = pch, cex = cex.sym, col = cols[coli])
        if (p.mat[i, j] > alpha) {
          text(i, j, "x", cex = cex.sym * 0.3)
        }
      }
    }
  }
}

sbi_corrplot = sbi$corrplot

#' FILE: sbi/man/sbi_corvar.Rd
#' \name{sbi$corvar}
#' \alias{sbi$corvar}
#' \alias{sbi_corvar}
#' \title{Create a Vector with a given Correlation to an other Vector}
#' \description{
#'   The function `sbi$corvar` can be used to create sample data following a certain
#'   correlation structure. This might be helpful for illustration purposes or to evaluate
#' }
#' \usage{sbi_corvar(x,r,mean=0,sd=1)}
#' \arguments{
#'   \item{x}{vector with numerical values}
#'   \item{r}{correlation value , must between -1 and 1}
#'   \item{mean}{mean for the requested data vector, default: 0}
#'   \item{sd}{standard deviation for the requested data vector, default: 1}
#' }
#' \value{numerical vector having the requested pearson correlation to `x`}
#' \examples{
#' set.seed(123)
#' A=rnorm(300,mean=160,sd=6)
#' B=sbi$corvar(A,r=0.7,mean=80,sd=4)
#' C=sbi$corvar(A,r=0.5,mean=40,sd=2)
#' D=sbi$corvar(B,r=0.4,mean=18,sd=1)
#' E=sbi$corvar(D,r=0.4,mean=30,sd=1)
#' df=data.frame(A=A,B=B,C=C,D=D,E=E)
#' summary(df)
#' round(cor(df),2)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_corvars]{sbi$corvars}}
#' FILE: sbi/R/corvar.R

sbi$corvar <- function (x,r,mean=0,sd=1) {
    mu2=mean
    y = stats::rnorm(length(x),mean=mu2,sd=sd)
    d <- data.frame(x = x, y = y)   
    corr <- r  # target correlation
    corr_mat <- matrix(corr, ncol = 2, nrow = 2)
    diag(corr_mat) <- 1
    mvdat <- MASS::mvrnorm(n = nrow(d), mu = c(0, 0), 
     Sigma = corr_mat, empirical = TRUE)  
    rx <- rank(mvdat[ , 1], ties.method = "first")
    ry <- rank(mvdat[ , 2], ties.method = "first")
    dx_sorted <- sort(d$x)
    dy_sorted <- sort(d$y)
    dvx=dx_sorted[rx]
    dvy=dy_sorted[ry]
    dvx2=x
    dvy2=dvy[order(dvx)]
    dvy2=dvy2[rank(dvx2,ties.method='random')]
    return(dvy2)
}   

sbi_corvar = sbi$corvar

#' FILE: sbi/man/sbi_corvars.Rd
#' \name{sbi$corvars}
#' \alias{sbi$corvars}
#' \alias{sbi_corvars}
#' \title{Create a Data frame with a given Correlation structure}
#' \description{
#'   The function `sbi$corvars` can be used to create sample data following a certain
#'   correlation structure. This might be helpful for illustration purposes or to evaluate
#' }
#' \usage{sbi_corvars(n,r.matrix,mu.vec)}
#' \arguments{
#'   \item{n}{number of values for each variable}
#'   \item{r.matrix}{matrix of correlation values, must be symmetric}
#'   \item{mu.vec}{means for the values of each variable, default: 0}
#' }
#' \value{data frame with `n` rows and `ncol(r.matrix)` columns}
#' \examples{
#' set.seed(123)
#' r.mt=matrix(c(1,0.7,0.4, 0.7,1,0.3, 0.4,0.3,1),
#'      byrow=TRUE,ncol=3)
#' mt.vars=sbi$corvars(100,r.mt,c(1,10,5))
#' summary(mt.vars)
#' cor(mt.vars)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_corvar]{sbi$corvar}}
#' FILE: sbi/R/corvars.R

sbi$corvars = function (n,r.matrix,mu.vec) {
    samples = n
    data = MASS::mvrnorm(n, mu=mu.vec, Sigma=r.matrix,
                   empirical=TRUE)
    return(data)
}

sbi_corvars = sbi$corvars


#' FILE: sbi/man/sbi_cramersV.Rd
#' \name{sbi$cramersV}
#' \alias{sbi$cramersV}
#' \alias{sbi_cramersV}
#' \title{Effect size for 2x2 and larger contingency tables}
#' \description{
#'   Calculate the effect size for contingency tables. 
#'   For 2x2 tables (df = 1), values of around 0.1 represent small effects, 0.3 medium effects, 
#'   and 0.5 or higher large effects. For tables with more categories (e.g., 3x3), 
#'   the thresholds are 0.07, 0.21, and 0.35.
#' }
#' \usage{sbi_cramersV(tab, correct = TRUE)}
#' \arguments{
#'   \item{tab}{A contingency table with counts, typically created using the \code{table} command for two variables.}
#'   \item{correct}{should Yates correction being applied, default: TRUE}
#' }
#' \value{Cramer's V value.}
#' \examples{
#' data(Titanic)
#' Titanic[1,1,,]
#' sbi$cramersV(Titanic[1,1,,])
#' azt = as.table(matrix(c(76, 399, 129, 332), byrow=TRUE, ncol=2))
#' rownames(azt) = c("AZT", "Placebo")
#' colnames(azt) = c("DiseaseProgress", "NoDiseaseProgress")
#' sbi$cramersV(azt)
#' }
#' \seealso{\link[sbi:sbi_cohensW]{sbi$cohensW}}
#' FILE: sbi/R/cramersV.R
sbi$cramersV <- function (tab, correct = TRUE) {
  owarn = options("warn")[[1]]
  options(warn = -1)
  t = min(dim(tab))
  val = sqrt(chisq.test(tab, correct = correct)$statistic / (sum(tab) * (t - 1)))[[1]]
  options(warn = owarn)
  return(val)
}
sbi_cramersV = sbi$cramersV

#' FILE: sbi/man/sbi_cv.Rd
#' \name{sbi$cv}
#' \alias{sbi$cv}
#' \alias{sbi_cv}
#' \title{Calculate the coefficient of variation}
#' \description{
#'   Calculate the coefficient of variation, which is the ratio of the standard
#'   deviation to the mean.
#' }
#' \usage{sbi_cv(x, na.rm = FALSE)}
#' \arguments{
#'   \item{x}{A numeric vector with positive values.}
#'   \item{na.rm}{Logical; if TRUE, NA values will be removed. Default is FALSE.}
#' }
#' \value{The coefficient of variation (CV).}
#' \examples{
#' cv = sbi$cv
#' cv(rnorm(20, mean = 100, sd = 4))
#' cv(c(1, 2, 3, 4))
#' cv(c(1, 2, 3, 4, NA))
#' cv(c(1, 2, 3, 4, NA), na.rm = TRUE)
#' }
#' \seealso{\link[sbi:sbi_cv]{sbi$sv}}

#' FILE: sbi/R/cv.R
sbi$cv <- function (x, na.rm = FALSE) {
  cv = 100 * sd(x, na.rm = na.rm) / mean(x, na.rm = na.rm)
  return(cv)
}
sbi_cv = sbi$cv

#' FILE: sbi/man/sbi_deg2rad.Rd
#' \name{sbi$deg2rad}
#' \alias{sbi$deg2rad}
#' \alias{sbi_deg2rad}
#' \title{Convert Angle in Degrees to Radians}
#' \description{Convert an angle from degrees to radians.}
#' \usage{sbi_deg2rad(x)}
#' \arguments{
#'   \item{x}{Angle in degrees.}
#' }
#' \value{The angle converted to radians.}
#' \examples{
#' sbi$deg2rad(180)  # Returns pi radians
#' sbi$rad2deg(sbi$deg2rad(360))  # Converts 360 degrees to radians and back to degrees
#' }
#' \seealso{\link[sbi:sbi_rad2deg]{sbi$rad2deg}}
#' FILE: sbi/R/deg2rad.R
sbi$deg2rad <- function (x) {
  (x * pi) / 180
}

sbi_deg2rad = sbi$deg2rad

#' FILE: sbi/man/sbi_df2md.Rd
#' \name{sbi$df2md}
#' \alias{sbi$df2md}
#' \alias{sbi_df2md}
#' \title{Convert a Data frame or a Matrix into a Markdown table}
#' \description{Converts a data frame or a matrix into a Markdown table.}
#' \usage{sbi_df2md(x, caption = '', rownames = TRUE)}
#' \arguments{
#'   \item{x}{matrix or data frame to convert.}
#'   \item{rownames}{logical; should the row names be included in the output, default: TRUE.}
#'   \item{caption}{optional character string for the table caption.}
#' }
#' \details{
#' This function is used to convert a data frame or matrix into a Markdown table, 
#' which can be directly rendered in RMarkdown documents. For more advanced usage, 
#' consider using packages like \code{kable} from the knitr package.
#' }
#' \value{The function outputs a Markdown table to stdout.}
#' \examples{ %options: results="asis"
#' data(swiss)
#' sbi$df2md(head(swiss))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/df2md.R
sbi$df2md <- function (x, caption = '', rownames = TRUE) {
  df <- x
  cn <- colnames(df)
  if (is.null(cn[1])) {
    cn <- as.character(1:ncol(df))
  }
  rn <- rownames(df)
  if (is.null(rn[1])) {
    rn <- as.character(1:nrow(df))
  }
  if (rownames) {
    headr <- paste0(c("| ", cn), sep = "|", collapse = '')
    sepr <- paste0(c('|', rep(paste0(c(rep('-', 3), "|"), collapse = ''), length(cn) + 1)), collapse = '')
  } else {
    headr <- paste0(c("| ", cn), sep = "|", collapse = '')
    sepr <- paste0(c('|', rep(paste0(c(rep('-', 3), "|"), collapse = ''), length(cn))), collapse = '')
  }
  st <- "|"
  for (i in 1:nrow(df)) {
    if (rownames) {
      st <- paste0(st, "**", as.character(rn[i]), "**|", collapse = '')
    }
    for (j in 1:ncol(df)) {
      if (j %% ncol(df) == 0) {
        st <- paste0(st, as.character(df[i, j]), "|", "\n", "|", collapse = '')
      } else {
        st <- paste0(st, as.character(df[i, j]), "|", collapse = '')
      }
    }
  }
  fin <- paste0(c(headr, sepr, substr(st, 1, nchar(st) - 1)), collapse = "\n")
  if (caption != '') {
    fin <- paste0(fin, '\n', caption, '\n')
  }
  cat(fin)
}

sbi_df2md = sbi$df2md

#' FILE: sbi/man/sbi_dict.Rd
#' \name{sbi$dict}
#' \alias{sbi$dict}
#' \alias{sbi_dict}
#' \title{Create list with unique Keys and Values - a Dictionary}
#' \description{Creates a key-value list, ensuring the keys are unique.}
#' \usage{sbi_dict(...)}
#' \arguments{
#'   \item{...}{key-value pairs to create a dictionary.}
#' }
#' \details{
#' This function creates a dictionary-like object in R using key-value pairs, where each key must be unique.
#' }
#' \value{A named list with unique keys.}
#' \examples{
#' options(error = print)
#' # Standard list allows duplicates:
#' l = list(a = 1, a = 2)
#' l$a
#' l[1]
#' l[2]
#' 
#' # Dictionary will not allow duplicates:
#' try({d = sbi$dict(a = 1, a = 1)})
#' d = sbi$dict(a = 1, b = 2)
#' d
#' sbi$is.dict(d)
#' options(error = NULL)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/dict.R
sbi$dict <- function (...) {
  l <- list(...)
  if (!sbi$is.dict(l)) {
    stop('Error: dict must have key-value pairs and keys cannot be duplicated!')
  }
  return(l)
}


sbi_dict = sbi$dict

#' FILE: sbi/man/sbi_dpairs.Rd
#' \name{sbi$dpairs}
#' \alias{sbi$dpairs}
#' \alias{sbi_dpairs}
#' \title{Improved Pairs plot considering the Data types}
#' \description{
#'   The function `dpairs` provides an improved pairs plot which accounts
#'   for the data type of the actual variables. It will plot in the 
#'   lower diagonal xy-plots, box-plots or assoc-plots depending on the 
#'   two data types. In the upper diagonal effect sizes and stars for the p-values
#'   for the tests (anova, t.test, chisq.test or cor.test will be shown. In the diagonal 
#'   the data distribution will be outlined. This plot is usually an useful visualization
#'   for 3-8 variables.
#' }
#' \usage{sbi_dpairs(data,col.box='grey80', col.xy="grey60", cex.diag=2, order=TRUE, pch=19)}
#' \arguments{
#'   \item{data}{data frame with columns of class factor, numeric or integer}
#'   \item{col.box}{colors for the boxplots, either a single value or a vector of colors for each
#'      level of a factor variable, default: 'grey80'}
#'   \item{col.xy}{colors for the xy-plots, either a single value of a vector which is as long as
#'      the number of data points, default: 'grey60'}
#'   \item{cex.diag}{character expansion for the diagonal texts}
#'   \item{order}{should the variables be ordered by data type and name, this is recommended
#'      as it orders the plots, starting with assocplots, then boxplots and finally xyplots, default: TRUE}
#'   \item{pch}{plotting character for xy-plots, default 19 (round circle)}
#' }
#' \examples{ %options: fig.width=8,fig.height=8
#' data(iris)
#' dpairs=sbi$dpairs
#' par(omi = c(0.8, 0.4,0.4,0.4))
#' dpairs(iris,col.box=2:4,col.xy=rep(c(2:4),each=50), cex.diag=1.6)
#' sbi$dpairs_legend(levels(iris$Species),col=2:4,cex=1)
#' par(omi=c(0.5,0.5,0.8,0.2))
#' btwt=MASS::birthwt; 
#' for (col in c('low','race','smoke','ptl','ht','ui','ftv')) { 
#'    btwt[,col]=as.factor(btwt[,col]) 
#'  }
#' dpairs(btwt[,2:8],cex.diag=1.6)
#' mtext('Birth-Weight data',side=3,outer=TRUE,cex=1.5,line=1)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_dpairs_legend]{sbi$dpairs_legend}}
#' FILE: sbi/R/dpairs.R

sbi$dpairs <- function (data,col.box='grey80',col.xy="grey60",cex.diag=2,
                    order=TRUE,pch=19) {
    oop=options()
    opar=par()
    options(warn=-1)
    attach(sbi)
    if (any(class(data) %in% "tbl_df")) {
        data=as.data.frame(data)
    }
    if (order) {
        data=data[,sort(colnames(data))]
        res=c(); for (i in 1:ncol(data)) { res=c(res,class(data[,i])) }
        idx=order(res)
        data=data[,idx]
    }
    mai=rep(0.0,4)
    par(mfrow=c(ncol(data),ncol(data)),mai=mai)
    cnames=colnames(data)
    for (i in 1:ncol(data)) {
        for (j in 1:ncol(data)) {
            if (i == j) {
                plot(1,type='n',xlab='',ylab='',axes=FALSE,xlim=c(0,1),ylim=c(0,1))
                text(0.5,0.5,cnames[i],cex=cex.diag)
                par(mai=rep(0,4))
                box(lty=3,col='grey70')
                if (class(data[,i]) == "factor") {
                    rect(0.1,0.1,0.9,0.3,col="grey90")
                    for (ci in cumsum(prop.table(table(data[,i])))) {
                        x=0.1+0.8*ci
                        lines(x=c(x,x),y=c(0.1,0.3))
                    }
                }
                if (class(data[,i]) %in% c("numeric","integer")) {
                    ds=density(data[,i],na.rm=TRUE)
                    ds$x=ds$x-min(ds$x)
                    ds$x=ds$x/max(ds$x)
                    ds$y=(ds$y/max(ds$y)*0.3)
                    polygon(ds,col='grey80')
                }
                par(mai=mai)
            } else if (i > j) {
                if (class(data[,i]) %in% c("numeric","integer") & class(data[,j]) %in% c("numeric","integer")) {
                    plot(data[,i] ~ data[,j],xlab='',ylab='',axes=FALSE,pch=pch,
                         col=col.xy)
                    box(col='grey70')
                    if (j+1 == i) {
                        #axis(3)
                        #axis(4)
                    }
                    if (j == 1) {
                        axis(2)
                    }
                    if (i == ncol(data)) {
                        ticks=axTicks(1) 
                        axis(1,at=ticks[1:(length(ticks)-1)],labels=ticks[1:(length(ticks)-1)],col='grey70')
                    }
                } else if (class(data[,i]) == "factor" & class(data[,j]) == "factor") {
                    par(mai=rep(0.3,4))
                    sbi$assoc(t(table(data[,i],data[,j])))
                    par(mai=rep(0,4))
                    box(lty=3,col='grey70')
                    par(mai=mai)
                } else if (class(data[,i]) %in% c("numeric","integer")) {
                    boxplot(data[,i] ~ data[,j],col=col.box,axes=FALSE)
                    if (j+1 == i) {
                        #axis(3,at=1:length(levels(data[,j])),labels=levels(data[,j]))
                        #axis(4)
                    } 
                    if (j == 1) {
                        ticks=axTicks(2) 
                        axis(2,at=ticks[1:(length(ticks)-1)],labels=ticks[1:(length(ticks)-1)],col='grey70')
                    }
                    if (i == ncol(data)) {
                        axis(1,at=1:length(levels(data[,j])),labels=levels(data[,j]),col="grey70")
                    }

                    box(col="grey70")
                } else if (class(data[,j]) %in% c("numeric","integer")) {
                    boxplot(data[,j] ~ data[,i],col=col.box,axes=FALSE)
                    if (j == 1) {
                        axis(2)
                    }
                    if (i == ncol(data)) {
                        axis(1,at=1:length(levels(data[,j])),labels=levels(data[,j]))
                    }
                    box()

                } 
            } else {
                if (class(data[,i]) %in% c("numeric","integer") & class(data[,j]) %in% c("numeric","integer")) {
                    r=cor.test(data[,i],data[,j])
                    rs=cor.test(data[,i],data[,j],method='spearman')
                    plot(1,type='n',xlab='',ylab='',axes=FALSE,xlim=c(0,1),ylim=c(0,1))
                    text(0.5,0.59,bquote("" ~ r[P] ~ .(sprintf(" = %.2f%s",r$estimate,sbi$report_pval(r$p.value,star=TRUE)))),cex=1.5)
                    text(0.5,0.41,bquote("" ~ r[S] ~ .(sprintf(" = %.2f%s",rs$estimate,sbi$report_pval(rs$p.value,star=TRUE)))),cex=1.5)
                } else if (class(data[,i]) == "factor" & class(data[,j]) == "factor") {
                    cw=sbi$cohensW(table(data[,i],data[,j]))
                    chsq=chisq.test(table(data[,i],data[,j]))
                    plot(1,type='n',xlab='',ylab='',axes=FALSE,xlim=c(0,1),ylim=c(0,1))
                    text(0.5,0.5,sprintf("Cohen's w =\n%.2f %s",cw,sbi$report_pval(chsq$p.value,star=TRUE)),cex=1.5)
                    
                } else if (class(data[,i]) %in% c("numeric","integer")) {
                    if (length(levels(data[,j]))==2) {
                        tt=t.test(data[,i] ~ data[,j]) 
                        cd=sbi$cohensD(data[,i],data[,j])
                        plot(1,type='n',xlab='',ylab='',axes=FALSE,xlim=c(0,1),ylim=c(0,1))
                        text(0.5,0.5,sprintf("Cohen's d =\n%.2f %s",cd,sbi$report_pval(tt$p.value,star=TRUE)),cex=1.5)
                    } else {
                        raov=aov(data[,i] ~ data[,j]) 
                        #recover()
                        rs=sbi$eta_squared(raov)
                        pval=sbi$report_pval(summary(raov)[[1]][1,5],star=TRUE)
                        plot(1,type='n',xlab='',ylab='',axes=FALSE,xlim=c(0,1),ylim=c(0,1))
                        text(0.5,0.5,bquote(eta~2~sprintf(" = %.2f %s",rs,pval)),cex=1.5)
                    }
                } else if (class(data[,j]) %in% c("numeric","integer")) {
                    if (length(levels(data[,i]))==2) {
                        tt=t.test(data[,j] ~ data[,i]) 
                        cd=sbi$cohensD(data[,j],data[,i])
                        plot(1,type='n',xlab='',ylab='',axes=FALSE,xlim=c(0,1),ylim=c(0,1))
                        text(0.5,0.5,sprintf("Cohen's d =\n%.2f %s",cd,sbi$report_pval(tt$p.value,star=TRUE)),cex=1.5)
                    } else {
                        raov=aov(data[,j] ~ data[,i]) 
                        rs=sbi$eta_squared(raov)
                        pval=sbi$report_pval(summary(raov)[[1]][1,5],star=TRUE)
                        plot(1,type='n',xlab='',ylab='',axes=FALSE,xlim=c(0,1),ylim=c(0,1))
                        val=sprintf("%.2f %s",rs,pval)
                        text(0.5,0.5,bquote("" ~ eta^2 ~ " = " ~ .(val)),cex=1.5)
                    }
                } 
                par(mai=rep(0,4))
                box(lty=3,col='grey70')
                par(mai=mai)
            }
        }
    }
    detach(sbi)
    par(opar)    
    options(oop)

}
sbi_dpairs = sbi$dpairs

#' FILE: sbi/man/sbi_dpairs_legend.Rd
#' \name{sbi$dpairs_legend}
#' \alias{sbi$dpairs_legend}
#' \alias{sbi_dpairs_legend}
#' \title{Adding legend top or bottom to a `sbi$dpairs` or the standard `pairs` plot}
#' \description{
#'   The function `sbi$dpairs_legend` allows the user to place a legend outside of a 
#'   pairs or dpairs plot.}
#' \usage{sbi_dpairs_legend(labels,col='grey80',pch=15,side="bottom",cex=2,...)}
#' \arguments{
#'   \item{labels}{txt labels to be plotted}
#'   \item{col}{colors for the plotting characters}
#'   \item{pch}{plotting symbol, default: 15}
#'   \item{side}{where to place the legend, 'top' or 'bottom', default: 'bottom'}
#'   \item{cex}{the character expansion for the legend, default: 2}
#'   \item{\ldots}{other arguments delegated to the legend command}
#' }
#' \examples{ %options: fig.width=8,fig.height=8
#' data(iris)
#' par(omi = c(0.8, 0.4,0.8,0.4)) # reserve some space top and bottom
#' sbi$dpairs(iris,col.box=2:4,col.xy=rep(c(2:4),each=50),cex.diag=1.6)
#' sbi$dpairs_legend(levels(iris$Species),col=2:4,cex=1.6)
#' mtext('Iris Data',side=3,outer=TRUE,cex=2,line=1)
#' # simple example with outer legend on a single plot
#' par(omi = c(0.5, 0.3,0.3,0.1))
#' plot(c(1:3),pch=15,col=2:4,cex=2,ylim=c(0,4))
#' sbi$dpairs_legend(label=LETTERS[1:3],col=2:4,cex=1.5)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_dpairs]{sbi$dpairs}}
#' FILE: sbi/R/dpairs_legend.R

sbi$dpairs_legend <- function (labels,col='grey80',pch=15,side="bottom",cex=2,...) {
    opar=par()
    options(warn=-1)
    par(fig = c(0, 1, 0, 1), oma = c(0, 0, 0, 0), mar = c(0, 0, 0, 0), new = TRUE)
    plot(0, 0, type = "n", bty = "n", xaxt = "n", yaxt = "n")
    legend(side, labels, xpd = TRUE, horiz = TRUE, inset = c(0,0), 
           bty = "n", pch = pch, col = col, cex = cex,...)
    par(opar)
}
sbi_dpairs_legend = sbi$dpairs_legend


#' FILE: sbi/man/sbi_drop_na.Rd
#' \name{sbi$drop_na}
#' \alias{sbi$drop_na}
#' \alias{sbi_drop_na}
#' \title{Removes all Rows where any of the given columns contain a NA}
#' \description{
#'    More sophisticated then `na.omit`. In contrast to this method, `sbi$drop_na` just
#'    checks the given columns to delete rows which have any NA in these two columns in the given rows. 
#'    This mimics the `tidyr::drop_na` function.
#' }
#' \usage{sbi_drop_na(x,cols)}
#' \arguments{
#'   \item{x}{data frame or matrix}
#'   \item{cols}{columns to check for NA's}
#' }
#' \examples{
#' data(iris)
#' ir=iris
#' ir[c(1,3),1]=NA
#' ir[2,2]=NA
#' ir[4,4]=NA
#' head(ir)
#' head(na.omit(ir)) # removes all rows with an NA somewhere
#' head(sbi$drop_na(ir,1:2)) # just checks the first two columns
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/drop_na.R

sbi$drop_na <- function (x,cols) { 
    idx=which(apply(!is.na(x[,cols]),1,all)); return(x[idx,]) 
} 
sbi_drop_na = sbi$drop_na

#' FILE: sbi/man/sbi_es_plot.Rd
#' \name{sbi$es_plot}
#' \alias{sbi$es_plot}
#' \alias{sbi_es_plot}
#' \title{effect size plot for a vector of effect sizes}
#' \description{
#' Displays barplot for a vector of effect siue measures with grid lines for cohen's rule of thumb.
#' }
#' \usage{sbi_es_plot(x,names=NULL, sort=TRUE, col="spectral", ylim=NULL, ...)}
#' \arguments{
#'  \item{x}{vector of effect size values, usually between -1 and 1}
#'  \item{names}{optional namaes argument, if not given x should have names}
#'  \item{sort}{should the values being sorted, default: TRUE}
#'  \item{col}{either a single color name like spectral, salmon or two color
#'          names or a list of 10 colors, default: 'spectral'}
#'  \item{ylim}{limits for the y-axis, if not given calculated based on the data}
#'  \item{\ldots}{arguments delegated to the plot function}
#' }
#' \examples{
#' x=c(-0.3,0.2,0.6,0.2,0.1,0.02)
#' names(x)=LETTERS[1:6]
#' sbi$es_plot(x,xlab="Variable",ylab="Effect Size - Cohen's w")
#' sbi$es_plot(x,col=c(4,2),xlab="Variable",ylab="Effect Size - Cohen's w")
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/es_plot.R

sbi$es_plot <- function (x, names = NULL, sort = TRUE, col = "spectral", ylim=NULL,...) {
    
    if (col[1] == "spectral") {
        cols = rev(hcl.colors(12, "Spectral")[2:11])
    } else if (length(col) == 1) {
        cols = rep(col, 10)
    } else if (length(col) == 2) {
        cols = c(rep(col[1], 5), rep(col[2], 5))
    } else if (length(col)== 10) {
        cols=col
    } else {
        stop("Error: Wrong color definition! Must be either 'spectral' or a list of one, two or ten colors!")
    }
    yl = max(abs(x)) * 1.1
    if (missing(ylim)) {
        if (any(x < 0) & any(x > 0)) {
            ylim = c(-yl, yl)
        }
        else if (any(x > 0)) {
            ylim = c(0, yl)
        }
        else {
            ylim = c(-yl, yl)
        }
    }
    plot(1, type = "n", xlim = c(0.5, length(x) + 0.5), ylim = ylim, 
         axes = FALSE, ...)
    if (max(ylim)<1.2) {
        abline(h = c(-0.5, -0.3, -0.1, 0, 0.1, 0.3, 0.5), lwd = 0.8, 
               lty = 3)
    } else {
        grid()
    }
    box()
    if (is.null(names(x)) & !is.null(names)) {
        names(x) = names
    }
    if (sort) {
        x = sort(x)
    }
    col = cols[as.numeric(cut(x, breaks = seq(-1, 1, by = 0.2),include.lowest=TRUE))]
    col[ which(x < -1)]=cols[1]
    col[ which(x >  1)]=cols[10]
    print(col)
    axis(1, labels = names(x), at = 1:length(x))
    axis(2)
    for (i in 1:length(x)) {
        ccol = col[i]
        rect(i - 0.45, 0, i + 0.45, x[i], col = ccol)
    }
}

sbi_es_plot = sbi$es_plot

#' FILE: sbi/man/sbi_epsilon_squared.Rd
#' \name{sbi$epsilon_squared}
#' \alias{sbi$epsilon_squared}
#' \alias{sbi_epsilon_squared}
#' \title{Calculate the Effect size Epsilon-squared for Variables of a Kruskal test}
#' \description{Calculate the epsilon-squared effect size for Kruskal-Wallis tests.}
#' \usage{sbi_epsilon_squared(x, y = NULL)}
#' \arguments{
#'   \item{x}{a vector with numerical values or a linear model or an aov object.}
#'   \item{y}{a vector with factor values or a second numerical variable, or NULL if \code{x} is a model.}
#' }
#' \details{
#'   The function calculates the epsilon-squared value as a measure of effect size for Kruskal-Wallis tests. 
#'   Cohen's rule of thumb is 0.01-0.09 (small), 0.09-0.25 (medium), and above 0.25 (large).
#' }
#' \value{Returns the epsilon-squared value for the given variables.}
#' \examples{
#' data(iris)
#' sbi$epsilon_squared(iris$Sepal.Length, iris$Species)
#' data(ToothGrowth)
#' sbi$epsilon_squared(ToothGrowth$len, as.factor(ToothGrowth$dose))
#' cor(ToothGrowth$len, ToothGrowth$dose, method="spearman")^2
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_eta_squared]{sbi$eta_squared}}
#' FILE: sbi/R/epsilon_squared.R
sbi$epsilon_squared <- function (x, y = NULL) {
  if (class(y) %in% c("numeric", "integer")) {
    H = unname(kruskal.test(list(x, y))$statistic)
    n = length(x[which(!is.na(x) & !is.na(y))])
  } else {
    H = unname(kruskal.test(x ~ y)$statistic)
    n = sum(table(x, y))  # Remove NAs
  }
  es = H / ((n^2 - 1) / (n + 1))
  return(unlist(es))
}

sbi_epsilon_squared = sbi$epsilon_squared

#' FILE: sbi/man/sbi_eta_squared.Rd
#' \name{sbi$eta_squared}
#' \alias{sbi$eta_squared}
#' \alias{sbi_eta_squared}
#' \title{Calculate the Effect size Eta-squared for an Anova or a Linear model}
#' \description{Calculate the eta-squared effect size for ANOVA or linear models.}
#' \usage{sbi_eta_squared(x, y = NULL)}
#' \arguments{
#'   \item{x}{a vector with numerical values or a linear model or an aov object.}
#'   \item{y}{either a factor or NULL if \code{x} is given as a model.}
#' }
#' \details{
#'   The function calculates the eta-squared value, which can be used to interpret effect size in ANOVA or linear models. Cohen's rule of thumb is 0.01-0.09 (small), 0.09-0.25 (medium), and above 0.25 (large).
#' }
#' \value{Returns the eta-squared value for the given variables or model.}
#' \examples{
#' data(iris)
#' sbi$eta_squared(iris$Sepal.Length, iris$Species)
#' sbi$eta_squared(lm(iris$Sepal.Length ~ iris$Species))
#' sbi$eta_squared(aov(iris$Sepal.Length ~ iris$Species))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_epsilon_squared]{sbi$epsilon_squared}}
#' FILE: sbi/R/eta_squared.R
sbi$eta_squared <- function (x, y = NULL) {
  if (class(x)[1] == "lm") {
    mod = x
    if (length(attr(mod$terms, "dataClasses")) == 2) {
      return(summary(mod)$r.squared)
    } else {
      class(x) = "aov"
      return(sbi$eta_squared(x))
    }
  } else if (class(x)[1] == "aov") {
    mod = x
    ss = sum(summary(mod)[[1]][, 2])
    sq = summary(mod)[[1]][, 2] / ss
    names(sq) = rownames(summary(mod)[[1]])
    sq = sq[1:(length(sq) - 1)]
    return(sq)
  } else if (class(x)[1] == "numeric" & class(y)[1] == "factor") {
    mod = aov(x ~ y)
    return(as.vector((sbi$eta_squared(mod))))
  } else {
    stop("Error: wrong call of 'eta_squared'! Call either 'sbi$eta_squared(num, factor)' or with 'sbi$eta_squared(lm(num ~ factor))'!")
  }
}

sbi_eta_squared = sbi$eta_squared

#' FILE: sbi/man/sbi_error_plot.Rd
#' \name{sbi$error_plot}
#' \alias{sbi$error_plot}
#' \alias{sbi_error_plot}
#' \title{Create a png file with an error message}
#' \description{Helps in debugging errors in case image creation is expected.}
#' \usage{sbi_error_plot(message, filename=NULL, ...)}
#' \arguments{
#'   \item{message}{The message to display in the middle of the plot.}
#'   \item{filename}{The name of the file to create, should be a PNG file, default: NULL}
#'   \item{\ldots}{remaining arguments which are delegated to the text function}
#' }
#' \details{
#' This function allows in R code for instance in R Markdown document to produce images
#' with error message without breaking the code as the document assumes an image to be created.
#' }
#' \examples{
#' sbi$error_plot("Error:\nThis is an severe error!","img/error.png")
#' } %## ![](img/error.png)
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/error_plot.R

sbi$error_plot <- function (message,filename=NULL,...) {
    if (!is.null(filename)&grepl("png$",filename)) {
        if (file.exists(filename)) {
            return(filename)
        }
        png(filename,height=200,width=400)
    }
    plot(1,type="n",xlab="",ylab="",axes=FALSE,xlim=c(0,1),ylim=c(0.25,0.75))
    box()
    text(0.5,0.5,message,col='red',...)
    if (!is.null(filename)) {
        dev.off()
        return(filename)
    }
    
}
sbi_error_plot = sbi$error_plot

#' FILE: sbi/man/sbi_file.cat.Rd
#' \name{sbi$file.cat}
#' \alias{sbi$file.cat}
#' \alias{sbi_file.cat}
#' \title{Displays a File to the Terminal}
#' \description{This function reads a text file and displays it in the terminal.}
#' \usage{sbi_file.cat(filename)}
#' \arguments{
#'   \item{filename}{The name of the text file to display.}
#' }
#' \details{
#' This function reads the contents of a text file and returns it as a string, which can be displayed in the terminal.
#' }
#' \value{A string containing the contents of the file.}
#' \examples{
#' fname=tempfile()
#' fout=file(fname,"w")
#' cat("hello readme\n",file=fout)
#' close(fout)
#' sbi$file.cat(fname)
#' }
#' \seealso{\link[sbi:sbi_file.head]{sbi$file.head}}
#' FILE: sbi/R/file.cat.R
sbi$file.cat <- function (filename) {
  return(paste(readLines(filename), collapse="\n"))
}

sbi_file.cat = sbi$file.cat

#' FILE: sbi/man/sbi_file.head.Rd
#' \name{sbi$file.head}
#' \alias{sbi$file.head}
#' \alias{sbi_file.head}
#' \title{Displays the first Lines of a File}
#' \description{This function displays the first \code{n} lines of a text file.}
#' \usage{sbi_file.head(filename, n=6)}
#' \arguments{
#'   \item{filename}{The name of the text file to read.}
#'   \item{n}{The number of lines to display from the beginning of the file, default is 6.}
#' }
#' \details{
#' This function reads the first \code{n} lines of a text file and returns them as a vector of strings.
#' }
#' \value{A character vector containing the first \code{n} lines of the file.}
#' \examples{
#' fname=tempfile()
#' fout=file(fname,"w")
#' for (i in 1:20) {
#'    cat(paste(i, "hello readme\n",file=fout))
#' }
#' close(fout)
#' sbi$file.head(fname, n = 10)
#' }
#' \seealso{\link[sbi:sbi_file.cat]{sbi$file.cat}}

#' FILE: sbi/R/file.head.R
sbi$file.head <- function (filename, n=6) {
  if (!file.exists(filename)) {
    stop(paste('Error! File', filename, 'does not exist!'))
  }
  fin = file(filename, 'r')
  res = readLines(fin, n = n)
  close(fin)
  return(res)
}

sbi_file.head = sbi$file.head

#' FILE: sbi/man/sbi_flow.Rd
#' \name{sbi$flow}
#' \alias{sbi$flow}
#' \alias{sbi_flow}
#' \title{Create simple flowcharts with different shapes and arrows}
#' \description{
#'   The \code{sbi$flow} function allows you to create simple flowcharts with various shapes 
#'   (rectangles, circles, diamonds, etc.) and arrows or lines between them. You can specify 
#'   coordinates using chessboard notation (e.g., 'A1', 'C3') for placing shapes and drawing 
#'   connections.
#'   Using the shapes 'fstart','fnext' and 'fend' simple process charts can be created.
#' }
#' \usage{
#' sbi_flow(x, y = NULL, z = NULL, x.incr = 0, y.incr = 0, 
#'          lab = "", family = "", type = "arrow", axes = FALSE, lwd = 2, 
#'          width = 1, height = 0.5, cex = 1, col = "skyblue", border = "black", 
#'          arrow.col = "black", cut = 0.6, shadow = TRUE, shadow.col = "#bbbbbb99", ...)
#' }
#' \details{
#' This function provides an easy-to-use tool for creating simple flowcharts in R. You can 
#' customize the shapes, lines, arrows, labels, colors, and more to create flowcharts that 
#' fit your specific needs. For more advanced diagrams, consider using packages such as \code{diagram}.
#' }
#' \arguments{
#'   \item{x}{Coordinate(s) in chessboard notation like 'A1', 'C3', etc.}
#'   \item{y}{Coordinate(s) in chessboard notation. If given, assumes a line or arrow. Default: \code{NULL}.}
#'   \item{z}{Optional third coordinate for bezier curves/arrow. Default: \code{NULL}.}
#'   \item{x.incr}{Optional increment in x direction. Default: \code{0}.}
#'   \item{y.incr}{Optional increment in y direction. Default: \code{0}.}
#'   \item{lab}{Label(s) for a node shown as a rectangle. Default: \code{""}.}
#'   \item{family}{Font family for node labels. Default: \code{""}.}
#'   \item{type}{Shape type or arrow. Options include "arrow", "line", "fstart","fnext", "fend",
#'    "rect", "circle", "doc", "ellipse", "hexagon", "diamond", etc. Default: \code{"arrow"}.}
#'   \item{axes}{Logical; show axes on the plot. Default: \code{FALSE}.}
#'   \item{lwd}{Line width for arrows or lines. Default: \code{2}.}
#'   \item{width}{Width of shape. Default: \code{0.6}.}
#'   \item{height}{Height of shape. Default: \code{0.3}.}
#'   \item{cex}{Text expansion for labels. Default: \code{1}.}
#'   \item{col}{Background color(s) for the shape. Default: \code{"skyblue"}.}
#'   \item{border}{Border color for the shape. Default: \code{"black"}.}
#'   \item{arrow.col}{Arrow color. Default: \code{"black"}.}
#'   \item{cut}{Position of the arrow cut (relative position between 0 and 1). Default: \code{0.6}.}
#'   \item{shadow}{Logical; add a shadow to the shape. Default: \code{TRUE}.}
#'   \item{shadow.col}{Color of the shadow. Default: \code{"#bbbbbb99"}.}
#'   \item{...}{Additional graphical parameters passed to plot functions.}
#' }
#' \examples{
#' font <- ""
#' if (requireNamespace("showtext", quietly = TRUE)) {
#'    library(showtext)
#'    ## Loading Google fonts (https://fonts.google.com/)
#'    font_add_google("Gochi Hand", "gochi")
#'    font_add_google("Schoolbell", "bell")
#' 
#'    ## Automatically use showtext to render text
#'    showtext_auto()
#' }
#' flow <- sbi$flow
#' flow(4, 4, axes = TRUE, cex.axis = 3, family = font)
#' grid()
#' flow("A1", "C1", lwd = 3)
#' flow("A1", "B4", lwd = 3)
#' flow("B4", "D4", lwd = 3, cut = 0.9)
#' flow("D4", "D3", lwd = 3, type = "line")
#' flow("C1", "D3", lwd = 3, arrow.col = "salmon", type = "line")
#' flow("C1", "D1", lwd = 3, arrow.col = "salmon", type = "line")
#' flow("D1", "D3", lwd = 3, arrow.col = "salmon", type = "line")
#' flow("A1", lab = "Hello", width = 1.2, height = 0.8, cex = 1.2)
#' flow("C1", lab = "World!", col = "salmon", width = 1.2, height = 0.8, cex = 1.2)
#' flow("B4", lab = "B4", cex = 1.2)
#' flow("D3", lab = "This is\nD3", cex = 1.2, col = "cornsilk", height = 0.7)
#' flow(4,2)
#' flow("A2",lab="2016",type="text",cex=2.4)
#' flow("B2",lab="2017",type="text",cex=2.4)
#' flow("C2",lab="2018",type="text",cex=2.4)
#' flow("D2",lab="2019",type="text",cex=2.4)
#' flow("A1",lab="Start",type="fstart",col="cornsilk",cex=2.4,width=1.1,shadow=FALSE)
#' flow("B1",lab="  Next",type="fnext",col="cornsilk",cex=2.4,width=1.1,shadow=FALSE)
#' flow("C1",lab="  Next",type="fnext",col="cornsilk",cex=2.4,width=1.1,shadow=FALSE)
#' flow("D1",lab="  End",type="fend",col="cornsilk",cex=2.4,width=1.1,shadow=FALSE)
#' } 
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/flow.R
sbi$flow = function (x, y = NULL, z = NULL, x.incr = 0, y.incr = 0, lab = "", family = "",
                     type = "arrow", axes = FALSE, lwd = 2, width = 1, height = 0.5, 
                     cex = 1, col = "skyblue", border = "black", arrow.col = "black", 
                     cut = 0.6, shadow = TRUE, shadow.col = "#bbbbbb99", ...) {
  
    # Debugging output to ensure lab and type are correctly passed
    f2v = function(x) {
        col = substr(x, 1, 1)
        col = as.integer(which(LETTERS == col)) + x.incr
        row = as.integer(substr(x, 2, 2)) + y.incr
        return(c(col, row))
    }
    # Handle multiple input coordinates
    if (length(x) > 1) {
        for (i in 1:length(x)) {
            if (length(y) == length(x)) {
                yi = y[i]
            } else {
                yi = y
            }
            if (length(lab) == length(x)) {
                labi = lab[i]
            } else {
                labi = lab
            }
            if (length(col) == length(x)) {
                coli = col[i]
            } else {
                coli = col
            }
            sbi$flow(x = x[i], y = yi, x.incr = x.incr, y.incr = y.incr, lab = labi, family = family, 
                     type = type, axes = axes, lwd = lwd, width = width, height = height, 
                     cex = cex, col = coli, border = border, arrow.col = arrow.col, 
                     cut = cut, shadow = shadow, shadow.col = shadow.col, ...)
        }
        return()
    }
    
    # Case when both x and y are numeric (setup board)
    if (is.numeric(x) & is.numeric(y)) {
        plot(1, type = "n", xlim = c(0.5, x + 0.5), ylim = c(0.5, y + 0.5), 
             xlab = "", ylab = "", axes = FALSE, ...)
        if (axes) {
            axis(2, lwd = 0, family = family)
            axis(1, at = 1:x, labels = LETTERS[1:x], lwd = 0, family = family)
            box()
        }
        sbi$FLOWFONT = family
    }
    
    # Handle arrows or lines for coordinates like "A1", "C1", etc.
    else if (grepl("^[A-Z][0-9]+", x) && !is.null(y) && grepl("^[A-Z][0-9]+", y)) {
        from = f2v(x)
        to = f2v(y)
        if (type == "arrow") {
            hx <- (1 - cut) * from[1] + cut * to[1]
            hy <- (1 - cut) * from[2] + cut * to[2]
            arrows(hx, hy, to[1], to[2], lwd = lwd, code = 0, col = arrow.col, ...)
            for (a in c(20, 15, 10, 5)) {
                arrows(from[1], from[2], hx, hy, length = 0.05 * lwd, angle = a, lwd = lwd, col = arrow.col, ...)
            }
        } else {
            lines(x = c(from[1], to[1]), y = c(from[2], to[2]), lwd = lwd, col = arrow.col, ...)
        }
    }
    
    # Handle nodes (rectangles, text, etc.)
    else if (grepl("^[A-Z][0-9]+", x)) {
        pos = f2v(x)
        if (type != "text") {
            if (type == "arrow") { type = "rectangle" }
            poly = sbi$shape(0, 0, type = type, width = width, height = height, ...)
        }
        if (shadow & type != "text") {
            polygon(poly$x + pos[1] + 0.05, poly$y + pos[2] - 0.05, col = shadow.col, border = shadow.col)
        }
        if (type != "text") {
            polygon(poly$x + pos[1], poly$y + pos[2], col = col, border = border)
        }
        text(pos[1], pos[2], labels=lab, cex = cex, family = sbi$FLOWFONT, ...)
    }
}

sbi_flow = sbi$flow

#' FILE: sbi/man/sbi_fmt.Rd
#' \name{sbi$fmt}
#' \alias{sbi$fmt}
#' \alias{sbi_fmt}
#' \title{Python like string formatting}
#' \description{
#' This function implements Python like string formatting using curly braces as placeholder.
#' }
#' \usage{sbi_fmt(str,...)}
#' \arguments{
#'   \item{str}{string with curly brace place holders, either empty or with numbers}
#'   \item{...}{variables or values used to replace the curly brace placeholders}
#' }
#' \details{
#' The function implements features empty pairs of curly braces as well as numbered curly brace pairs to replace them
#' using the given variables or strings. 
#' }
#' \value{
#'  string with curly braces replaced by the given values
#' }
#' \examples{
#' sbi$fmt('I can say {} {}!',"Hello", "World")
#' sbi$fmt('I can say {2} {1}!',"World", "Hello")
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/fmt.R
sbi$fmt <- function (str,...) {
    args=list(...);
    if (class(args[[1]]) == 'list') {
        args=args[[1]]
    }
    for (i in 1:length(args)) {
        str=sub("\\{\\}",args[[i]],str)
        str=sub(paste("\\{",i,"\\}",sep=''),
                args[[i]],str)
    }
    return(str)
}

sbi_fmt= sbi$fmt

#' FILE: sbi/man/sbi_fscale.Rd
#' \name{sbi$fscale}
#' \alias{sbi$fscale}
#' \alias{sbi_fscale}
#' \title{feature scaling into a value range}
#' \description{
#' Linearly transforms all data into a specific range where the lowest value is per default 0 and the 
#' highest value is 1.
#' }
#' \usage{sbi_fscale(x, from=0, to=1)}
#' \arguments{
#'   \item{x}{vector, matrix, or data frame with  numerical values, factor columns in data frames are ignored}
#'   \item{from}{value of the minimum, default: 0}
#'   \item{to}{value of the maximum, default: 1}
#' }
#' \value{
#'  The given data structure with the values mapped into a from-to range.
#' }
#' \examples{
#' data(iris)
#' head(iris)
#' head(sbi$fscale(iris,from=1,to=5))
#' summary(sbi$fscale(iris,from=1,to=5))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}.}

#' FILE: sbi/R/fscale.R
sbi$fscale = function (x,from=0,to=1) {
    if (is.matrix(x) | is.data.frame(x)) {
        for (i in 1:ncol(x)) {
            x[,i]=sbi$fscale(x[,i],from=from,to=to)
        }
    } else if (is.numeric(x)) {
       x=(x-min(x,na.rm=TRUE))/(max(x,na.rm=TRUE)-min(x,na.rm=TRUE))
       x=x*(to-from)+from
    }
    return(x)
}

sbi_fscale = sbi$fscale


#' FILE: sbi/man/sbi_gmean.Rd
#' \name{sbi$gmean}
#' \alias{sbi$gmean}
#' \alias{sbi_gmean}
#' \title{geometric mean of a numerical vector}
#' \description{
#' Calculate the geometric mean of a numerical vector. All values in `x` should be above zero.
#' }
#' \usage{sbi_gmean(x, na.rm=FALSE)}
#' \arguments{
#'   \item{x}{vector with positive numerical values}
#'  \item{na.rm}{should NA's be removed, default: FALSE}
#' }
#' \value{
#'  The geometric mean of the given vector
#' }
#' \examples{
#' gmean=sbi$gmean
#' x=10; y=20; z = 30
#' gmean(c(x,y,z))
#' gmean(c(x+0.5*x,y,z))
#' gmean(c(x,y+0.5*y,z))
#' gmean(c(x,y,z+z*0.5))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_hmean]{sbi$hmean}.} 
#' FILE: sbi/R/gmean.R
sbi$gmean <- function (x,na.rm=FALSE) {
    idx=which(!is.na(x))
    if (na.rm) {
        x=x[idx]
    } else if (length(idx)!= length(x)) {
        return(NA)
    }
    s=x[1]
    for (i in 2:length(x)) {
        s=s*x[i]
    }
    return(s^(1/length(x)))
}


sbi_gmean = sbi$gmean


#' FILE: sbi/man/sbi_hmean.Rd
#' \name{sbi$hmean}
#' \alias{sbi$hmean}
#' \alias{sbi_hmean}
#' \title{harmonic mean of a numerical vector}
#' \description{
#' Calculate the harmonic mean of a numerical vector. All values in `x` should be above zero.
#' }
#' \usage{sbi_hmean(x, na.rm=FALSE)}
#' \arguments{
#'   \item{x}{vector with positive numerical values}
#'  \item{na.rm}{should NA's be removed, default: FALSE}
#' }
#' \value{
#'  The harmonic mean of the given vector
#' }
#' \examples{
#' hmean=sbi$hmean
#' hmean(c(60,30)) # average speed
#' hmean(c(60,30,0)) # speed is zero
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_hmean]{sbi$hmean}.} 
#' FILE: sbi/R/hmean.R
sbi$hmean <- function (x,na.rm=FALSE) {
    idx=which(!is.na(x))
    if (na.rm) {
        x=x[idx]
    } else if (length(idx)!= length(x)) {
        return(NA)
    }
    s=1/x[1]
    for (i in 2:length(x)) {
        s=s+(1/x[i])
    }
    return(1/(s/length(x)))
}


sbi_hmean = sbi$hmean

#' FILE: sbi/man/sbi_ia_plot.Rd
#' \name{sbi$ia_plot}
#' \alias{sbi$ia_plot}
#' \alias{sbi_ia_plot}
#' \title{interaction plot with regression lines for each group}
#' \description{
#' Displays an xy plot with a regression line in different colors for each class.
#' The order of arguments is compatible with R's interaction.plot function.
#' }
#' \usage{sbi_ia_plot(x,y,z,col=c(2:6),...)}
#' \arguments{
#'  \item{x}{vector of the predictor variable}
#'  \item{y}{vector of the grouping variable}
#'  \item{z}{vector of the response variable}
#'  \item{col}{default colors for the datapoints and the regression lines, default: 2:5}
#'  \item{\ldots}{arguments delegated to the plot function}
#' }
#' \examples{
#' library(MASS)
#' with(birthwt,sbi$ia_plot(age,as.factor(smoke),bwt),
#'  xlab="age (years)",ylab="birth weight (g)")
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[stats:interaction.plot]{interaction.plot}.} 
#' FILE: sbi/R/ia_plot.R

sbi$ia_plot = function (x,y,z,col=c(2:6),...) {
    if (length(col)!=length(levels(y))) col=col[1:length(levels(y))]
    plot(z ~ x,col=col,pch=15,...)
    grid(col="grey60")
    i = 1
    for (l in levels(y)) {
        abline(lm(z[y==l] ~ x[y==l]),lwd=2,col=col[i])
        i=i+1
    }   
}
sbi_ia_plot = sbi$ia_plot

#' FILE: sbi/man/sbi_import.Rd
#' \name{sbi$import}
#' \alias{sbi$import}
#' \alias{sbi_import}
#' \title{Load other R files relative to the current R file}
#' \description{
#' This function loads other R files relative to the current Rscript file.
#' }
#' \usage{sbi_import(basename)}
#' \arguments{
#'   \item{basename}{The filename of the R file without an extension.}
#' }
#' \details{
#' The function allows the user to split its R application more easily into separate files, 
#' where other files still can be loaded more easily placed in parallel to the main script file.
#' }
#' \examples{ %options: eval=FALSE
#' \dontrun{
#' fout = file("test.R",'w')
#' cat("test = function(msg) { return(paste('testing',msg)) }\n",file=fout)
#' close(fout)
#' sbi$import('test')
#' test("Hello from test!")
#' }
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/import.R
sbi$import <- function (basename) {
    if (interactive()) {
        stop("Error: The function sbi_import works only in R-scripts run with Rscript")
    }
    options <- commandArgs(trailingOnly = FALSE)
    file.arg <- "--file="
    idx=grep(file.arg,options)
    script.name <- sub(file.arg, "", options[idx])
    dir=dirname(script.name)
    success=FALSE
    for (ext in c(".R",".r")) {
        fname=paste(basename,ext,sep="")
        if (file.exists(file.path(dir,fname))) {
            source(file.path(dir,fname))
            success=TRUE
            break
        }
    }
    if (!success) {
        stop(paste("Error: Module '",basename,"' not available!",sep=""))
    }
}

sbi_import = sbi$import

#' FILE: sbi/man/sbi_impute.Rd
#' \name{sbi$impute}
#' \alias{sbi$impute}
#' \alias{sbi_impute}
#' \title{ impute missing values }
#' \description{
#'   Replaces missing values with a reasonable guess by different imputation methods.
#' }
#' \usage{ sbi_impute(x,method="rpart",k=5,cor.method="spearman") }
#' \arguments{
#'   \item{x}{
#'     either a matrix or data frame
#'   }
#'   \item{method}{
#'     character string, the method used for replacing missing values, either 'mean', 
#'      'median', 'rpart' or 'knn', default: 'rpart'
#'   }
#'   \item{k}{
#'     for method 'knn' number of nearest neighbors to use, default: 5
#'   } 
#'   \item{cor.method}{
#'     method to use in 'knn' imputation for using to create distance matrix
#'   }
#' }
#' \details{
#'   This method aids in replacing missing values with a reasonable guess by different imputation methods such as 
#'   the simple and not recommended methods mean and median, where NA's are replaced with the 
#'   mean or median for this variable or the more recommended methods using rpart decision trees
#'   or knn using a correlation distance based k-nearest neighbor approach. 
#'   The rpart method can be as well used to replace missing values for categorical variables.
#'   In case of median and mean imputations for categorical variables the modus is used, 
#'   so missing values are replaced with the most often category. This is rarely reasonable.
#' }
#' \value{depending on the input either a data frame or matrix with NA's replaced by imputed values}
#' \examples{
#' library(rpart)
#' data(iris)
#' ir=sbi$intro_NA(iris[,1:4],prop=0.1)
#' summary(ir)
#' ir=sbi$impute(ir)
#' summary(ir)
#' ir=iris
#' ir[1,3]=NA; ir[2,4]=NA; ir[c(1,3),5]=NA
#' head(ir)
#' head(sbi$impute(ir,method="rpart"))
#' }
#' 

#' FILE: sbi/R/impute.R
sbi$impute <- function (x,method="rpart",k=5,cor.method="spearman")  {   
    if (method %in% c("mean","median")) {
        for (i in 1:ncol(x)) {
            # integer is as well numeric :) so 
            if (is.numeric(x[,i])) {
                idx=which(is.na(x[,i]))
                if (method == "mean") {
                    x[idx,i]=mean(x[,i],na.rm=TRUE)
                } else if (method == "median") {
                    x[idx,i]=stats::median(x[,i],na.rm=TRUE)
                }  
            } else {
                # TODO: modus (?)
                warning(paste("Only numerical columns can be imputed with mean and median! Column",colnames(x)[i], "is however non-numeric!"))
            }
        }
    } else if (method == "rpart") {
        mt=FALSE
        if (is.matrix(x)) {
            mt=TRUE
            x=as.data.frame(x)
        }
        # TODO: refinement for many variables, 
        # take only variables with high absolute correlation
        # into account if more than 10 variables take top 10
        data=x
        idata=data
        for (i in 1:ncol(data)) {
            requireNamespace("rpart",quietly=TRUE)
            idx = which(!is.na(data[,i]))
            if (length(idx) == nrow(data)) {
                next
            }
            if (is.factor(data[,i])) { 
                model=rpart::rpart(formula(paste(colnames(data)[i],"~.")), 
                            data=as.data.frame(data[idx,]),
                            method="class")
                x2 = predict(model,newdata=as.data.frame(data[-idx,]),
                             type="class")
            } else {
                model=rpart::rpart(formula(paste(colnames(data)[i],"~.")), 
                            data=as.data.frame(data[idx,]))
                x2 = predict(model,newdata=as.data.frame(data[-idx,]))
            }

            idata[-idx,i]=x2
        }
        if (mt) {
            idata=as.matrix(idata)
        }
        return(idata)
    } else if (method == "knn") {
        if (ncol(x) < 4) {
            stop("knn needs at least 4 variables / columns")
        }
        data.imp=x
        D=as.matrix(1-((cor(t(data.imp),use="pairwise.complete.obs")+1)/2))
        #D=as.matrix(1-cor(t(data.imp),use="pairwise.complete.obs"method=cor.method))
        for (i in 1:ncol(x)) {
            idx=which(is.na(x[,i]))
            idxd=which(!is.na(x[,i]))
            for (j in idx) {
                idxo=order(D[j,])
                idxo=intersect(idxo,idxd)
                mn=mean(x[idxo[1:k],i])
                data.imp[j,i]=mn
            }
        }
        return(data.imp)
    } else {
        stop("Unknown method, choose either mean, median, knn or rpart")
    } 
    return(x)
}

sbi_impute = sbi$impute

#' FILE: sbi/man/sbi_input.Rd
#' \name{sbi$input}
#' \alias{sbi$input}
#' \alias{sbi_input}
#' \title{Get input strings from the user as well from with R script files}
#' \description{
#'   Replacement for the readline function in non-interactive scripts. 
#'   As the readline function does only works in interactive mode we need an alternative.
#' }
#' \usage{sbi_input(prompt)}
#' \arguments{
#'   \item{prompt}{text displayed to ask for input of the user}
#' }
#' \value{
#' input entered by the user as a string
#' }
#' \examples{ %options: eval=FALSE
#' \dontrun{
#'  x=sbi$input('Enter a numerical value: ')
#'  x=as.numeric(x)
#'  print(paste("x*x is",x*x))
#'  }
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/input.R
sbi$input = function (prompt="Enter: ") {
    if (interactive() ){ 
        return(readline(prompt))
    } else {
        cat(prompt);
        return(readLines("stdin",n=1))
    }
}
sbi_input = sbi$input

#' FILE: sbi/man/sbi_intro_NA.Rd
#' \name{sbi$intro_NA}
#' \alias{sbi$intro_NA}
#' \alias{sbi_intro_NA}
#' \title{ introduce missing values into data frames or matrices }
#' \description{
#'   Introduces NA's into the given data frame or matrix with a specified proportion.
#' }
#' \usage{ sbi_intro_NA(x,prop=0.05) }
#' \arguments{
#'   \item{x}{
#'     either a matrix or data frame
#'   }
#'   \item{prop}{
#'     proportion of data where NA's should be introduced randomly, default: 0.05 (5 percent)
#'   }
#' }
#' \value{depending on the input either a data frame or matrix some NA's}
#' \examples{
#' data(iris)
#' ir=sbi$intro_NA(iris[,1:4],prop=0.1)
#' summary(ir)
#' dim(ir)
#' apply(ir,2,function (x) { length(which(is.na(x))) })
#' }
#' 

#' FILE: sbi/R/intro_NA.R
sbi$intro_NA <- function (x,prop=0.05) {
    df=FALSE
    # changed class(x)[1] == "data.frame" to is.data.frame(x)
    if (is.data.frame(x)) {
         # TODO: deal with different datatypes in 
         # different columns with data frames
         dts=c()
        for (i in 1:ncol(x)) {
          dts=c(dts,class(x[,i]))
        }
        x=as.matrix(x)
        df=TRUE
    }
    n=as.integer(nrow(x)*ncol(x)*prop)
    idx=sample(1:(nrow(x)*ncol(x)),n)
    x[idx]=NA
    if (df) {
        x=as.data.frame(x)
        for (i in 1:ncol(x)) {
            if (dts[i]=="factor") {
                x[,i]=as.factor(x[,i])
            } else {
                class(x[,i])=dts[i]
            }
        }
    }
    return(x)
}    

sbi_intro_NA = sbi$intro_NA

#' FILE: sbi/man/sbi_is.dict.Rd
#' \name{sbi$is.dict}
#' \alias{sbi$is.dict}
#' \alias{sbi_is.dict}
#' \title{Check if a list has unique keys (dictionary check)}
#' \description{
#' This function checks if a list has unique names (keys), ensuring that no key is duplicated.
#' }
#' \usage{sbi_is.dict(obj)}
#' \arguments{
#'   \item{obj}{A list-like object to check.}
#' }
#' \details{
#' The function checks if all keys in the list (names of the list elements) are unique. If any key is duplicated, the function will return \code{FALSE}.
#' }
#' \value{
#' \code{TRUE} if the object has unique keys, otherwise \code{FALSE}.
#' }
#' \examples{
#' d = sbi$dict(a = 1, b = 2)
#' sbi$is.dict(d)  # Returns TRUE
#' l = list(a=1,b=2,a=3)
#' class(d)
#' class(l)
#' sbi$is.dict(l)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/is.dict.R
sbi$is.dict <- function (obj) {
  if (!is.list(obj)) {
    return(FALSE)
  }
  keys <- names(obj)
  return(length(keys) == length(unique(keys)))
}

sbi_is.dict = sbi$is.dict


#' FILE: sbi/man/sbi_is.outlier.Rd
#' \name{sbi$is.outlier}
#' \alias{sbi$is.outlier}
#' \alias{sbi_is.outlier}
#' \title{check if a given value within a vector is an outlier}
#' \description{
#' Check if a given value within a vector is an outlier based on the 3xSD criteria.
#' }
#' \usage{sbi_is.outlier(x)}
#' \arguments{
#'   \item{x}{A vector with numerical values.}
#' }
#' \details{
#'  The function applies the 3SD criteria declaring all values which are more than 3 standard deviations away
#'  from the mean as an outlier.
#' }
#' \value{
#' a vector with boolean values, where TRUE means that the value is an outlier based on the 3SD criteria.
#' }
#' \examples{
#' rn=rnorm(3000)
#' table(sbi$is.outlier(rn))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/is.outlier.R
sbi$is.outlier = function (x) { 
    return(abs(scale(x)[,1])>3) 
}

sbi_is.outlier = sbi$is.outlier

#' FILE: sbi/man/sbi_itemchart.Rd
#' \name{sbi$itemchart}
#' \alias{sbi$itemchart}
#' \alias{sbi_itemchart}
#' \title{graphical chart for a short item list with three or four items}
#' \description{
#' This graphs allows the visual display of a short item list which are somehow opposing or complementary
#' to each other.
#' }
#' \usage{sbi_itemchart(labels,cex=1.2,col=c("#bbddff","#ffcccc","#ccffcc","#ffffbb"),...)}
#' \arguments{
#'   \item{labels}{list of three or four labels, longer strings should be split by using newline chars.}
#'   \item{cex}{character expansion for the text, default: 1.2}
#'   \item{col}{color vector for the items, default: c("#bbddff","#ffcccc","#ccffcc","#ffffbb")}
#'   \item{\ldots}{other arguments delegated to the plot function}
#' }
#' \details{
#'  This function is used to illustrate important points which are opposing each other on the
#'  three sides of a triangle or on the four sides of a 45 degree rotated rectangle.
#' }
#' \examples{ %options: fig.width=10,fig.height=5
#' opar=par(mai=c(0.2,0.2,0.2,0.2),mfrow=c(1,2))
#' sbi$itemchart(c("Randomness\np-value","Uncertainty\nConfidence\nInterval",
#'    "Importance\nEffect Size"))
#' sbi$itemchart(c("Surveys and\nQuestionaires","Experiments",
#'   "Observational\nStudies","Existing\nData Analysis"))
#' par(opar)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/itemchart.R


sbi$itemchart <- function (labels,cex=1.2,col=c("#bbddff","#ffcccc","#ccffcc","#ffffbb"),...) {
    if (length(labels) == 3) {
        plot(1,type="n",xlim=c(0,0.6),ylim=c(-0.05,0.7),xlab="",ylab="",axes=FALSE,...)
        polygon(x=c(0.1,0.2,0.3,0.3,0.1),y=c(0.1,0.2,0.5,0.7,0.1),col=col[1])
        polygon(x=c(0.5,0.4,0.3,0.3,0.5),y=c(0.1,0.2,0.5,0.7,0.1),col=col[2])
        polygon(x=c(0.1,0.2,0.4,0.5,0.1),y=c(0.1,0.2,0.2,0.1,0.1),col=col[3])
        text(0.1,0.5,labels[1],cex=cex,font=2)
        text(0.5,0.5,labels[2],cex=cex,font=2)    
        text(0.3,0.025,labels[3],cex=cex,font=2)        
    } else if (length(labels) == 4) {
        plot(1,type="n",xlim=c(0.1,0.9),ylim=c(0.1,0.9),xlab="",ylab="",axes=FALSE) 
        polygon(x=c(0.2,0.3,0.5,0.5,0.2),y=c(0.5,0.5,0.8,0.9,0.5),col=col[1])
        text(0.2,0.75,labels[1],cex=cex,font=2)  
        polygon(x=c(0.8,0.7,0.5,0.5,0.8),y=c(0.5,0.5,0.8,0.9,0.5),col=col[2])
        text(0.8,0.75,labels[2],cex=cex,font=2)  
        polygon(x=c(0.8,0.7,0.5,0.5,0.8),y=c(0.5,0.5,0.2,0.1,0.5),col=col[3])
        text(0.8,0.25,labels[3],cex=cex,font=2)  
        polygon(x=c(0.2,0.3,0.5,0.5,0.2),y=c(0.5,0.5,0.2,0.1,0.5),col=col[4])
        text(0.2,0.25,labels[4],cex=cex,font=2)  
        
    } else {
        stop("Error: Currently only three or four labels are supported")
    }   
}

sbi_itemchart = sbi$itemchart

#' FILE: sbi/man/sbi_join_plot.Rd
#' \name{sbi$join_plot}
#' \alias{sbi$join_plot}
#' \alias{sbi_join_plot}
#' \title{Display database join using set venn diagrams}
#' \description{
#' This graphs display set theory venn diagrams to display intersection, differences 
#' and unions in set theory
#' }
#' \usage{sbi_join_plot(type="intersect",label=NULL,col="skyblue",...)}
#' \arguments{
#'   \item{type}{set type, either 'intersection', 'left', 'right' or 'full', default: intersect}
#'   \item{label}{labels to be displayed from left to right in the sets, default: NULL}
#'   \item{col}{color for the set, default: 'skyblue'}
#'   \item{\ldots}{other arguments delegated to the plot function and the text function}
#' }
#' \details{
#'  This function is used for database theory to display the different join types.
#' }
#' \examples{ 
#' opar=par(mai=c(0.2,0.8,0.2,0.2),mfrow=c(2,2))
#' sbi$join_plot("intersect",main="Inner Join",cex.main=2)
#' sbi$join_plot("left",main="Left Join",main.cex=2,label=c("A","B","C"),cex=1.5)
#' sbi$join_plot("right", main="Right Join",main.cex=2,)
#' sbi$join_plot("full",main="Full Join",main.cex=2,)
#' par(opar)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/join_plot.R


sbi$join_plot <- function (type="intersect",label=NULL,col="skyblue",...) {
    plot(1,xlim=c(-4,4),ylim=c(-4,4), type='n', asp=1,axes=FALSE,...)
    theta <- seq(0,2*pi, length=400)
    x1 <- 3*cos(theta)+1
    y1 <- 3*sin(theta)+3
    x2 <- 3*cos(theta)+4
    y2 <- 3*sin(theta)+3
    npx=c(x1[c(334:400,1:67)])
    npy=c(y1[c(334:400,1:67)])
    npx2=x2[134:266]
    npy2=y2[134:266]
    if (is.null(label[1])) {
        lab=rep("",3)
    } else if (length(label) != 3) {
        stop("Error: Three labels must be given!")
    } else {
        lab=label
    }
    if (type=="intersect") {
        polygon(x1-2.5,y1-3, col='white')
        polygon(x2-2.5,y2-3, col='white')
        polygon(x=c(npx,npx2)-2.5,y=c(npy,npy2)-3,col=col)
    } else if (type=="left") {
        polygon(x2-2.5,y2-3, col='white')
        polygon(x1-2.5,y1-3, col=col)
        polygon(x=c(npx,npx2)-2.5,y=c(npy,npy2)-3)
    } else if (type=="right") {
        polygon(x1-2.5,y1-3, col="white")
        polygon(x2-2.5,y2-3, col=col)
        polygon(x=c(npx,npx2)-2.5,y=c(npy,npy2)-3)
    } else if (type=="full") {
        polygon(x1-2.5,y1-3, col=col)
        polygon(x2-2.5,y2-3, col=col)
        polygon(x=c(npx,npx2)-2.5,y=c(npy,npy2)-3)
    } else {
        stop("Error: Wrong type argument, join types must be either 'intersect', 'left', 'right' or 'full'!")
    }
    text(x=c(-2.5,0,2.5),y=c(0,0,0),lab,...)
        
}

sbi_join_plot = sbi$join_plot

#' FILE: sbi/man/sbi_kl.Rd
#' \name{sbi$kl}
#' \alias{sbi$kl}
#' \alias{sbi_kl}
#' \title{Calculate Kullback-Leibler divergence for two distributions}
#' \description{
#'   This function calculates the Kulback-Leibler divergence for two distributions
#'   based in the formula 'KL = sum(p*log(p/q))'.
#' }
#' \usage{sbi_kl(p,q,unit="log")}
#' \arguments{
#'  \item{p}{first distribution densities, must sum up to 1}
#'  \item{q}{second distribution densities, must sum up to 1}
#'  \item{unit}{Should be either log or log2 be used for calculating the divergence, default: 'log'}
#' }
#' \examples{
#' P <- c(.05, .1, .2, .05, .15, .25, .08, .12)
#' Q <- c(.3, .1, .2, .1, .1, .02, .08, .1)
#' sbi$kl(P,Q)
#' sbi$kl(Q,P)
#' sbi$kl(Q,P,unit="log2")
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/kl.R

sbi$kl <- function (p,q,unit="log") {
    if (length(p) != length(q)) {
        stop("Error: Length of P and Q must be equal!")
    }
    if (sum(p) != 1) {
        stop("Error: Sum of P must be 1!")
    }
    if (sum(q) != 1) {
        stop("Error: Sum of Q must be 1!")
    }
    if (unit=="log") {
        v=log(p/q)
    } else if (unit == "log2") {
        v=log2(p/q)
    } else {
        stop("Error: unit must be either 'log' or 'log2'")
    }
    v[v==-Inf]=0
    return(sum(p*v))
}
sbi_kl = sbi$kl
#' FILE: sbi/man/sbi_kroki.Rd
#' \name{sbi$kroki}
#' \alias{sbi$kroki}
#' \alias{sbi_kroki}
#' \title{Create Diagrams using the Online tool https://kroki.io}
#' \description{
#'   This function is creates a URL which can be easily embedded into Markdown code for displaying
#'   diagrams supported by the online tool https://kroki.io.
#'   There is as well an online diagram editor, see here: https://niolesk.top/.
#' }
#' \usage{sbi_kroki(text="A --> B",filename=NULL,type="ditaa",ext="png",cache=TRUE,plot=FALSE)}
#' \arguments{
#'  \item{text}{some diagram code, default: "A --> B"}
#'  \item{filename}{some input file, either _text_ or _file_ must be given, default: NULL}
#'  \item{type}{diagram type, supported is ditaa, graphviz, and many others, see the kroki website, default: "ditaa"}
#'  \item{ext}{file extension, usually 'png', 'svg' or 'pdf', default: "png"}
#'  \item{cache}{should the image be cached locally using crc32 digest files in an _img_ folder, default: TRUE}
#'  \item{plot}{should the image directly plotted, default: FALSE}
#' }
#' \details{
#'  The function allows you to create sophisticated flowcharts using different diagram tools
#'  by the niolesk webservice. For details on how to create diagrams you might to have a look at the 
#'  diagram tool help pages. Here some links:
#'  \describe{
#'    \item{ditaa documentation}{\url{https://github.com/stathissideris/ditaa}}
#'    \item{plantuml documentation}{\url{https://plantuml.com/}}
#'  }
#' }
#' \examples{
#' url1=sbi$kroki('
#' digraph g { 
#'  rankdir="LR";
#'  node[style=filled,fillcolor=beige];
#'  A -> B -> C ; 
#'  }',
#'  type="graphviz")
#'  url2=sbi$kroki("
#'  +---------+    +--------+
#'  |    AcEEF+--->+   BcFEE+
#'  +---------+    +--------+
#'  ")
#'  url1
#'  url2
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/kroki.R

# sbi$kroki("digraph { node[shape=box,style=filled,fillcolor=beige]; plot -> kroki; }",
# type="graphviz",plot=TRUE)

sbi$kroki <- function (text="A --> B",filename=NULL,type="ditaa",ext="png",cache=TRUE,plot=FALSE) {
    # memCompress and openssl::base64_encode in R 
    # did not work always as expected
    # using good old Tcl
    if (!requireNamespace("tcltk",quietly=TRUE)) {
        stop("Error: package tcltk is required to run sbi$kroki")
    }
    tcltk::.Tcl("
    proc dia2kroki {text} {
        return [string map {+ - / _ = \"\"}  [binary encode base64 [zlib compress $text]]]
    }
    ")
    if(plot & !requireNamespace("png",quietly=TRUE)) {
        stop("Error: Plotting kroki images requires library png!")
    }
    if (!is.null(filename)) {
        if (!file.exists(filename)) {
            stop(paste("Error: File",filename,"does not exist!"))
        } else {
            fin=file(filename,'r')
            text=readLines(fin,n=-1L)
            close(fin)
            text=paste(text,collapse="\n")
        }
    }
    url = tcltk::tclvalue(tcltk::tcl("dia2kroki",text))
    url= paste("https://kroki.io",type,ext,url,sep="/")
    if (cache) {
        if (!requireNamespace("digest",quietly=TRUE)) {
            stop("You need to install the digest library to cache images!")
        } 
        if (!dir.exists("img")) {
            dir.create("img")
        }
        filename=paste(digest::digest(url,"crc32"),".",ext,sep="")
        imgname=file.path("img",filename)
        dotfile=file.path("img",paste(digest::digest(url,"crc32"),".dot",sep=""))
        pmlfile=file.path("img",paste(digest::digest(url,"crc32"),".pml",sep=""))
        ditfile=file.path("img",paste(digest::digest(url,"crc32"),".ditaa",sep=""))
        cat(text,file=stderr())
        cat("\n",file=stderr())
        cat(imgname,file=stderr())
        if (!file.exists(imgname)) {
            utils::download.file(url,imgname,mode="wb")
            url=imgname
        }
        if (plot) {
            img=png::readPNG(imgname)
            grid::grid.raster(img)
        } else {
            return(imgname)
        }
    } else {
        if (plot) {
            img=png::readPNG(imgname)
            grid::grid.raster(img)
        } else {
            return(url)
        }
    }
}

sbi_kroki = sbi$kroki

#' FILE: sbi/man/sbi_kurtosis.Rd
#' \name{sbi$kurtosis}
#' \alias{sbi$kurtosis}
#' \alias{sbi_kurtosis}
#' \title{fourth central moment of a distribution}
#' \description{
#'   Calculate the fourth central moment of a distribution. Values higher than 0
#'   indicate heavy-tailed distributions, values of lower than zero means 
#'   light-tailed (sharp peak) distributions. Values around zero mean normal value
#'   like distribution. As the normal kurtosis formula has for normal distributions
#'   a value of three, usually the excess kurtosis as in this implementation is 
#'   used which involves subtraction of 3.
#' }
#' \usage{sbi_kurtosis(x, na.rm=FALSE)}
#' \arguments{
#'   \item{x}{vector with positive numerical values}
#'   \item{na.rm}{should NA's be removed, default: FALSE}
#' }
#' \value{numerical value for the excess kurtosis}
#' \examples{
#' sbi$kurtosis(1:10)      # very uniform, should be negative
#' sbi$kurtosis(runif(10,min=1,max=5)+rnorm(10,mean=3,sd=0.2))
#' sbi$kurtosis(rnorm(100,mean=10,sd=0.5)) # close to zero
#' sbi$kurtosis(rt(50,df=1)) # higher than normal
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_skewness]{sbi$skewness}}
#' FILE: sbi/R/kurtosis.R

sbi$kurtosis <- function (x,na.rm=FALSE) {
    if (na.rm) {
        x=x[!is.na(x)]
    } else {
        if (any(is.na(x))) {
            return(NA)
        }
    }
    g=(sum((x-mean(x,na.rm=na.rm))^4)
       /length(x))/(sd(x)^4)-3
    return(g)
}

sbi_kurtosis <- sbi$kurtosis


#' FILE: sbi/man/sbi_lm_plot.Rd
#' \name{sbi$lm_plot}
#' \alias{sbi$lm_plot}
#' \alias{sbi_lm_plot}
#' \title{XY-plot with linear model and the confidence intervals}
#' \description{
#'   This method can be used to visualize the confidence intervals for 
#'   the predictions and the linear model.
#' }
#' \usage{sbi_lm_plot(x,y=NULL, data=NULL,col="blue",pch=19,
#'               col.lm="red",col.plm="red",col.pi="blue",
#'               grid=TRUE,polygon=TRUE,col.polygon="#cccccc33",
#'               xlab=NULL,ylab=NULL,...)
#' }
#' \arguments{
#'   \item{x}{numerical vector or formula}
#'   \item{y}{numerical vector}
#'   \item{data}{data frame, used if x is a formula, default: NULL}
#'   \item{col}{scalar or vector for the color for the plotting character default: 'blue'}
#'   \item{pch}{the plotting character, default: 19}
#'   \item{col.lm}{color for the regression line, default: 'red'}
#'   \item{col.plm}{color for the regression line confidence interval, default: 'red'}
#'   \item{col.pi}{color for the prediction confidence interval, default: 'blue'}
#'   \item{grid}{should a grid be drawn in the plot, default: TRUE}
#'   \item{polygon}{should the confidence interval for the regression line been shown as transparent polygon, default: TRUE}
#'   \item{col.polygon}{the color for the polygon, default: "#cccccc33"}
#'   \item{xlab}{the x-label, if not given chosen by the variable name, default: NULL}
#'   \item{ylab}{the y-label, if not given chosen by the variable name, default: NULL}
#'   \item{...}{other arguments which will be forwarded to the plot function}
#' }
#' \examples{ %options: fig.width=9,fig.height=6
#' par(mfrow=c(1,2))
#' data(iris) 
#' sbi$lm_plot(iris$Sepal.Width, iris$Sepal.Length,
#'   col=as.numeric(iris$Species)+1,col.pi="bisque4",
#'   col.lm="black",xlab="Sepal.Width",ylab="Sepal.Length")
#' props=c(0.0441,0.0133,0.0183,0.0238,0.0389,
#'   0.0648,0.0275,0.0704,0.0796,0.036,0.0132,
#'   0.108,0.136,0.0383,0.1008)
#' years=2005:2019
#' sbi$lm_plot(years,props,ylim=c(0,0.3),xlab="Year",ylab="Proportion",
#'  col.pi=NULL,col.plm='#FFB0B066',col.polygon='#FFB0B066')
#' 
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}

#' FILE: sbi/R/lm_plot.R
sbi$lm_plot = function (x,y=NULL, data=NULL,col="blue",pch=19,col.lm="red",col.plm="red",col.pi="blue",
                       grid=TRUE,polygon=TRUE,col.polygon="#cccccc33",xlab=NULL,ylab=NULL,...) {
    cnames=c('x','y')
    if (class(x)[1]=="formula") {
        if (!is.data.frame(data)) {
            df <- model.frame(x)
            colnames(df)=gsub(".+\\$","",colnames(df))
        } else {
            df <- model.frame(x, data = data)
        }
        df=df[,c(2,1)]
        cnames=colnames(df)
        colnames(df)=c('x','y')
        x=df$x
        y=df$y
    } else {
        df <- data.frame(x=x,y=y)
    }
    if (is.null(xlab)) {
        xlab=cnames[1]
    }
    if (is.null(ylab)) {
        ylab=cnames[2]
    }
    plot(y ~ x, data=df, pch=pch, col=col,xlab=xlab,ylab=ylab,...)
    if (grid) {
        grid (NULL,NULL, lty = 3, col = "grey30")
    }
    mod <- lm(y ~ x, data=df)
    new.x.df = data.frame(
        x = seq(from   = range(df$x)[1],
                to     = range(df$x)[2],
                length = 11 ))
    lty=list(upr=2,lwr=2,fit=1)
    lcol=list(upr=col.plm,lwr=col.plm,fit=col.lm)
    poly.y=c()
    poly.x=c()
    for (lim in c("upr","lwr","fit")) {
        nx=new.x.df$x
        ny=predict(mod, new.x.df,   
                            interval = "confidence" )[,lim]
        lines(x   = nx,
              y   = ny,
              col = lcol[[lim]],lty=lty[[lim]],lwd=2 )
        if (lim == "upr") {              
            poly.x=nx
            poly.y=ny
        } else if (lim == "lwr") {
            poly.x=c(poly.x,rev(nx))
            poly.y=c(poly.y,rev(ny))               
        }
    }
    if (polygon) {
        polygon(poly.x,poly.y,col=col.polygon,border=col.polygon)
        options(warn=-1)
        do.call('points',list(y ~ x, data=df, pch=pch, col=col,...))
        options(warn=0)
    }
    for (lim in c("upr","lwr")) {
        if (!is.null(col.pi)) {
            lines(
                  x   = new.x.df$x,
                  y   = predict( mod, new.x.df, 
                                interval = "prediction" )[ , lim ],
                  col = col.pi ,lty=2,lwd=2)
        }
     }
}

sbi_lm_plot = sbi$lm_plot

#' FILE: sbi/man/sbi_marrow.Rd
#' \name{sbi$marrow}
#' \alias{sbi$marrow}
#' \alias{sbi_marrow}
#' \title{Draw horizontal or vertical oriented arrows}
#' \description{Draw horizontal or vertical oriented arrows. 
#'  The standard arrows function only has limited support for arrows. 
#'  This function can draw for purely horizontal or vertical lines nice
#'  triangular arrows at the end.
#' }
#' \usage{sbi_marrow(x,y,type='arrow',lwd=1,lty=1,size=1,col='black')}
#' \arguments{
#'  \item{x}{vector of the two x coordinates}
#'  \item{y}{vector of the two y coordinates}
#'  \item{type}{arrow type, can be either arrow or diamond, default: 'arrow'}
#'  \item{lwd}{linewidth of the line, default: 1}
#'  \item{lty}{line type of the line, default: 1}
#'  \item{size}{length and width of the triangle, it is calculated based on
#'    the x-axis range, default: 1}
#'  \item{col}{color of the arrow, default: 'black'}
#' }
#' \examples{
#' plot(1,type='n',xlim=c(0,1),ylim=c(0,1),asp=1,xlab='',ylab='')
#' rect(-0.2,0.7,0.2,0.9,col="cornsilk")
#' text(0.0,0.8,"Side",cex=1.5)
#' rect(0.2,0.2,0.6,0.4,col="salmon")
#' text(0.4,0.3,"Start",cex=1.5)
#' rect(0.6,0.7,1.0,0.9,col="light blue")
#' text(0.8,0.8,"End",cex=1.5)
#' lines(x=c(0.4,0.4),y=c(0.4,0.8),lwd=2)
#' sbi$marrow(x=c(0.4,0.6),y=c(0.8,0.8),lwd=2)
#' lines(x=c(0.8,0.8),y=c(0.7,0.3),lwd=2,lty=2)
#' sbi$marrow(x=c(0.8,0.6),y=c(0.3,0.3),lwd=2,lty=2)
#' lines(x=c(0.2,0.0),y=c(0.3,0.3),lwd=2,lty=3)
#' sbi$marrow(x=c(0,0),y=c(0.3,0.7),lwd=2,lty=3,type="diamond")
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#'

#' FILE: sbi/R/marrow.R
sbi$marrow = function (x,y,type='arrow',lwd=1,lty=1,size=1,col='black') { 
    size=((par("usr")[2]-par("usr")[1])/80)*size
    lines(x,y,lwd=lwd,lty=lty,col=col)
    diamond=list(x=c(0-size*0.5,0,0+size*0.5,0),
                 y=c(0,0+size*0.5,0,0-size*0.5))
    rect=list(x=c(-size*0.5,-size*0.5,size*0.5,size*0.5),
              y=c(-size*0.5,size*0.5,size*0.5,-size*0.5))
    if (type=="diamond") {
        poly=diamond
    } else {
        poly=rect
    }
    #polygon(x=diamond$x+0.5,y=diamond$y+0.5,col="red")
    if (x[1]<x[2]) {
        # left-right
        if (type %in% c("diamond","rect")) {
            poly$x=poly$x+x[2]-size*0.5
            poly$y=poly$y+y[2]
            polygon(x=poly$x,y=poly$y,col=col)
        } else {
            polygon(x=c(x[2]-size,x[2]-size,
                        x[2]),y=c(y[2]+0.5*size,y[2]-0.5*size,y[2]),col=col)
        }
    } else if (x[2]<x[1]) {
        # right-left
        if (type %in% c("diamond","rect")) {
            poly$x=poly$x+x[2]+size*0.5
            poly$y=poly$y+y[2]
            polygon(x=poly$x,y=poly$y,col=col)
        } else {
            polygon(x=c(x[2]+size,x[2]+size,x[2]),
                    y=c(y[2]+0.5*size,y[2]-0.5*size,y[2]),col=col)
        }            
    } else if (y[1] > y[2]) {
        # top-down
        if (type == "poly") {
            poly$x=poly$x+x[2]
            poly$y=poly$y+y[2]+size*0.5
            polygon(x=poly$x,y=poly$y,col=col)
        } else {
            polygon(x=c(x[2]-size*0.5,x[2]+size*0.5,x[2]),
                    y=c(y[2]+size,y[2]+size,y[2]),col=col)
        }
    } else if (y[2] > y[1]) {
        # down-top
        if (type == "poly") {
            poly$x=poly$x+x[2]
            poly$y=poly$y+y[2]-0.5*size
            polygon(x=poly$x,y=poly$y,col=col)
        } else {
            polygon(x=c(x[2]-size*0.5,x[2]+size*0.5,x[2]),
                    y=c(y[2]-size,y[2]-size,y[2]),col=col)
        }
    }
}
sbi_marrow <- sbi$marrow
#' FILE: sbi/man/sbi_mds_plot.Rd
#' \name{sbi$mds_plot}
#' \alias{sbi$mds_plot}
#' \alias{sbi_mds_plot}
#' \title{ Plot a data matrix or frame using Multidimensional Scaling }
#' \description{
#'     This is a convenience method to plot a data set using MDS.
#' }
#' \usage{ sbi_mds_plot(x,method="euclidean",p=0.5,row.labels=TRUE,points=FALSE,
#'         col.labels='black',cex.labels=1, pch=19, grid=TRUE,...) }
#' \arguments{
#'   \item{x}{
#'     data frame or matrix 
#'   }
#'   \item{method}{
#'     distance measure 'euclidean', 'manhattan' or any other method supported by the dist method
#'     or 'correlation' for Pearson correlation or 'spe' or 'spearman' for Spearman correlation,
#'     default: 'euclidean'
#'   }
#'   \item{p}{
#'     exponent if distance measure is minkowski, default: 0.5
#'   }
#'   \item{row.labels}{should be row labels computed, if FALSE or if row.names are not existing, plotting characters are displayed, default: TRUE}
#'   \item{points}{should with row labels as well points be plotted, default: FALSE} 
#'   \item{col.labels}{color for text labels, default: 'black'}
#'   \item{cex.labels}{size of labels, default: 1}
#'   \item{pch}{default plotting character, default: 19}
#'   \item{grid}{should a grid being show, default: TRUE}
#'   \item{\ldots}{delegating all remaining arguments to plot, points and text calls}
#' }
#' \value{NULL}
#' \examples{
#' data(iris)
#' # single plots
#' par(mfrow=c(1,2))
#' sbi$mds_plot(iris[,1:4],method="manhattan")
#' sbi$mds_plot(iris[,1:4],method="manhattan",row.labels=FALSE)
#' # multiplot
#' opar=par(mai=c(0.1,0.1,0.5,0.1))
#' sbi$mds_plot(iris[,1:4],
#'    method=c("cor","euclidean","canberra","mink","max","man"),
#'    p=0.2,row.labels=FALSE,pch=15,
#'   col=as.numeric(as.factor(iris$Species))+1)
#' par(opar)
#' }
#' \seealso{
#'    \link[sbi:sbi-class]{sbi-class} 
#' }
#'
#' FILE: sbi/R/mds_plot.R
sbi$mds_plot = function (x,method="euclidean",p=0.5,row.labels=TRUE,
                          points=FALSE,col.labels='black', cex.labels=1,pch=19,
                          grid=TRUE,...) {
    if (length(method)>1) {
        opar=par(mfrow=c(2,ceiling(length(method)/2)))
    }
    for (m in method) {
        if (m %in% c("cor","correlation","per","pearson")) {
            # negative cor: low sim, -> high -> dissim
            d.obj=(1-stats::cor(t(x),use="pairwise.complete.obs")+1)/2
        } else if (m %in% c("spe","spearman")) {
            # negative cor: low sim, -> high -> dissim
            d.obj=(1-stats::cor(t(x),method="spearman",use="pairwise.complete.obs")+1)/2
        } else {
            d.obj=dist(x, method = m,p=p)
        }
        cmd=stats::cmdscale(d.obj)
        limits = range(cmd)
        diff=diff(limits)*0.05
        xlim=c(limits[1]-diff,limits[2]+diff)
        ylim=xlim
        plot(cmd,type="n",xlim=xlim,ylim=ylim,xlab="Dim 1",ylab="Dim 2", ...)
        if (grid) {
            grid(col=1,lty=2,lwd=0.5)
        }
        if (row.labels & length(rownames(x))== nrow(x)) {
            if (points) {
                points(cmd, pch=pch, ...)
            }
            text(cmd,labels=rownames(x),col=col.labels,cex=cex.labels)
        } else {
            points(cmd,pch=pch,...)
        }
        if (length(method)>1) {
            title(m)
        }
    }
    if (length(method)>1) {
        par(opar)
    }
}
sbi_mds_plot <- sbi$mds_plot

#' FILE: sbi/man/sbi_mds_stress.Rd
#' \name{sbi$mds_stress}
#' \alias{sbi$mds_stress}
#' \alias{sbi_mds_stress}
#' \title{Determine the Kruskal stress value for a MDS on the given distance matrix with p dimensions}
#' \description{
#'     The stress value for a MDS epxlains how well the MDS representation fits the underlying
#'     value of the distance matrix. Values below 0.05 are considered an excellent fit, values between 0.05 and 0.10 good, values between 0.1 and 0.2 fair, and values
#'     above poor and not usable. Shepard diagrams plot the distances of the original distance metrix vs the distances in the MDS representation.
#' }
#' \usage{ sbi_mds_stress(d,k=2) }
#' \arguments{
#'   \item{d}{
#'     distance structure, either from dist or just a symmetric matrix with dissimilarities.
#'   }
#'   \item{k}{
#'     number of dimensions, default: 2
#'   }
#' }
#' \value{the stress value, values below 0.1 are considered good, above 0.2 poor}
#' \examples{
#' data(iris)
#' # single plots
#' sbi$mds_stress(dist(scale(iris[,1:4])),k=2)
#' sbi$mds_stress(dist(scale(iris[,1:4])),k=3)
#' }
#' \seealso{
#'    \link[sbi:sbi-class]{sbi-class},
#'    \link[sbi:sbi_mds_plot]{sbi$mds_plot},
#' }
#'
#' FILE: sbi/R/mds_stress.R

sbi$mds_stress = function (d,k=2) {
   Dmat = as.matrix(d)
   fit <- stats::cmdscale(Dmat, k = k, eig = TRUE)$points
   X <- fit[, 1:k,drop=FALSE]
   Dhat <- as.matrix(dist(X))
   upper <- upper.tri(Dmat)
   stress1 <- sqrt(sum((Dmat[upper]
   -Dhat[upper])^2) / sum(Dmat[upper]^2))
   return(stress1)
}

sbi_mds_stress = sbi$mds_stress

#' FILE: sbi/man/sbi_mhist.Rd
#' \name{sbi$mhist}
#' \alias{sbi$mhist}
#' \alias{sbi_mhist}
#' \title{Lattice like histogram but base graphics compatible}
#' \description{
#'   This function creates for 2-4 groups histograms with a stripe on top
#'   using the same y-scales for all groups.
#' }
#' \usage{sbi_mhist(x,y,breaks=10,cols='grey80',...)}
#' \arguments{
#'   \item{x}{numerical vector}
#'   \item{y}{categorical variable 2-4 levels}
#'   \item{breaks}{how many breaks within the histogram, default: 10}
#'   \item{cols}{the colors to be used, default: 'grey80'}
#'   \item{...}{other arguments which will be forwarded to the plot function}
#' }
#' \examples{ %options: fig.width=9,fig.height=4.5
#' data(iris)
#' sbi$mhist(iris$Sepal.Length,iris$Species,cols="skyblue")
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}

#' FILE: sbi/R/mhist.R
sbi$mhist <- function (x,y,breaks=10,cols='grey80',...) {
    groups=y
    y=x
    nr=length(levels(groups))
    opar=par(mfrow=c(1,nr),mai=c(0.4,0.6,0.4,0.0))
    breaks=hist(y,plot=FALSE)$breaks
    #recover()
    if (length(cols)==1) {
        cols=rep(cols,length(levels(groups)))
        names(cols)=levels(groups)
    }
    mx=0
    for (gr in levels(groups)) {
        m=max(table(cut(y[groups==gr],breaks=breaks)))
        if (m>mx) {
            mx=m
        }
    }
    mx=mx*1.15
    x=1
    brid=seq(1,length(breaks),by=2)
    #recover()
    for (gr in levels(groups)) {
        hist(y[groups==gr],
             ylab="n",col=cols[[gr]],main='',
             breaks=breaks,xlim=c(min(breaks),max(breaks)),
             ylim=c(0,mx),axes=FALSE,xaxs='i','yaxs'='i');
          
        box(); 
        if (x==1 | x == 3) {
            axis(1,labels=breaks[brid],at=breaks[brid])
        } else {
            axis(3,labels=breaks[brid],at=breaks[brid])
            axis(1,labels=FALSE,at=breaks[brid])
        }
        if (x == 1) { 
            # omit top tick as this is in label region
            ticks=axTicks(2)
            if (ticks[length(ticks)]>0.95*mx) {
                axis(2,labels=ticks[1:(length(ticks)-1)],
                     at=ticks[1:(length(ticks)-1)])
            } else {
                axis(2)
            }
        }
        rect(min(breaks),mx-0.1*mx,max(breaks),mx,col='#FFE4CC')
        text((min(breaks)+max(breaks))/2,((mx-0.1*mx)+mx)/2,gr,adj=0.5,cex=1.5)
        if (length(levels(groups)) %in% c(2,4) & x %in% c(1,3)) {
            par(mai=c(0.4,0.3,0.4,0.3))
            axis(3,labels=FALSE)
            
        }
        if (length(levels(groups)) %in% c(2,4) & x %in% c(2,4)) {
            par(mai=c(0.4,0.3,0.4,0.3))
            axis(4,labels=FALSE)
            
        }
        if (length(levels(groups)) %in% c(3,6) & x %in% c(1,4)) {
            par(mai=c(0.4,0.3,0.4,0.3))
        }
        if (length(levels(groups)) %in% c(3,6) & x %in% c(2,5)) {
            par(mai=c(0.4,0.0,0.4,0.6))
        }
        if (length(levels(groups)) %in% c(3,6) & x %in% c(3,6)) {
            axis(4,labels=FALSE)
            par(mai=c(0.4,0.0,0.4,0.6))
        }
        x=x+1
    }
    par(opar)
}

sbi_mhist <- sbi$mhist

#' FILE: sbi/man/sbi_mi.Rd
#' \name{sbi$mi}
#' \alias{sbi$mi}
#' \alias{sbi_mi}
#' \title{Mutual Information for two numerical variables or for a binned table}
#' \description{
#'   Return the mutual information, the non-linear strength of a relationship between two 
#'   numerical or of a binned table.
#' }
#' \usage{sbi_mi(x,y=NULL,breaks=4,norm=FALSE)}
#' \arguments{
#'   \item{x}{either a binned table, a matrix or data.frame or a numerical vector}
#'   \item{y}{a numerical vector if x is not a binned table or matrix or data.frame}
#'   \item{breaks}{number of breaks to create a binned table if x and y are numerical vectors, default: 4}
#'   \item{norm}{if input is given should the matrix be normalized by dividing the off-diagonal values by the mutual information in the diagonals, so the self mutual information, default: FALSE}
#' }
#' \details{
#' The function computes the mutual information between two categorical variables.
#' }
#' \value{Mutual information value as scalar if input is table or two vectors or as matrix if input is matrix or data.frame}
#' \examples{
#' rn1=rnorm(100,mean=10,sd=1);
#' rn2=rn1+0.5*rnorm(100)
#' cor(rn1,rn2) # high
#' cor(rn1,sample(rn2)) #random 
#' sbi$mi(rn1,rn2) # high 
#' sbi$mi(rn1,sample(rn2)) #random
#' sbi$mi(rn1,rn2,breaks=4)
#' sbi$mi(rn1,rn2,breaks=7)
#' data(swiss)
#' round(sbi$mi(swiss),2)
#' round(sbi$mi(swiss,norm=TRUE),2)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/mi.R
sbi$mi = function (x,y=NULL,breaks=4,norm=FALSE) {
    if (is.matrix(x) | is.data.frame(x)) {
        if (ncol(x)==2) {
            return(sbi$mi(x=x[,1],y=x[,2],breaks=breaks))
        } else {
            M=matrix(0,nrow=ncol(x),ncol=ncol(x))
            rownames(M)=colnames(M)=colnames(x)
            for (i in 1:(ncol(x)-1)) {
                for (j in i:ncol(x)) {
                    M[i,j]=M[j,i]=sbi$mi(x[,i],x[,j],breaks=breaks)
                }   
            }
            # last cell
            M[ncol(x),ncol(x)]=sbi$mi(x[,ncol(x)],x[,ncol(x)])
            if (norm) {
                M=M/diag(M)
            }
            return(M)
        }
    }
    if (!is.table(x)) {
        if (class(y)[1] != "NULL") {
            x=table(cut(x,breaks=breaks),cut(y,breaks=breaks))        
        } else {
            stop("if x is vector, y must be given as well")
        }
    }
    f1=x/sum(x)
    fx=rowSums(f1)
    fy=colSums(f1)
    fn=fx %o% fy
    f2=fn/sum(fn)
    LR = ifelse(f1>0,log(f1/f2),0)
    MI = sum(f1*LR)
    return(MI)
}

sbi_mi = sbi$mi

#' FILE: sbi/man/sbi_mkdoc.Rd
#' \name{sbi$mkdoc}
#' \alias{sbi$mkdoc}
#' \alias{sbi_mkdoc}
#' \title{Extract embedded Markdown documentation and Code chunks}
#' \description{
#'   Extract embedded Markdown documentation after `#'` and convert it into HTML. 
#'   Further include constructs like '## include "header.md" are supported.
#' }
#' \usage{sbi_mkdoc(infile,cssfile="mini.css",eval=FALSE)}
#' \arguments{
#'   \item{infile}{R file with embedded Markdown code (after #' comments)}
#'   \item{cssfile}{css stylesheet file, if not there a minimal css file will be created, you can modify the file later, default: mini.css}
#'   \item{eval}{should the code chunks being evaluated, default: FALSE (for security reasons)}
#' }
#' \examples{ %options: eval=FALSE
#' \dontrun{
#'  sbi$mkdoc('test.R')
#'  } 
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/mkdoc.R
sbi$mkdoc <- function (infile,cssfile="mini.css",eval=FALSE)  {
    if (eval & !requireNamespace("rmarkdown")) {
        stop("Error: library rmarkdown missing but it is required!")
    }
    t1=Sys.time()
    cat("converting ...", infile,"\n")
    fin  = file(infile, "r")
    outfile=gsub("\\.[rR][a-z]*$",".Rmd",infile)
    htmlfile=gsub("\\.[rR][a-z]*$",".html",infile)    
    fout = file(outfile,'w')
    while(length((line = readLines(fin,n=1)))>0) {
        if (grepl("^\\s*#'",line)) {
            line=gsub("^\\s*#' ?","",line)       
            if (!eval) {
                line=gsub("```\\{r .+","```{r}",line)
            }
            cat(line,"\n",file=fout)
        } else if (grepl("^\\s*## include ",line)) {
            fname=gsub(".+?include +\"(.+)\".*","\\1",line) 
            if (file.exists(fname)) {             
                inc=file(fname,"r")             
                while(length((linei = readLines(inc,n=1)))>0) {                         
                    cat(linei,"\n",file=fout)
                }
                close(inc)
            }
        }
    }
    close(fin)
    close(fout)
    if (!file.exists(cssfile)) {
        fout = file(cssfile,'w')
        cat(sbi$CSS,"\n",file=fout)
        close(fout)
    }
    if (!eval) {
        system(sbi$fmt("pandoc -s -f markdown -c {1} -o {2} {3}",cssfile,htmlfile,outfile))
    } else {
        rmarkdown::render(infile,rmarkdown::html_document(css=cssfile,theme=NULL))
    }
    cat("Processing done in",round(as.numeric(Sys.time()-t1,units="secs"),2),"seconds!\n")
}
sbi_mkdoc = sbi$mkdoc


#' FILE: sbi/man/sbi_moranI.Rd
#' \name{sbi$moranI}
#' \alias{sbi$moranI}
#' \alias{sbi_moranI}
#' \title{Measure of global spatial autocorrelation adapted for networks}
#' \description{
#'   The function sbi_moranI calculates the global Moran's I for the clustering of node
#'   properties, positive values indicate a tendency of neighborhood
#'   of nodes where they have similar property values, whereas negative values indicate a tendency of 
#'   agglomeration of node with high values towards nodes with low vales.
#'   values around zero indicate no association between the node values 
#'   of neighbor nodes. 
#' }
#' \usage{sbi_moranI(A, x,B=1000)}
#' \arguments{
#' \item{A}{adjacency matrix of an undirected graph}
#' \item{x}{node values for the nodes of the adjacency matrix}
#' \item{B}{number of boostrap samplings to determin the p-values for the Moran I value, default: 1000}
#' }
#' \value{List with following components:
#'   \item{estimate}{gives the moran I value which should be between -1 and 1}
#'   \item{p.value.greater}{proportion of boostrapped moran I values which where larger than the estimate value}
#'   \item{p.value.less}{proportion of boostrapped moran I values which where smaller than the estimate value}
#'   \item{p.value.two.sided}{two sided p-value calculated on the boostrapped p-values}
#' }
#' \references{
#'   \itemize{
#'     \item Moran, P. A. (1950). Notes on continuous stochastic phenomena. \emph{Biometrika, 37(1/2), 17-23}.
#'   }
#' }

#' \examples{
#' set.seed(1)
#' # create ring network with 8 nodes
#' A = matrix(0,nrow=8,ncol=8)
#' rownames(A)=colnames(A)=LETTERS[1:8]
#' A['A','B']=1;A['B','C']=1;A['C','D']=1
#' A['D','E']=1;A['E','F']=1; A['F','G']=1; 
#' A['G','H']=1 ; A['A','H']=1; # ring
#' A[lower.tri(A)]=t(A)[lower.tri(A)] # undirected
#' values=c(1,2,3,4,4,3,2,1) # neighbor nodes have similar values
#' unlist(sbi$moranI(A,values))
#' values=c(1,3,1,4,1,3,1,4) # neighbor nodes have very distinct values
#' unlist(sbi$moranI(A,values))
#' values=sample(values) # just random pattern
#' unlist(sbi$moranI(A,values))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/moranI.R

sbi$moranI <- function (A,x,B=1000) {
    values=x
    stopifnot(length(values) == nrow(A), length(values) == ncol(A))
    x <- values - mean(values,na.rm=TRUE)
    n <- nrow(A)
    i = c()
    j = c()
    for (ii in 1:(nrow(A)-1)) {
        for (jj in (ii+1):nrow(A)) {
            if (A[ii,jj]>0) {
                i=c(i,ii)
                j=c(j,jj)
            }
        }
    }
    w=rep(1,length(i))

    stopifnot(!any(is.na(i)), !any(is.na(j)))
    S0 <- sum(w)
    den <- sum(x^2)
    num <- sum(w * (x[i] * x[j]))
    I_obs <- (n / S0) * (num / den)
    I_perm <- replicate(B, {
                        
      xp <- sample(values) - mean(values,na.rm=TRUE)  # keep same centering
      nump <- sum(w * (xp[i] * xp[j]))
      (n / S0) * (nump / sum(xp^2))
  })
    return(list(Moran_I = I_obs,
                p.value.greater   = mean(I_perm >= I_obs),
                p.value.less      = mean(I_perm <= I_obs),
                p.value.two.sided = mean(abs(I_perm) >= abs(I_obs))))
}

sbi_moranI = sbi$moranI

#' FILE: sbi/man/sbi_nfig.Rd
#' \name{sbi$nfig}
#' \alias{sbi$nfig}
#' \alias{sbi_nfig}
#' \title{Return the current figure number in Markdown documents}
#' \description{Return the figure number, usually in figure legends. Thso command loads optionally a cache file, figs.RData in the
#'  current directory.}
#' \usage{sbi_nfig(label)}
#' \arguments{
#'   \item{label}{a text label for the figure, later used to get the figure number using the `rfig` method,
#'   if the label is in use already returns the figure number for that label.}
#' }
#' \details{
#' The function is mainly used in Markdown documents for figure numbering and referencing.
#' }
#' \value{Current figure number as integer.}
#' \examples{
#' sbi$nfig('test1')
#' sbi$nfig('test2')
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/nfig.R
sbi$nfig <- function (label) {
    if (label %in% names(.sbi_env$figs)) {
        return(.sbi_env$figs[[label]])
    } else {
        .sbi_env$figs['N'] = .sbi_env$figs[['N']]+1
        .sbi_env$figs[label] = .sbi_env$figs[['N']]
        return(.sbi_env$figs[['N']])
    }
}
sbi_nfig = sbi$nfig
#' FILE: sbi/man/sbi_rfig.Rd
#' \name{sbi$rfig}
#' \alias{sbi$rfig}
#' \alias{sbi_rfig}
#' \title{Return the figure number for the given label in Markdown documents}
#' \description{Return the figure number, usually in the text to reference
#' a figure which was defined earlier.}
#' \usage{sbi_rfig(label)}
#' \arguments{
#'   \item{label}{text label for the figure, previously used to define the figure number using the `nfig` method}
#' }
#' \details{
#' The function is mainly used in Markdown documents for figure numbering and referencing.
#' }
#' \value{Figure number for the given label.}
#' \examples{
#' sbi$nfig('test1')
#' sbi$nfig('test2')
#' sbi$rfig('test2')
#' sbi$rfig('test1')
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/rfig.R

sbi$rfig <- function (label) {
    if (label %in% names(.sbi_env$figs)) {
        return(.sbi_env$figs[[label]])
    } else {
        return(0)
    }
}

sbi_rfig = sbi$rfig
#' FILE: sbi/man/sbi_ntab.Rd
#' \name{sbi$ntab}
#' \alias{sbi$ntab}
#' \alias{sbi_ntab}
#' \title{Return the current table number in Markdown documents}
#' \description{Return the table number, usually in table legends.}
#' \usage{sbi_ntab(label)}
#' \arguments{
#'   \item{label}{a text label for the table, later used to get the table number using the `rtab` method, 
#'   if the label is in use already returns the table number for that label.}
#' }
#' \details{
#' The function is mainly used in Markdown documents for table numbering and referencing.
#' }
#' \value{Current table number as integer.}
#' \examples{
#' sbi$ntab('test1')
#' sbi$ntab('test2')
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/ntab.R

sbi$ntab <- function (label) {
    if (label %in% names(.sbi_env$tabs)) {
        return(.sbi_env$tabs[[label]])
    } else {
        .sbi_env$tabs['N'] = .sbi_env$tabs[['N']]+1
        .sbi_env$tabs[label] = .sbi_env$tabs[['N']]
        return(.sbi_env$tabs[['N']])
    }
}
sbi_ntab = sbi$ntab

#' FILE: sbi/man/sbi_rtab.Rd
#' \name{sbi$rtab}
#' \alias{sbi$rtab}
#' \alias{sbi_rtab}
#' \title{Return the table number for the given label in Markdown documents}
#' \description{Return the table number, usually in the text to reference
#' a table which was defined earlier.}
#' \usage{sbi_rtab(label)}
#' \arguments{
#'   \item{label}{text label for the table, previously used to define the table number using the `ntab` method}
#' }
#' \details{
#' The function is mainly used in Markdown documents for table numbering and referencing.
#' }
#' \value{Table number for the given label.}
#' \examples{
#' 
#' sbi$ntab('test1')
#' sbi$ntab('test2')
#' sbi$rtab('test2')
#' sbi$rtab('test1')
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/rtab.R
sbi$rtab <- function (label) {
    if (label %in% names(.sbi_env$tabs)) {
        return(.sbi_env$tabs[[label]])
    } else {
        return(0)
    }
}

sbi_rtab = sbi$rtab

#' FILE: sbi/man/sbi_modus.Rd
#' \name{sbi$modus}
#' \alias{sbi$modus}
#' \alias{sbi_modus}
#' \title{Return the most often Level in a Categorical variable}
#' \description{Return the most often apparent level in the categorical variable.}
#' \usage{sbi_modus(catvar)}
#' \arguments{
#'   \item{catvar}{a vector with elements of class factor or character.}
#' }
#' \details{
#' The function computes the mode, i.e., the most frequent level in the given categorical variable.
#' }
#' \value{Most often apparent level in the categorical variable.}
#' \examples{
#' sbi$modus(c('A', 'A', 'B', 'C'))
#' sbi$modus(c('A', 'A', 'B', 'B', 'C'))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/modus.R


sbi$modus <- function (catvar) {
  tab <- table(catvar)
  idx <- which(max(tab) == tab)
  return(names(tab)[idx])
}
sbi_modus = sbi$modus

#' FILE: sbi/man/sbi_pcor.Rd
#' \name{sbi$pcor}
#' \alias{sbi$pcor}
#' \alias{sbi_pcor}
#' \title{Partial Correlation}
#' \description{Partial correlation between two variables after control for other variables.}
#' \usage{sbi_pcor(x,y,z, method="pearson")}
#' \arguments{
#'   \item{x}{numeric vector, missing values are allowed}
#'   \item{y}{numeric vector, missing values are allowed}
#'   \item{z}{numeric vector, matrix or data frame,  missing values are allowed}
#'   \item{method}{character string indicating which partial correlation coefficient is to be computed, either "pearson" (default), or or "spearman"}
#' }
#' \value{Estimate gives the partial correlation coefficient between x and y given z}
#' \details{
#'   Calculate partial correlation coefficient of either parametric ("Pearson") 
#'   or non-parametric ("Spearman") statistics corrected for one or more other variables.
#' }
#' \examples{
#' y.data <- data.frame(
#'   hl=c(7,15,19,15,21,22,57,15,20,18),
#'   disp=c(0.000,0.964,0.000,0.000,0.921,0.000,0.000,1.006,0.000,1.011),
#'   deg=c(9,2,3,4,1,3,1,3,6,1),
#'   BC=c(1.78e-02,1.05e-06,1.37e-05,7.18e-03,0.00e+00,0.00e+00,0.00e+00,
#'        4.48e-03,2.10e-06,0.00e+00)
#' )
#' # partial correlation between "hl" and "disp" given "deg" and "BC"
#' sbi$pcor(y.data$hl,y.data$disp,y.data[,c("deg","BC")])
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_pcor.test]{sbi$pcor.test}.}

#' FILE: sbi/R/pcor.R
sbi$pcor = function (x,y,z,method='pearson') {
    r=sbi$pcor.test(x,y,z,method=method)$estimate
    return(r)
}

sbi_pcor = sbi$pcor

#' FILE: sbi/man/sbi_pcor.test.Rd
#' \name{sbi$pcor.test}
#' \alias{sbi$pcor.test}
#' \alias{sbi_pcor.test}
#' \title{Partial Correlation test}
#' \description{Partial correlation test between two variables after control for other variables.}
#' \usage{sbi_pcor.test(x,y,z,method="pearson")}
#' \arguments{
#'   \item{x}{numeric vector, missing values are allowed}
#'   \item{y}{numeric vector, missing values are allowed}
#'   \item{z}{numeric vector, matrix or data frame,  missing values are allowed}
#'   \item{method}{character string indicating which partial correlation coefficient is to be computed, either "pearson" (default), or or "spearman"}
#' }
#' \value{Returns list with the following components:
#'   \item{estimate}{gives the partial correlation coefficient between x and y given z}
#'   \item{p.value}{gives the p-value of the test}
#'   \item{statistics}{gives the value of the test statistics}
#'   \item{n}{gives the number of samples after deleting all the missing samples}
#'   \item{gn}{gives the number of given variables}
#'   \item{method}{gives the correlation method used}
#' }
#' \details{
#'   Calculate partial correlation coefficient of either parametric ("Pearson") 
#'   or non-parametric ("Spearman") statistics corrected for one or more other variables.
#' 
#'   This implementation is based on ideas in:
#'   \url{http://r.789695.n4.nabble.com/Partial-correlations-and-p-values-td908641.html}
#'   same results as with ppcor package!
#' }
#' \examples{
#' y.data <- data.frame(
#'   hl=c(7,15,19,15,21,22,57,15,20,18),
#'   disp=c(0.000,0.964,0.000,0.000,0.921,0.000,0.000,1.006,0.000,1.011),
#'   deg=c(9,2,3,4,1,3,1,3,6,1),
#'   BC=c(1.78e-02,1.05e-06,1.37e-05,7.18e-03,0.00e+00,0.00e+00,0.00e+00,
#'        4.48e-03,2.10e-06,0.00e+00)
#' )
#' # partial correlation between "hl" and "disp" given "deg" and "BC"
#' sbi$pcor.test(y.data$hl,y.data$disp,y.data[,c("deg","BC")])
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_pcor]{sbi$pcor}.}

#' FILE: sbi/R/pcor.test.R
sbi$pcor.test <- function (x,y,z,method='pearson') {
   if (is.data.frame(z)) {
       z=as.matrix(z)
   }
   if (is.matrix(z)) {
       df=data.frame(x=x,y=y) 
       for (col in 1:ncol(z)) {
           df=cbind(df,z=z[,col])
           colnames(df)[ncol(df)]=colnames(z)[col]
       }
   } else {
       df=data.frame(x=x,y=y,z=z)
   }
   frmx=formula(paste("x~",paste(colnames(df)[3:ncol(df)],collapse="+"),sep=""))
   frmy=formula(paste("y~",paste(colnames(df)[3:ncol(df)],collapse="+"),sep=""))
   df=na.omit(df)
   if (method=='spearman') {
       df=as.data.frame(apply(df,2,rank))
   }
   xres=residuals(lm(frmx,data=df))
   yres=residuals(lm(frmy,data=df))

   pr=cor(xres,yres)
   gn=ncol(df)-2 # number of z
   n=nrow(df)
   statistic <- pr*sqrt((n-2-gn)/(1-pr^2))
   p.value <- 2*pnorm(-abs(statistic))
   return(data.frame(estimate=pr,p.value=p.value,statistic=statistic,n=n,gn=gn,method=method))
}

sbi_pcor.test = sbi$pcor.test

#' FILE: sbi/man/sbi_rad2deg.Rd
#' \name{sbi$rad2deg}
#' \alias{sbi$rad2deg}
#' \alias{sbi_rad2deg}
#' \title{Convert Angle from Radians to Degrees}
#' \description{Convert an angle from radians to degrees.}
#' \usage{sbi_rad2deg(x)}
#' \arguments{
#'   \item{x}{Angle in radians}
#' }
#' \value{The angle converted to degrees.}
#' \examples{
#' sbi$rad2deg(1)
#' sbi$rad2deg(pi) # Returns pi radians
#' sbi$rad2deg(sbi$deg2rad(360))  # Converts 360 degrees to radians and back to degrees
#' }
#' \seealso{\link[sbi:sbi_deg2rad]{sbi$deg2rad}}

#' FILE: sbi/R/rad2deg.R
sbi$rad2deg <- function (x) {
  return((x * 180) / (pi))
}

sbi_rad2deg = sbi$rad2deg

#' FILE: sbi/man/sbi_packageDependencies.Rd
#' \name{sbi$packageDependencies}
#' \alias{sbi$packageDependencies}
#' \alias{sbi_packageDependencies}
#' \title{display packages dependencies}
#' \description{
#'   Please use only the packages you really need. 
#'   If there is just a simple functionality try to code this yourself, for instance the [sbi$drop_na](#drop_na) functionality. So, before you install a package check what other 
#'   packages you get. If you give your script to other users, they must install all these packages as well.
#' }
#' \usage{sbi_packageDependencies(pkgName, mode='all', cran="https://ftp.belnet.be/mirror/CRAN/")}
#' \arguments{
#'   \item{pkgName}{package name given as text string}
#'   \item{mode}{which package names to return, the following modes are available:
#'                'all' - all required packages, 'install'  not yet installed packages,
#'                'nonbase' - packages not in a standard R installation,
#'               default: 'all' }
#'   \item{cran}{the default CRAN site, default: "https://ftp.belnet.be/mirror/CRAN/"}
#' }
#' \value{vector of required packages}
#' \examples{
#' sbi$packageDependencies('igraph',mode='nonbase') # not so many
#' sbi$packageDependencies('igraph',mode='all')
#' sbi$packageDependencies('tidyr',mode='nonbase')  # quite a lot!
#' sbi$packageDependencies('devtools',mode='nonbase')  # even more !
#' sbi$packageDependencies('sbi')  # myself ... should be zero!
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/packageDependencies.R
sbi$packageDependencies <- function(pkgName, mode='all', cran="https://ftp.belnet.be/mirror/CRAN/")  {
    x=pkgName
    if (!interactive()) {
         r <- getOption("repos");
         r["CRAN"] <- cran
         #"https://lib.ugent.be/CRAN/" 
         options(repos=r) 
    }
    requireNamespace("tools")
    deps=package_dependencies(x,recursive=TRUE)[[1]]
    if (mode == 'install') {
        idx = which(
        !(deps %in% rownames(installed.packages())))
        return(deps[idx])
    } else if (mode == 'nonbase') {
        ipacks=installed.packages()
        bpacks=ipacks[ipacks[,'Priority'] %in% 
            c('base','recommended'),]
        rnms=setdiff(rownames(ipacks),rownames(bpacks))
        return(intersect(deps,rnms))
    } else if (mode == 'all') {
        return(deps)
    } else {
        stop('mode must be either `all`, `install` or `nonbase`!')
    }

}
sbi_packageDependencies = sbi$packageDependencies

#' FILE: sbi/man/pairwise.effect_size.Rd
#' \name{sbi$pairwise.effect_size}
#' \alias{sbi$pairwise.effect_size}
#' \alias{sbi_pairwise.effect_size}
#' \title{Pairwise effect size for larger contingency tables or for numeric vs more than two factor problems }
#' \description{
#'   The function `sbi$pairwise.effect_size` calculates the effect size for contingency tables larger. 
#'   than 2x2 returning all pairwise effect size measures btween the factor levels.
#'   The default is to use Cohen's w for contingency tables and
#'   Cohen's d for number vs factor problems with more than two factor levels.
#' }
#' \usage{sbi_pairwise.effect_size(x, y=NULL,FUN=NULL,...)}
#' \arguments{
#'   \item{x}{whether a contingency table or a numerical vector. 
#'     In the latter case y must be given.
#'   }
#'   \item{y}{in case that x is numerical, the factor variable, default: NULL}
#'   \item{FUN}{the method to be used for effect size calculation, if not given the following defaults are
#'     chosen, in case of a contingency table, Cohen's W is returned,
#'     in case of a numeric vs factor problem, the default is Cohen's d, d
#'   }
#'   \item{...}{Arguments delegated to the effect size function}
#' }
#' \value{Effect size measure}
#' \examples{ %options: fig.width=6,fig.height=4
#' # data from New Eng. J. Med. 329:297-303, 1993
#' azt=as.table(matrix(c(76,399,129,332,44,29), byrow=TRUE,ncol=2))
#' rownames(azt)=c("AZT","Placebo","Dummy")
#' colnames(azt)=c("DiseaseProgress", "NoDiseaseProgress")
#' azt
#' sbi$cohensW(t(azt[1:2,]))
#' sbi$pairwise.effect_size(t(azt))
#' sbi$pairwise.effect_size(t(azt),FUN=sbi$cohensH)
#' x=rnorm(100)
#' y=as.factor(rep(LETTERS[1:4],each=25))
#' x[1:25]=x[1:25]+1.5
#' x[26:50]=x[26:50]+0.5
#' x[50:75]=x[50:75]+0.25
#' boxplot(x~y,col="grey70")
#' sbi$cohensD(x[1:50],y=as.factor(as.character(y[1:50])))
#' sbi$pairwise.effect_size(x,y)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_cohensW]{sbi$cohensW}}
#' FILE: sbi/R/pairwise.effect_size.R


sbi$pairwise.effect_size <- function (x, y=NULL,FUN=NULL,...) {
    if (is.table(x)) {
        if (is.null(FUN)) {
            FUN=sbi$cohensW
        } 
        tab=x
        res=matrix(0,nrow=ncol(tab),ncol=ncol(tab))
        rownames(res)=colnames(res)=colnames(tab)
        for (i in 1:(ncol(tab)-1)) {
            for (j in i:ncol(tab)) {
                res[i,j]=res[j,i]=FUN(tab[,c(i,j)])
            }
        }
        return(res)
    } else if (is.numeric(x) & is.factor(y)) {
        if (is.null(FUN)) {
            FUN=sbi$cohensD
        } 
        res=matrix(0,nrow=length(levels(y)),ncol=length(levels(y)))
        nms=rownames(res)=colnames(res)=levels(y)
        for (i in 1:(ncol(res)-1)) {
            for (j in (i+1):ncol(res)) {
                dx=x[y %in% nms[c(i,j)]]
                dy=as.factor(as.character(y[y %in% nms[c(i,j)]]))
                res[i,j]=res[j,i]=FUN(dx,dy,...)
            }
        }
        return(res)
    } else {
        stop("Error: Either x is a contingency table or x is numeric and y is factor!")
    }
}

sbi_pairwise.effect_size = sbi$pairwise.effect_size

#' FILE: sbi/man/sbi_pca_biplot.Rd
#' \name{sbi$pca_biplot}
#' \alias{sbi$pca_biplot}
#' \alias{sbi_pca_biplot}
#' \title{Improved Biplot for PCA Objects}
#' \description{
#' The function `sbi$pca_biplot` provides an improved biplot for
#' visualizing the pairwise scores of individual principal components of 
#' an object created using the function `prcomp`. In contrast to the default 
#' biplot function  this plot visualizes the data as points and not row numbers,
#' it allows to display groups using color codes and distribution ellipses.
#' }
#' \usage{ sbi_pca_biplot(pca,pcs=c("PC1","PC2"),
#'                        pch=19,col='black',
#'                        arrows=TRUE,arrow.fac=1,
#'                        ellipse=FALSE,ell.fill=FALSE,xlab=NULL,ylab=NULL,xlim=NULL,ylim=NULL,...) }
#' \arguments{
#' \item{pca}{pca object of class `prcomp`, created using the function `prcomp`}
#' \item{pcs}{the components to plot, default: c('PC1','PC2')}
#' \item{pch}{plotting character, default: 19}
#' \item{col}{plotting color, default: black}
#' \item{arrows}{should loading arrows be displayed, default: TRUE}
#' \item{arrow.fac}{scaling factor for arrow length, default: 1}
#' \item{ellipse}{should 85 and 95 confidence intervals for the chisq distribution be shown. If this is shown colors for each group using the col argument must be given, default: FALSE}
#' \item{ell.fill}{should a filled 85 percent confidence interval be shown, colors will be used from the plotting color with opacity, default: FALSE}
#' \item{xlab}{custom xlab, if not given the PC name with variance in percent is shown, default: NULL}
#' \item{ylab}{custom ylab, if not given the PC name with variance in percent is shown, default: NULL}
#' \item{xlim}{custom xlim, if not given the range of the PC is used and 5 percent space is added, default: NULL}
#' \item{ylim}{custom ylim, if not given the range of the PC is used and 5 percent space is added, default: NULL}
#' \item{\ldots}{additional arguments delegated to the standard plot function}
#' }
#' \value{NULL}
#' \examples{ %options: fig.width=10,fig.height=5 
#' par(mfrow=c(1,2))
#' data(iris)
#' cols=c("blue","green","red")
#' head(iris)
#' pci=prcomp(scale(iris[,1:4]))
#' sbi$pca_biplot(pci,col=rep(cols,each=50),ellipse=TRUE,ell.fill=TRUE,
#'  arrow.fac=2.3,arrows=TRUE,main="biplot")
#' legend("topright",pch=19,col=cols,levels(iris$Species))
#' sbi$pca_biplot(pci,col=rep(cols,each=50),ellipse=FALSE,
#'  arrows=FALSE,main="scoreplot")
#' }
#' FILE: sbi/R/pca_biplot.R
sbi$pca_biplot <- function (pca,pcs=c("PC1","PC2"),
                       pch=19,col='black',
                       arrows=TRUE,arrow.fac=1,
                       ellipse=FALSE,ell.fill=FALSE,xlab=NULL,ylab=NULL,xlim=NULL,ylim=NULL,...) {
    if (missing("xlab")) {
        xlab=paste(pcs[1]," (", round(summary(pca)$importance[2,pcs[1]]*100,1),"%)",sep="")
    } 
    if (missing("ylab")) {
        ylab=paste(pcs[2]," (", round(summary(pca)$importance[2,pcs[2]]*100,1),"%)",sep="")
    } 
    xlimits = range(pca$x[,pcs[1]])
    ylimits  = range(pca$x[,pcs[2]])
    if (missing(xlim)) {
        diff=diff(xlimits)*0.05
        xlim=c(xlimits[1]-diff,xlimits[2]+diff)
    }   
    if (missing(ylim)) {
        diff=diff(ylimits)*0.05
        ylim=c(ylimits[1]-diff,ylimits[2]+diff)
    }   
    plot(pca$x[,pcs[1]],pca$x[,pcs[2]],pch=pch,col=col,type="n",xlab=xlab,ylab=ylab,xlim=xlim,ylim=ylim,...)
    grid(lty=3,col="#666666")
    abline(h=0,lty=2)
    abline(v=0,lty=2)    
    if (ellipse) {
        if (length(col)!= nrow(pca$x)) {
            stop("colors must have same length as data points")
        }
        ell.col=col
        i=1
        for (cl in names(table(ell.col))) {
            C=cov(pca$x[ell.col==cl,c(pcs[1],pcs[2])])    # Covarianz-Matrix C bestimmen
            d85=qchisq(0.85, df = 2)     # 85% - Faktor , um die Ellipse zu skalieren
            M=colMeans(pca$x[ell.col==cl,c(pcs[1],pcs[2])]) #   Mittelwerte (Zentrum) des Clusters
            el=cluster::ellipsoidPoints(C, d85, loc=M)  # Ellipsen-Punkte aus C und M berechnen
            if (ell.fill) {
                colfill=paste(rgb(t(col2rgb(cl))/255),"33",sep="")
                polygon(el,col=colfill,border=NA)
                i=i+1
                next
            }
            lines(el,col=cl,lwd=1.5,lty=2)    #  Ellipse als geschlossene Linies zeichnen
            d95=qchisq(0.95, df = 2)     # 85% - Faktor , um die Ellipse zu skalieren
            el=cluster::ellipsoidPoints(C, d95, loc=M)  # Ellipsen-Punkte aus C und M berechnen
            lines(el,col=cl,lwd=1.5,lty=1)    #  Ellipse als geschlossene Linies zeichnen                        

        }
    }
    points(pca$x[,pcs[1]],pca$x[,pcs[2]],pch=pch,col=col,...)
    if (arrows) {
        loadings=pca$rotation
        arrows(0,0,loadings[,pcs[1]]*arrow.fac,loadings[,pcs[2]]*arrow.fac,
               length=0.1,angle=20,col='black')
        text(loadings[,pcs[1]]*arrow.fac*1.2,loadings[,pcs[2]]*arrow.fac*1.2,
             rownames(loadings),col='black',font=2)
    }
}
sbi_pca_biplot = sbi$pca_biplot

#' FILE: sbi/man/sbi_pca_corplot.Rd
#' \name{sbi$pca_corplot}
#' \alias{sbi_pca_corplot}
#' \alias{sbi$pca_corplot}
#' \title{PCA Correlation plot}
#' \description{
#'   The function provides a PCA correlation plot to show associations 
#'   between PCs and variables. The closer a variable to the PC coordinate 
#'   the higher the correlation, the more away from the center of the 
#'   coordinate system, the higher the impact of the variable on this PC.
#'   You can think about the corplot as a biplot omitting the samples and
#'   the arrows.
#' }
#' \usage{sbi_pca_corplot(pca,pcs=c("PC1","PC2"), main="Correlation plot",cex=NULL,nvar=64,...)}
#' \arguments{
#'   \item{pca}{
#'     pca object which was created using the function \code{prcomp}.
#'   }
#'   \item{pcs}{
#'     vector of two PCs to be plotted against each other, default: c('PC1','PC2')
#'   }
#'   \item{main}{
#'     title of the plot, default: 'Correlation plot'
#'   }
#'   \item{cex}{
#'     character expansion for the samples, default: NULL (automatic calculation)
#'   }
#'   \item{nvar}{
#'     number of variables which will be displayed, for both components the variables which contributes mostly to the variances will be used, default: 64.
#'   }
#'   \item{\ldots}{
#'     remaining arguments are delegated to the standard plot function
#'   }
#' }
#' \examples{
#' par(mfrow=c(1,2),mai=c(0.7,0.7,0.5,0.1))
#' library(cluster)
#' data(votes.repub)
#' pca=prcomp(t(na.omit(votes.repub)))
#' sbi$pca_corplot(pca)
#' data(swiss)
#' pca=prcomp(swiss,scale.=TRUE)
#' sbi$pca_corplot(pca)
#' }
#' \seealso{ 
#' \code{\link[sbi:sbi-package]{sbi-package}}, \code{\link[sbi:sbi-class]{sbi-class}},
#' \code{\link[sbi:sbi_pca_biplot]{sbi$pca_biplot}}, 
#' \code{\link[sbi:sbi_pca_pairs]{sbi$pca_pairs}}, 
#' \code{\link[sbi:sbi_pca_plot]{sbi_pca_plot}}
#' }
#' FILE: sbi/R/pca_corplot.R
sbi$pca_corplot <- function (pca,pcs=c("PC1","PC2"), main="Correlation plot",cex=NULL,nvar=64,...) {
  if (is.logical(pca$scale)) {
    df=t(t(pca$x %*% t(pca$rotation)) + pca$center)
  } else {
    df=t(t(pca$x %*% t(pca$rotation)) * pca$scale + pca$center)  
  }
  xlab=paste(pcs[1]," (", round(summary(pca)$importance[2,pcs[1]]*100,1),"%)",sep="")
  ylab=paste(pcs[2]," (", round(summary(pca)$importance[2,pcs[2]]*100,1),"%)",sep="")    
  getMainLoadings = function (pca,PC="PC1",n=10) {
    return(rownames(head(pca$rotation[rev(order(abs(pca$rotation[,PC]))),],n)))
  }
  #this=dpca
  plot(1,xlim=c(-1.1,1.1),ylim=c(-1.1,1.1),pch="",
       xlab=xlab,
       ylab=ylab,
       asp=1,main=main,...)
  # library plotrix       
  draw.circle =  function (x, y, radius, nv = 100, border = NULL, col = NA, lty = 1, 
                           lwd = 1) 
  {
    xylim <- par("usr")
    plotdim <- par("pin")
    ymult <- (xylim[4] - xylim[3])/(xylim[2] - xylim[1]) * plotdim[1]/plotdim[2]
    angle.inc <- 2 * pi/nv
    angles <- seq(0, 2 * pi - angle.inc, by = angle.inc)
    if (length(col) < length(radius)) 
      col <- rep(col, length.out = length(radius))
    for (circle in 1:length(radius)) {
      xv <- cos(angles) * radius[circle] + x
      yv <- sin(angles) * radius[circle] * ymult + y
      polygon(xv, yv, border = border, col = col[circle], lty = lty, 
              lwd = lwd)
    }
    invisible(list(x = xv, y = yv))
  }
  draw.circle(0,0,1,lty=2)
  lines(c(0,0),c(1.1,-1.1),lwd=2)
  lines(c(1.1,-1.1),c(0,0),lwd=2)
  x=1
  if (length(colnames(df))>nvar) {
    cnames=getMainLoadings(pca,pcs[1],nvar)
    cnames2=getMainLoadings(pca,pcs[2],nvar)
    cnames=unique(cnames,cnames2)
  } else {
    cnames =colnames(df)
  }
  if (is.null(cex)) {
    text.cex=0.4+4/length(cnames)
    if (text.cex > 1.2) {
      text.cex=1.2
    }
  } else {
    text.cex=cex
  }
  mcor1=c()
  mcor2=c()
  for (cname in cnames) {
    mcor1=c(mcor1,cor.test(df[,cname],pca$x[,pcs[1]])$estimate)
    mcor2=c(mcor2,cor.test(df[,cname],pca$x[,pcs[2]])$estimate)
  }
  text(mcor1,mcor2,labels=cnames,cex=text.cex)
}

sbi_pca_corplot = sbi$pca_corplot

#' FILE: sbi/man/sbi_pca_oncor.Rd
#' \name{sbi$pca_oncor}
#' \alias{sbi$pca_oncor}
#' \alias{sbi_pca_oncor}
#' \title{Perform a PCA on a Correlation matrix}
#' \description{
#'   The function `sbi$pca_oncor` does a PCA using eigenvector eigenvalue decomposition
#'   on a correlation matrix. PCA usually performs Pearson correlation internally what
#'   leads to a highly outlier sensitive analysis. If the user decides
#'   to use a method like Spearman or even bi-serial, polychoric or for nominal data
#'   effect size measures like Cohen's W this method here can be used. Note that this
#'   does not return new coordinates for the sample as the sample contribution is lost in the
#'   correlation matrix. The method might however be used to check if the results between
#'   Pearson and Spearman PCA are similar or does outliers lead to a completely different result.
#' }
#' \usage{ sbi_pca_oncor(x) }
#' \arguments{
#' \item{x}{a symmetric matrix usually with pairwise correlations}
#' }
#' \value{PCA like list object with components sd and rotation}
#' \examples{
#' data(USArrests)
#' C=cor(USArrests)
#' sbi$pca_oncor(C)
#' pcc=sbi$pca_oncor(C)
#' # variances
#' pcc$sdev^2/sum(pcc$sdev^2)
#' cumsum(pcc$sdev^2/sum(pcc$sdev^2))
#' pca=prcomp(scale(USArrests))
#' summary(pca)
#' D=cor(USArrests,method="spearman") 
#' pcc=sbi$pca_oncor(D)
#' pcc
#' 
#' pcc$sdev^2/sum(pcc$sdev^2)
#' }
#' 
#' FILE: sbi/R/pca_oncor.R
sbi$pca_oncor <- function (x) {
    ev=eigen(x)
    res=list(rotation=ev$vectors,sdev=sqrt(ev$values))
    colnames(res$rotation)=paste("PC",1:ncol(x),sep="")
    rownames(res$rotation)=rownames(x)
    return(res)
             
}
sbi_pca_oncor = sbi$pca_oncor
#' FILE: sbi/man/sbi_pca_pairs.Rd
#' \name{sbi$pca_pairs}
#' \alias{sbi$pca_pairs}
#' \alias{sbi_pca_pairs}
#' \title{Improved Pairs plot for PCA objects}
#' \description{
#'   The function `sbi$pca_pairs` provides an improved pairs plot for
#'   visualizing the pairwise scores of the individual components of an analyses 
#'   using the function `prcomp`. In contrast to the default `pairs` function 
#'   this plot visualizes in the diagonal as well the variances and 
#'   a density line for the component scores.
#' }
#' \usage{ sbi_pca_pairs(pca,n=10,groups=NULL, col='black', pch=19, legend=FALSE, ...) }
#' \arguments{
#' \item{pca}{pca object which was created using the function `prcomp`.}
#' \item{n}{maximal number of components to visualize, default: 10}
#' \item{groups}{vector with classes having the same length than the input matrix for prcomp has rows, default: NULL}
#' \item{col}{colors for the plotting, character, default: 'black'}
#' \item{pch}{plotting, symbol, default: 19}
#' \item{legend}{should the legend be displayed on top, default: FALSE}
#' \item{\ldots}{additional arguments delegated to the standard `pairs` function}
#' }
#' \value{NULL}
#' \examples{
#' data(iris)
#' pci=prcomp(iris[,1:4],scale=TRUE)
#' sbi$pca_pairs(pci,pch=15,groups=iris[,5],
#'  legend=TRUE,oma=c(5,4,4,4),col=as.numeric(iris[,5])+1)
#' }
#' 

#' FILE: sbi/R/pca_pairs.R

sbi$pca_pairs <- function (pca,n=10,groups=NULL, col='black',pch=19,legend=FALSE,...) {
    sbi$N = 1
    if (n>ncol(pca$x)) {
        n=ncol(pca$x)
    }
    pst=FALSE
    if (class(groups) != "NULL" & length(col) != length(groups)) {
        coln=length(levels(as.factor(groups)))
        cols=sbi$pastel(coln)
        col=cols[as.numeric(as.factor(as.character(groups)))]
        pst=TRUE
    }
    panel.text =function (x,...) {
        usr <- par("usr"); on.exit(par(usr=usr))
        par(usr = c(0, 1, 0, 1))
        text(0.5,0.5,
             paste(sprintf("%.1f",summary(pca)$importance[2,sbi$N]*100),"%",
                   sep=""),cex=1.5)
        ds=density(pca$x[,sbi$N],na.rm=TRUE)
        ds$x=ds$x-min(ds$x)
        ds$x=ds$x/max(ds$x)
        ds$y=(ds$y/max(ds$y)*0.3)
        polygon(ds,col='grey80')
        sbi$N = sbi$N + 1
    }
    pairs(pca$x[,1:n],diag.panel=panel.text,col=col,pch=pch,...)
    if (legend && class(groups) != "NULL") {
        opar=par()
        options(warn=-1)
        par(fig = c(0, 1, 0, 1), oma = c(0, 0, 0, 0), mar = c(0, 0, 0, 0), new = TRUE)
        plot(0, 0, type = "n", bty = "n", xaxt = "n", yaxt = "n")
        if (pst) {
            leg.cols=sbi$pastel(coln)[as.numeric(as.factor((levels(as.factor(groups)))))]
        } else {
            cols=col
            names(cols)=as.character(groups)
            lcol=cols[unique(names(cols))]
            leg.cols=as.numeric(lcol)
        }
        legend('bottom', levels(as.factor(groups)), xpd = TRUE, 
               horiz = TRUE, inset = c(0,0), 
               bty = "n", pch = pch, col = leg.cols, cex = 1.2)
        
        par(opar)
    }
}
sbi_pca_pairs = sbi$pca_pairs
#' FILE: sbi/man/sbi_pca_plot.Rd
#' \name{sbi$pca_plot}
#' \alias{sbi$pca_plot}
#' \alias{sbi_pca_plot}
#' \title{Improved Bar- or Screeplot for PCA Objects}
#' \description{
#'   The function `sbi$pca_plot` provides an improved bar- or screeplot for
#'   visualizing the variances of the individual components of an analyses 
#'   using the function _prcomp_. In contrast to the default plot function 
#'   this plot visualize cumulative and individual variances in percent.
#' }
#' \usage{ sbi_pca_plot(pca,n=10,type="bar", cex=1.5, 
#'                      legend=TRUE,xlab="Components",ylab="Variance (\%)",
#'                      pc.col=c("light blue","grey"),...)}
#' \arguments{
#' \item{pca}{pca object which was created using the function `prcomp`}
#' \item{n}{maximal number of components to visualize, default: 10}
#' \item{type}{plotting type either "bar" or "scree", default: "bar"}
#' \item{cex}{character expansion for the legend and the screeplot plotting characters, default: 1.5}
#' \item{legend}{should the legend be displayed on top, default: TRUE}
#' \item{xlab}{label for the x-axis, default "Components"}
#' \item{ylab}{label for the y-axis, default "Variances(\%)"}
#' \item{pc.col}{colors for the PC variances, first individual, second color for the cumulative variance, default: c("light blue","grey")}
#' \item{\ldots}{additional arguments delegated to the standard plot function}
#' }
#' \value{NULL}
#' \examples{ %options: fig.width=10,fig.height=5
#' data(iris)
#' par(mfrow=c(1,2))
#' pcai=prcomp(iris[,1:4],scale=TRUE)
#' sbi$pca_plot(pcai)
#' sbi$pca_plot(pcai,type="scree",legend=FALSE)
#' }
#' 
#' FILE: sbi/R/pca_plot.R
sbi$pca_plot <- function (pca,n=10,type="bar", cex=1.5, 
                     legend=TRUE,xlab="Components",ylab="Variance (%)",
                     pc.col=c("light blue","grey"),...) {
    if (n>ncol(pca$x)) {
        n=ncol(pca$x)
    }
    if (legend) {
        ylim=c(0,120)
    } else {
        ylim=c(0,105)
    }
    if (type=="bar") {
        barplot(summary(pca)$importance[3,1:n]*100,
                ylim=ylim,col='white',
                xlab=xlab,ylab=ylab,axes=FALSE,...)
    } else {
        plot(summary(pca)$importance[3,1:n]*100,type="b",
                ylim=ylim,cex.axis=1.2,lwd=2,cex=cex,
                xlab=xlab,ylab=ylab,axes=FALSE,
                pch=15,col=pc.col[2],...)
        points(summary(pca)$importance[2,1:n]*100,type="b",cex=cex,
                lwd=2,xlab="", pch=15,col=pc.col[1],...)

        axis(1,at=1:n,labels=paste("PC",1:n,sep=""))
    }
    axis(2,at=c(20,40,60,80,100),labels=c(20,40,60,80,100))
    if (type == "bar") {
        barplot(summary(pca)$importance[3,1:n]*100,add=TRUE,col=pc.col[2],axes=FALSE)
        barplot(summary(pca)$importance[2,1:n]*100,add=TRUE,col=pc.col[1],axes=FALSE)        
    }
    abline(h=5,lty=2,lwd=0.5)
    abline(h=10,lty=2,lwd=0.5)
    abline(h=90,lty=2,lwd=0.5)
    abline(h=95,lty=2,lwd=0.5)    
    abline(h=100,lty=1,lwd=0.5)    
    if (legend) {
        legend("topleft",c("Component","Cumulative"),col=pc.col,pch=15,cex=1.5,box.lwd=0,ncol=2)
    }
    box()
}
sbi_pca_plot = sbi$pca_plot

#' FILE: sbi/man/sbi_pca_to_data.Rd
#' \name{sbi$pca_to_data}
#' \alias{sbi$pca_to_data}
#' \alias{sbi_pca_to_data}
#' \title{Transform prcomp PCA Objects  back to Data}
#' \description{
#'   The method allows you transform PCA data back to original data. 
#'   This can be as well used to eliminate some components and then create
#'   data by removing the effect of these components.
#' }
#' \usage{sbi_pca_to_data(pca)}
#' \arguments{
#'   \item{pca}{
#'     pca object of class prcomp
#'   }
#' }
#' \value{return data matrix with the original data}
#' \examples{
#' pca=prcomp(iris[,1:4])
#' head(iris[,1:4])
#' head(sbi$pca_to_data(pca))
#' # remove effect of first component
#' pca$rotation[,1]=0
#' head(sbi$pca_to_data(pca))
#' }
#' \seealso{ 
#' \code{\link[sbi:sbi-package]{sbi-package}},
#' \code{\link[sbi:sbi_pca_biplot]{sbi$pca_biplot}}, 
#' \code{\link[sbi:sbi_pca_corplot]{sbi$pca_corplot}}, 
#' \code{\link[sbi:sbi_pca_pairs]{sbi$pca_pairs}},
#' \code{\link[sbi:sbi_pca_plot]{sbi$pca_plot}},
#' \code{\link[sbi:sbi_pca_variances]{sbi$pca_variances}},
#' \code{\link[sbi:sbi_pca_varplot]{sbi$pca_varplot}}
#' }
#' FILE: sbi/R/pca_to_data.R
sbi$pca_to_data <- function (pca) {
  if (!is.logical(pca$scale)) {
    data=t(t(pca$x %*% t(pca$rotation)) * pca$scale + pca$center)   
  } else {
    data=t(t(pca$x %*% t(pca$rotation)) + pca$center)
  }
  return(data)
}

sbi_pca_to_data = sbi$pca_to_data


#' FILE: sbi/man/sbi_pca_variances.Rd
#' \name{sbi_pca_variances}
#' \alias{sbi$pca_variances}
#' \alias{sbi_pca_variances}
#' \title{Absolute Variance contributions of Variables to PC's}
#' \description{
#'   The function returns the absolute variance contributions for each variable to each component.
#'   Every squared loading value for each component and variable  is multiplied
#'   with the component importance. The sum of the returned matrix is therefor 1.
#' }
#' \usage{sbi_pca_variances(pca)}
#' \arguments{
#'   \item{pca}{
#'     a PCA object created with `prcomp`.
#'   }
#' }
#' \value{return matrix with absolute variances for each component and variable.}
#' \examples{
#' pca=prcomp(USArrests,scale=TRUE)
#' round(sbi$pca_variances(pca),2)
#' sum(sbi$pca_variances(pca))
#' }
#' \seealso{ 
#' \code{\link[sbi:sbi-package]{sbi-package}}, \code{\link[sbi:sbi-class]{sbi-class}},
#' \code{\link[sbi:sbi_pca_biplot]{sbi$pca_biplot}}, 
#' \code{\link[sbi:sbi_pca_corplot]{sbi$pca_corplot}}, 
#' \code{\link[sbi:sbi_pca_pairs]{sbi$pca_pairs}},
#' \code{\link[sbi:sbi_pca_plot]{sbi$pca_plot}},
#' \code{\link[sbi:sbi_pca_to_data]{sbi$pca_to_data}},
#' \code{\link[sbi:sbi_pca_varplot]{sbi$pca_varplot}}
#' }
#' FILE: sbi/R/pca_variances.R
sbi$pca_variances = function (pca) {
  imp=summary(pca)$importance[2,]
  var= summary(pca)$rotation[,]^2
  for (i in 1:ncol(var)) { var[,i]=var[,i]*imp[i] }
  return(var)
}

sbi_pca_variances = sbi$pca_variances

#' FILE: sbi/man/sbi_pca_varplot.Rd
#' \name{sbi_pca_varplot}
#' \alias{sbi$pca_varplot}
#' \alias{sbi_pca_varplot}
#' \title{PCA Variance plot}
#' \description{
#'   The function provides a PCA matrix plot to show associations 
#'   between PCs and variables. Shown are the squared values, but retaining the 
#'   original sign of the variances. So the absolute sum of all values should be one.
#' }
#' \usage{sbi_pca_varplot(pca, pcs=10, main="Variance plot", cex.lab=1.5, cex.sym=8, 
#'         cex.var=1, pch=16, ...)}
#' \arguments{
#'   \item{pca}{
#'     pca object which was created using the function \code{prcomp}
#'   }
#'   \item{pcs}{
#'     number of the first PC's or vector of PC names to be plotted, default: 10 (or max number of PC's)
#'   }
#'   \item{main}{
#'     title of the plot, default: 'Variance plot'
#'   }
#'   \item{cex.lab}{
#'     character expansion for column and rownames, default: 1.5
#'   }
#'   \item{cex.sym}{
#'     character expansion for the plotting symbols, default: 8
#'   }
#'   \item{cex.var}{
#'     character expansion for the variance values, default: 1
#'   }
#'   \item{pch}{
#'     plotting character for the variances, default: 16 (filled circle)
#'   }
#'   \item{\ldots}{
#'     remaining arguments are delegated to the standard plot function
#'   }
#' }
#' \examples{
#' data(USArrests)
#' sbi$pca_varplot(prcomp(USArrests,scale=TRUE),cex.sym=8)
#' data(swiss)
#' pca=prcomp(swiss,scale=TRUE)
#' round(sbi$pca_variances(pca),3)
#' sbi$pca_varplot(pca,cex.sym=5,cex.var=0.7,cex.lab=1)
#' }
#' \seealso{ 
#' \code{\link[sbi:sbi-package]{sbi-package}}, \code{\link[sbi:sbi-class]{sbi-class}},
#' \code{\link[sbi:sbi_pca_biplot]{sbi$pca_biplot}}, 
#' \code{\link[sbi:sbi_pca_corplot]{sbi$pca_corplot}}, 
#' \code{\link[sbi:sbi_pca_pairs]{sbi$pca_pairs}},
#' \code{\link[sbi:sbi_pca_plot]{sbi$pca_plot}},
#' \code{\link[sbi:sbi_pca_to_data]{sbi$pca_to_data}},
#' \code{\link[sbi:sbi_pca_variances]{sbi$pca_varplot}}
#' }
#' FILE: sbi/R/pca_varplot.R
sbi$pca_varplot = function (pca,pcs=10,main="Variance plot",
                              cex.lab=1.5,cex.sym=8, cex.var=1, pch=16,
                              ...) {
  vars=sbi$pca_variances(pca)
  pcar=summary(pca)$rotation
  if (class(pcs)=="numeric") {
    if (pcs>ncol(vars)) {
      pcs=ncol(vars)
    }
    vars=vars[,1:pcs]
  } else {
    vars=vars[,pcs]
  }
  mt=vars
  yend=nrow(mt)+1
  xend=ncol(mt)+1
  plot(1,type="n",xlab="",ylab="",axes=FALSE,
       xlim=c(-0.5,xend),ylim=c(nrow(mt)+0.35,0),...)
  text(1:(ncol(mt)),0.25,colnames(mt),cex=cex.lab)
  text(-0.5,1:nrow(mt),rownames(mt),cex=cex.lab,pos=4)
  cols=paste("#DD3333",rev(c(15,30, 45, 60, 75, 90, "AA","BB","CC","DD")),sep="")
  cols=c(cols,paste("#3333DD",c(15,30, 45, 60, 75, 90, "AA","BB","CC","DD"),sep=""))
  breaks=seq(-1,1,by=0.1)                  
  mt[pcar<0]=mt[pcar<0]*-1                      
  for (i in 1:nrow(mt)) {
    for (j in 1:ncol(mt)) {
      coli=cut(mt[j,i],breaks=breaks,labels=1:20)
      points(i,j,pch=pch,cex=cex.sym,col=cols[coli])
      text(x=j,y=i,label=sprintf("%0.2f",mt[i,j],2),cex=cex.var)
    }
  }
}

sbi_pca_varplot = sbi$pca_varplot


#' FILE: sbi/man/sbi_pastel.Rd
#' \name{sbi$pastel}
#' \alias{sbi$pastel}
#' \alias{sbi_pastel}
#' \title{Create up to 20 colors}
#' \description{Create a vector of pastel colors.}
#' \usage{sbi_pastel(n,palette="pastel",mode=NULL,amount=0.12,...)}
#' \arguments{
#'   \item{n}{Number of colors requested, must be between 1 and 20.}
#'   \item{palette}{the color palette to be used, can be 'pastel','plasma',
#'    or 'spectral', other palettes are forwarded to the hcl.colors function, default: 'pastel'.}
#'   \item{mode}{should the palette be 'softer' or 'darker', if not given uses the standard palette, default: NULL}
#'   \item{amount}{how much sfter or darker the palette should be, only used if mode is given, default:0.12}
#'   \item{\dots}{arguments delegated to the hcl.colors function}
#' }
#' \details{
#' This function generates a sequence of up to 20 pastel, blue/orange/magenta (plasma) - red green safe,
#' or soft spectral colors. Other palettes just use  the default hcl.colors function.
#' The spectral palette might be used to show high(red), 
#' medium(yellish, greenish) or low (bluish) values. The 'plasma' palette is
#' especially suitable for people with red/green blindness.
#' }
#' \value{A vector of n soft colors.}
#' \examples{
#' sbi$pastel(4)
#' par(mai=c(0.2,0.2,0.2,0.1))
#' plot(1:20, col=sbi$pastel(20), cex=3, pch=15)
#' barplot(rep(3,12), col=sbi$pastel(12,palette="spectral"))
#' pie(rep(1,6),col=sbi$pastel(6,palette="plasma"))
#' pie(rep(1,20),col=sbi$pastel(20,palette="plasma"))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/pastel.R
sbi$pastel <- function (n,palette="pastel",mode=NULL,amount=0.12,...) {
    adjust_scale <- function(cols, amount = 0.12,
                             mode = c("darker", "softer")) {
        mode <- match.arg(mode)
    
        if (!is.numeric(amount) || length(amount) != 1L ||
            amount < 0 || amount > 1) {
            stop("'amount' must be a single number from 0 to 1.")
        }

        rgb_vals <- grDevices::col2rgb(cols)

        # Blend toward black to darken, or white to soften
        target <- if (mode == "darker") c(0, 0, 0) else c(255, 255, 255)
        adjusted <- rgb_vals * (1 - amount) + target * amount
        
        grDevices::rgb(
                       adjusted[1, ], adjusted[2, ], adjusted[3, ],
                       maxColorValue = 255
                       )
    
    }
    if (n > 20 || n < 1) {
        stop("only between 1 and 20 colors can be given")
    }
    if (n < 11) {
        step= 20 %/% n
        idx=seq(1,20,by=step)
        
    } else {
        nstep = 20 %/% (20-n)
        idx=seq(1,20,by=nstep)
        idx=idx[1:(20-n)]
        idx=setdiff(1:20,idx)
        
    }

    if (palette=="pastel") {
        pcols <- c(
                 "#E0ADB6", "#DEB0AB", "#D8B29F", "#D0B79A", "#C7BB93",
                 "#BABC92", "#AEC298", "#A0C39E", "#93C6A8", "#8BC6B2",
                 "#87C6BD", "#88C5CA", "#91C2D1", "#9DC0D9", "#ACC0DC",
                 "#BCB7DD", "#C9B2DB", "#D3AED5", "#DAB0CD", "#E0ADD2"
                 )
        cols=pcols[idx][1:n]
    } else if (palette == "spectral") {
        pcols=c("#A71B4B", "#BF3745", "#D65033", "#E76A04", "#EF8710", "#F4A231", "#F8BB51",
               "#FBD172", "#FDE592", "#FEF7B0", "#EFFBB8", "#CAF2B0", "#A0E7AD", "#71D9AE",
               "#37C8B2", "#00B5B5", "#009FB6", "#0087B3", "#366BAC", "#584B9F")
        cols=pcols[idx][1:n]
    } else if (palette == "plasma") {
        pcols <- c(
                   "#37339C", "#4B31A4", "#6130AD", "#762DB5", "#8B2DB7",
                   "#9E37B7", "#AF43B5", "#BF4FB1", "#CC5DA8", "#D76B9A",
                   "#E17784", "#EB866F", "#F3965E", "#F9A853", "#FDB94A",
                   "#FECE4E", "#FAE256", "#F3FA48", "#F8FC54", "#FDFFB3"
                   )
        cols=pcols[idx][1:n]
    } else {
        cols=hcl.colors(n,palette,...)
    }
    if (!is.null(mode)) {
      cols=adjust_scale(cols,amount,mode)
    }
    return(cols)
}

sbi_pastel = sbi$pastel

#' FILE: sbi/man/sbi_qr_plot.Rd
#' \name{sbi$qr_plot}
#' \alias{sbi$qr_plot}
#' \alias{sbi_qr_plot}
#' \title{ Plot quantile regression models }
#' \description{
#'     This is a convenience method to plot quantile regression models and giving
#'     optional percentile intervals for a given range of predictions.
#'     The slope and the intercept for the different quantiles are returned as well if requested.
#' }
#' \usage{ sbi_qr_plot(x,data,quantiles=c(0.05,0.1,0.5,0.9,0.95),pred=NULL,plot=TRUE,...)} 
#' \arguments{
#'   \item{x}{
#'     formula for two numerical variables
#'   }
#'   \item{data}{
#'     data frame containing the variables for the formula
#'   }
#'   \item{quantiles}{
#'     the requested quantiles, default: c(0.05,0.1,0.5,0.9,0.95)
#'   }
#'   \item{pred}{
#'     vector for prediction values, default: NULL
#'   }
#'   \item{plot}{
#'     should the data being plotted, default: TRUE
#'   }
#'   \item{\ldots}{other arguments which will be forwarded to the plot function}
#' }
#' \value{returns list with intercept and coefficients if requested (invisible)}
#' \examples{
#' data(iris) 
#' if (requireNamespace("quantreg")) {
#'   sbi$qr_plot(Sepal.Width ~ Sepal.Length,data=iris[51:151,])
#'   sbi$qr_plot(Sepal.Width ~ Sepal.Length,data=iris[51:151,])
#'   res=sbi$qr_plot(Sepal.Width ~ Sepal.Length,data=iris[51:151,],pred=c(5,5.5,6,6.5,7,7.5,8))
#'   res$centiles
#'   res$coef
#' }
#' }
#' \seealso{
#'    \link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_lm_plot]{sbi$lm_plot}
#' }
#'

#' FILE: sbi/R/qr_plot.R
sbi$qr_plot <- function (x,data,quantiles=c(0.05,0.1,0.5,0.9,0.95),
                         pred=NULL,plot=TRUE,...) {
    if (!requireNamespace("quantreg")) {
        stop("Error: quantile regression needs package quantreg!")
    }
    seqn=quantiles
    if (!is.null(pred[1])) {
        df=data.frame(y=pred)
        for (i in seqn) {
            df=cbind(df,new=rep(0,nrow(df)))
            colnames(df)[ncol(df)]=paste("Perc",i,sep="_")
        }
    }
    multi_rqfit <- quantreg::rq(x, data = data, tau = seqn)
    colors <- c("#ffe6e6", "#cca6a6", "#993333", "#cca6a6", "#ffe6e6")
    ltys=c(3,2,1,2,3)
    if (plot) {
        plot(x, data = data, pch = 16, ...)
        #print(multi_rqfit$coefficients)
        for (j in 1:ncol(multi_rqfit$coefficients)) {
            abline(coef(multi_rqfit)[, j], col = colors[j],lty=ltys[j],lwd=2)
        }
    }
    if (!is.null(pred[1])) {
        i = 1
        for (p in pred) {
            for (j in 1:ncol(multi_rqfit$coefficients)) {
                val=coef(multi_rqfit)[1, j]+p*coef(multi_rqfit)[2, j]
                df[i,j+1]=val
            }
            i=i+1
        }
    }
    if (!is.null(pred)[1]) {
        invisible(list(coef=coef(multi_rqfit),centiles=df))
    } else {
        invisible(list(coef=coef(multi_rqfit)))
    }
}
sbi_qr_plot = sbi$qr_plot
#
#' FILE: sbi/man/sbi_pssim.Rd
#' \name{sbi$pssim}
#' \alias{sbi$pssim}
#' \alias{sbi_pssim}
#' \title{Pattern string similarities with providing user defined pattern matches}
#' \description{
#'   This function takes a vector of strings or numbers and allows the user
#'   to generate its own scoring system agains a set of given strings, or patterns.
#'   It can be used where normal distance or similarity measures do not work.
#' }
#' \usage{sbi_pssim(x,points)}
#' \arguments{
#'   \item{x}{a vector of numbers or strings}
#'   \item{points}{a list where the keys are the numerical values, given as strings, a
#'   and the values are vectors of strings which should return the numerical value of
#'   the key if the given strings are matched. The values should be defined in the order
#'   from low to high.}
#' }
#' \value{vector with numbers indicating the level of similarites given on the points list as keys.}
#' \examples{
#' points=list("3"="12345",
#'     "2"=c("54321","1234","4321"),
#'     "1"=c("123","321"),"NA"="-1")
#' vals=c(12345,1234, NA, 123, 45,-1,54321)
#' sbi$pssim(vals,points=points)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/pssim.R

sbi$pssim <- function (x, points) {
    stopifnot(is.list(points))
    if (length(x)>1) {
        return(unlist(lapply(x,function(x) { return(sbi$pssim(x,points=points)) })))
    }
    if (is.na(x)) { return(NA) }
    if (is.numeric(x)) {
        x=as.character(x)
    }
    for (n in names(points)) {
        if (any(x %in% points[[n]])) {
            if (n=="NA") return(NA)
            return(as.numeric(n))
        }
    }
    return(0);
}
sbi_pssim = sbi$pssim

#' FILE: sbi/man/sbi_randomize.Rd
#' \name{sbi$randomize}
#' \alias{sbi$randomize}
#' \alias{sbi_randomize}
#' \title{Randomize data frame or matrix columns}
#' \description{
#'   This function can be used to randomize the data within the same column.
#' }
#' \usage{ sbi_randomize(x) }
#' \arguments{
#'   \item{x}{
#'     either a matrix or data frame
#'   }
#' }
#' \value{depending on the input either a data frame or matrix with randomized values}
#' \examples{
#' data(iris)
#' round(cor(iris[,1:4]),2)
#' round(cor(sbi$randomize(iris[,1:4])),2)
#' }
#' \seealso{
#'    \link[sbi:sbi-class]{sbi-class} 
#' }
#'

#' FILE: sbi/R/randomize.R
sbi$randomize <- function (x) {
    for (i in 1:ncol(x)) {
        x[,i]=sample(x[,i])
    }
    return(x)
}
sbi_randomize = sbi$randomize

#' FILE: sbi/man/sbi_ref_score.Rd
#' \name{sbi$ref_score}
#' \alias{sbi$ref_score}
#' \alias{sbi_ref_score}
#' \title{ age corrected z-scores based on WHO references }
#' \description{
#'  Function to retrieve age corrected z-scores based on WHO references (height, weight, BMI, head circumference)
#'  and MUAC (Addo et. al. 2017).
#' }
#' \usage{ sbi_ref_score(x,age,sex,type) }
#' \arguments{
#'   \item{x}{
#'     the numerical value for height (cm) or weight (kg) or BMI or muac (mm) or head circumference (cm).
#'   }
#'   \item{age}{
#'     age in years, fractional numbers are possible 
#'   }
#'   \item{sex}{
#'     character string, either "M" for male/boy of "F" for female 
#'   }
#'   \item{type}{
#'     character string, either "height", "weight", "bmi", "head" or "muac".
#'   }
#' }
#' \details{
#' The WHO references are taken from the WHO website \url{https://www.who.int/tools/child-growth-standards/standards/} and 
#' the MUAC references from the paper of Ado et. al. 2017 \url{https://doi.org/10.3945/ajcn.116.142190}.
#' }
#' \value{vector z-scores values normalized for age for the given values}
#' \examples{
#' sbi$ref_score(100,age=4,sex="M",type="height")
#' sbi$ref_score(100,age=4,sex="F",type="height")
#' sbi$ref_score(c(25,26,33),c(18,21,4),c("M","M","F"),"muac")
#' head(sbi$ref_table(sex="F",type="height"))
#' # check for NA's
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_ref_table]{sbi$ref_table}.}

#' FILE: sbi/R/ref_score.R
sbi$ref_score <- function (x,age,sex,type) {
    this=sbi
    type=tolower(type)
    sex=tolower(sex)
    if (!type %in% c("height","weight","bmi","muac","head")) {
        stop("Unknown type, known types are 'height', 'weight', 'bmi', 'muac' or 'head'!")
    }
    res = c()
    tabs=list()
    for (s in c("boys","girls")) {
        tabs[[s]] = this$ref_table(s,type)
    }
    if (length(x)>1) {
        if (length(age)==1) {
            age=rep(age,length(x)) 
            sex=rep(sex,length(x))
        }
    }
    sex=gsub("fe?m?a?l?e?","girls",sex)
    sex=gsub("ma?l?e?","boys",sex)
    sex[!(sex %in% c("girls","boys"))]=NA
    for (i in 1:length(x)) {
        if (is.na(sex[i]) | is.na(age[i])) {
            res=c(res,NA)
            next
        }
        tab=tabs[[sex[i]]]
        idx0=which(tab$Age==age[i])
        if (length(idx0)==0) {
            idx1=which(tab$Age<age[i])
            idx1=idx1[length(idx1)]
            idx2=which(tab$Age>age[i])[1]
            if (!is.numeric(idx1) | !is.numeric(idx2)) {
                res=c(res,NA)
                next
            }
            r=(tab$Age[idx2]-age[i])/(tab$Age[idx2]-tab$Age[idx1])
            M=tab[idx1,'M']*r+tab[idx2,'M']*(1-r)
            if (type %in% c("weight","bmi","muac","head")) {
                L=tab[idx1,'L']*r+tab[idx2,'L']*(1-r)
                S=tab[idx1,'S']*r+tab[idx2,'S']*(1-r)
                z=(((x[i]/M)^L)-1)/(L*S)
                res=c(res,z)
            } else {
                SD=tab[idx1,'SD']*r+tab[idx2,'SD']*(1-r)
                z = (x[i]-M)/SD
                res=c(res,z)
            }
        } else {
            M=tab[idx0,'M']
            if (any(type %in% c("weight","bmi","muac","head"))) {
                L=tab[idx0,'L']
                S=tab[idx0,'S']
                z=(((x[i]/M)^L)-1)/(L*S)
                res=c(res,z)
            } else {
                SD=tab[idx0,'SD']
                z = (x[i]-M)/SD
                res=c(res,z)
            }
        }
    }
    return(res)
}
sbi_ref_score = sbi$ref_score

#' FILE: sbi/man/sbi_ref_table.Rd
#' \name{sbi$ref_table}
#' \alias{sbi$ref_table}
#' \alias{sbi_ref_table}
#' \title{ WHO and Addo reference tables for age normalized z-scores of height, weight, BMI, MUAC and head circumference }
#' \description{
#' Function to retrieve reference tables for getting z-scores normalized for age for 
#' height, weight, BMI, head circumference or MUAC.
#' }
#' \usage{ sbi_ref_table(sex,type) }
#' \arguments{
#'   \item{sex}{
#'     character string, either "M" for male/boy of "F" for female 
#'   }
#'   \item{type}{
#'     character string, either "height", "weight", "bmi", "muac" or "head"
#'   }
#' }
#' \details{
#' The WHO references are taken from the WHO website \url{https://www.who.int/tools/child-growth-standards/standards/} and 
#' the MUAC references from the paper of Ado et. al. 2017 \url{https://doi.org/10.3945/ajcn.116.142190}.
#' The value of M is the mean for this age, the value of L is related to the skewness of the distribution and S is the scaling
#' factor.
#' The z-value is calculated based on the following formula: z = ((y/M)^L - 1)/(L*S) where y is the actual value.
#' }
#' \value{data frame with the reference value}
#' \examples{
#' sbi$ref_table(sex="M",type="height")
#' head(sbi$ref_table(sex="F",type="height"))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_ref_score]{sbi$ref_score}.}

#' FILE: sbi/R/ref_table.R
sbi$ref_table <- function (sex,type) {
    type=tolower(type)
    if (sex %in% c("M","male","Male","boy")) {
        sex = "boys"
    } else if (sex %in% c("F","female","Female","girl")) {
        sex =  "girls"
    }
    tab=utils::read.table(base::file.path(base::system.file(package="sbi"),"references",
                                          paste(sex,"-",type,".tab",sep="")),sep="\t",header=TRUE)
    return(tab)
}
sbi_ref_table = sbi$ref_table

#' FILE: sbi/man/sbi_report_effsize.Rd
#' \name{sbi$report_effsize}
#' \alias{sbi$report_effsize}
#' \alias{sbi_report_effsize}
#' \title{Calculate the effect size for the given test and add significance information if requested}
#' \description{Report a given effect size and the p-value for embedding it into a plot for instance or a table.
#' }
#' \usage{sbi_report_effsize(x, digits=2, p.value=NULL,plot=FALSE, star = TRUE,type=NULL)}
#' \arguments{
#'   \item{x}{effect size value which will be rounded with the given digits}
#'   \item{p.value}{p-value for the given effect size, default: NULL}
#'   \item{digits}{the rounding digits for the effect size, default: 2}
#'   \item{plot}{should the string added to an existing plot, per default, on top on the right side, default: FALSE}
#'   \item{star}{should the star syntax for the p-value being used (TRUE) or a number (FALSE), default: TRUE}
#'   \item{type}{type of effect size, like 'w', 'd', 'eta^2' etc, default: NULL}
#' }
#' \value{Returns the effect size measure rounded and with optional indication of significance and optionally adds it to a plot.}
#' \examples{
#'  sbi$report_effsize(0.1234,p.value=0.19,star=FALSE,type="d")
#'  M <- as.table(rbind(c(762, 327, 468), c(484, 239, 477)))
#' dimnames(M) <- list(gender = c("F", "M"),
#'                 party = c("Democrat","Independent", "Republican"))
#' (Xsq <- chisq.test(M))  # Prints test summary
#' sbi$report_effsize(sbi$cohensW(M), p.value=Xsq$p.value,type="w")
#' ## using the plot for adding effect size
#' x <- margin.table(HairEyeColor, c(1, 2))
#' sbi$assoc(x)
#' sbi$report_effsize(sbi$cohensW(x),p.value=chisq.test(x)$p.value,type="w",plot=TRUE)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_report_pval]{sbi$report_pval}}
#' FILE: sbi/R/report_effsize.R
sbi$report_effsize <- function (x, digits=2, p.value=NULL,plot=FALSE, star = TRUE,type=NULL) {
    if (missing("p.value")) {
        res=round(x,digits)
    }
    if (missing("type")) {
        type=""
    } else {
        type=paste(type,"=",sep="")
    }
    if (star) {
        pval=sbi$report_pval(p.value,star=TRUE)
        res=paste(round(x,digits),pval,sep="")
    } else {
        pval=sbi$report_pval(p.value,star=FALSE)
        res=paste(round(x,digits),", ",pval,sep="")
    } 
    if (plot) {
        mtext(side=3,adj=1,paste(type,res,sep=""))
    } else {
        return(paste(type,res,sep=""))
    }
}

sbi_report_effsize = sbi$report_effsize

#' FILE: sbi/man/report_pval.Rd
#' \name{sbi$report_pval}
#' \alias{sbi$report_pval}
#' \alias{sbi_report_pval}
#' \title{Report P-value with Significance stars}
#' \description{Convert p-value into a string with significance stars.}
#' \usage{sbi_report_pval(p, star=TRUE)}
#' \arguments{
#'   \item{p}{numeric; p-value.}
#'   \item{star}{logical; should stars be shown for significance levels, default: TRUE.}
#' }
#' \details{
#' The function converts p-values into strings, and if \code{star = TRUE}, adds stars to indicate significance levels.
#' }
#' \value{A character string with the p-value and optional significance stars.}
#' \examples{
#' sbi$report_pval(0.03)
#' sbi$report_pval(0.0001)
#' sbi$report_pval(0.3)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/report_pval.R
sbi$report_pval <- function (p, star=TRUE) {
  if (star) {
    if (p < 0.001) {
      return("***")
    } else if (p < 0.01) {
      return("**")
    } else if (p < 0.05) {
      return("*")
    } else if (p < 0.1) {
      return("'")
    } else {
      return("(ns)")
    }
  } else {
    if (p < 0.001) {
      return("p<.001")
    } else if (p < 0.01) {
      return("p<.01")
    } else if (p < 0.05) {
      return("p<.05")
    } else if (p < 0.10) {
      return("p<.1")
    } else {
      return(sprintf("p=%.2f", p))
    }
  }
}

sbi_report_pval = sbi$report_pval

#' FILE: sbi/man/sbi_sd_pooled.Rd
#' \name{sbi$sd_pooled}
#' \alias{sbi$sd_pooled}
#' \alias{sbi_sd_pooled}
#' \title{Pooled standard deviation from to numerical vectors}
#' \description{The pooled standard deviation is the weighted average of 
#'  the standard deviation of two or more groups }
#' \usage{sbi_sd_pooled(x,y)}
#' \arguments{
#'   \item{x}{numerical vector}
#'   \item{y}{either a numerical vector, or a factor vector containing
#'   the classes for x, vectors x and y must have the same length}
#' }
#' \value{The angle converted to degrees.}
#' \examples{
#' rn1=rnorm(20,mean=12,sd=1)
#' rn2=rnorm(100,mean=14,sd=3)
#' sbi$sd_pooled(rn1,rn2)
#' sbi$cohensD(rn1,rn2)
#' # CI of cohens D 
#' ci = as.numeric(t.test(rn1,rn2)$conf.int)
#' ci
#' ci/sbi$sd_pooled(rn1,rn2)
#' # more than one mean
#' data(airquality)
#' with(airquality,sbi$sd_pooled(Ozone,as.factor(Month)))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package},\link[sbi:sbi_cohensD]{sbi$cohensD}}

#' FILE: sbi/R/sd_pooled.R
sbi$sd_pooled <- function(x, y) {
    if (is.numeric(y)) {
        x=x[!is.na(x)] 
        y=y[!is.na(y)]
        sq.devs <- (c(x - mean(x), y - mean(y)))^2
        n <- length(sq.devs)
        return(sqrt(sum(sq.devs)/(n - 2)))
    } else {
        if (length(x) != length(y)) {
            stop("Error: Given vectors x and y must have the same length!")
        }
        idx = which(!is.na(x) & !is.na(y))
        x=x[idx]
        y=y[idx]
        gstats = tapply(x, y, function(g) c(n = length(g), sd = sd(g)))
        n = sapply(gstats, function(g) g["n"])
        s = sapply(gstats, function(g) g["sd"])
        psd = sqrt(sum((n - 1) * s^2) / sum(n - 1))
        return(psd)
    }
}

sbi_sd_pooled = sbi$sd_pooled

#' FILE: sbi/man/sbi_sdata.Rd
#' \name{sbi$sdata}
#' \alias{sbi$sdata}
#' \alias{sbi_sdata}
#' \title{Retrieve small data sets}
#' \description{Retrieve small data sets for analysis.}
#' \usage{sbi_sdata(name)}
#' \arguments{
#'   \item{name}{The name of the data set. Currently supported: 'c20' (relation between
#'     unsaturated fatty acids and insulin sensitivity) and 'azt' (treatment data for HIV patients).
#'   }
#' }
#' \details{
#' The following data sets are supported:
#' \describe{
#'   \item{\code{c20}}{Data set illustrating the relationship between unsaturated fatty acids and insulin sensitivity (Borkman et al., 1993).}
#'   \item{\code{azt}}{Treatment data for HIV patients comparing AZT against placebo (Cooper et al., 1993).}
#'   \item{\code{decathlon}}{Data from the 1988 olympics decathlon, distance results (100m, 110m hurdles, 400m and 1500m) are given in km/hour not in seconds}
#'   \item{\code{conscripts}}{Data for German conscripts and some socioeconomic data for Germany like GINI, BIP and infant mortality from 1885 to 1995}
#' }
#' }
#' \references{
#'   \itemize{
#'     \item Borkman, M., et al. (1993). The relation between insulin sensitivity and the fatty-acid composition of skeletal-muscle phospholipids. \emph{New England Journal of Medicine}, 328(4), 238-244.
#'     \item Cooper, D. A., et al. (1993). Zidovudine in persons with asymptomatic HIV infection and CD4+ cell counts greater than 400 per cubic millimeter. \emph{New England Journal of Medicine}, 329(5), 297-303.
#'   }
#' }
#' \value{A data frame or contingency table for the selected data set.}
#' \examples{%options: fig.width=4,fig.height=4
#' c20 <- sbi$sdata(name = "c20")
#' head(c20)
#' cor(c20[, 1], c20[, 2])
#' sbi$lm_plot(c20[, 1], c20[, 2], ylim = c(0, 600), xlim = c(17, 25))
#' azt <- sbi$sdata(name = "azt")
#' azt
#' dec <- sbi$sdata(name = "decathlon")
#' dim(dec)
#' head(dec)
#' cons <- sbi$sdata(name="conscripts")
#' plot(cons$height~cons$year,col=cons$segment+1,pch=19)
#' for (i in 1:max(cons$segment,na.rm=TRUE)) {
#'   idx=which(cons$segment==i)
#'   points(cons$height[idx] ~ cons$year[idx],col=cons$segment[idx]+1,type="l")
#'  }
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/sdata.R
sbi$sdata <- function (name="c20") {
  if (name == "c20") {
    c20.22=c(17.9, 18.3, 18.3, 18.4, 18.4, 20.2, 20.3, 21.8, 21.9, 22.1, 23.1, 24.2, 24.4)
    ins.sens=c(250, 220, 145, 115, 230, 200, 330, 400, 370, 260, 270, 530, 375)
    data = data.frame(c20.22 = c20.22, ins.sens = ins.sens)
    return(data)
  } else if (name == "azt") {
    aids.azt = as.table(matrix(c(76, 399, 129, 332), byrow = TRUE, ncol = 2))
    rownames(aids.azt) = c("AZT", "Placebo")
    colnames(aids.azt) = c("DiseaseProgress", "NoDiseaseProgress")
    dimnames(aids.azt) = list("Treatment" = dimnames(aids.azt)[[1]], "Progress" = dimnames(aids.azt)[[2]])
    return(aids.azt)
  } else if (name == "decathlon") {
      file_path <- system.file("files", "decathlon.tab", package = "sbi") 
      data=read.table(file_path,sep="\t",header=TRUE)
      return(data)
  } else if (name == "conscripts") {
      file_path <- system.file("files", "conscripts.tab", package = "sbi") 
      data=read.table(file_path,sep="\t",header=TRUE)
      options(warn=-1)
      data$segment=as.numeric(data$segment)
      options(warn=0)
      return(data)
  } else {
    stop("Error: Currently only 'c20', 'azt', 'decathlon' and 'conscripts' datasets are supported!")
  }
}
sbi_sdata = sbi$sdata

#' FILE: sbi/man/sem.Rd
#' \name{sbi$sem}
#' \alias{sbi$sem}
#' \alias{sbi_sem}
#' \title{Calculate the Standard Error of the Mean for a numerical Vector}
#' \description{
#'   The function calculates the standard error of the mean which shows how close
#'    we are to the population mean.
#'    The formula of the SEM is: sd/sqrt(n).
#' }
#' \usage{sbi_sem(x, na.rm=FALSE)}
#' \arguments{
#'   \item{x}{numeric vector}
#'   \item{na.rm}{remove missing values, default: FALSE}
#' }
#' \value{computed standard error of the mean}
#' \examples{
#' sem=sbi$sem
#' sem(rnorm(50,mean=10,sd=3))
#' sem(rnorm(1000,mean=10,sd=3))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/sem.R

sbi$sem <- function(x,na.rm=FALSE) {
    sd(x,na.rm=na.rm)/sqrt(length(x[!is.na(x)])) 
}

sbi_sem = sbi$sem

#' FILE: sbi/man/sbi_series_trend.Rd
#' \name{sbi$series_trend}
#' \alias{sbi$series_trend}
#' \alias{sbi_series_trend}
#' \title{Calculate the trend for a specific series of data}
#' \description{
#'   The function calculates the overal trend for a series of data points.
#' }
#' \usage{sbi_series_trend(x,method="spearman",alpha=0.1, n=5)}
#' \arguments{
#'   \item{x}{numeric vector}
#'   \item{method}{method to calculate the trend, either "spearman", "Pearson" or "mean", default: "spearman"}
#'   \item{alpha}{p-value threshold to declare a trend as positive or negative, if above trend will be zero, default: 0.1}
#'   \item{n}{if methods is mean, how many of the first and last values, will be used for the wilcox.test, in case of 3 all values of the beginning must be either above or below the last three valuses to declare a trend, default: 5}
#' }
#' \value{numeric value indicating trend direction: 1 for upward, -1 for downward, 0 for no trend}
#' \examples{
#' sbi$series_trend(c(1,2,3,4,6,5,7,8,9,10),method='mean')
#' sbi$series_trend(rnorm(100))
#' sbi$series_trend(sort(rnorm(100)+rnorm(100)))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/series_trend.R

sbi$series_trend <- function(x,method="spearman",alpha=0.1,n=5) { 
    if (method == "mean") {
       vals=x[!is.na(x)]
       dy=mean(vals[(length(vals)-n):(length(vals))])-mean(vals[1:n])
       tt=wilcox.test(vals[(length(vals)-n):length(vals)],vals[1:n])
       if (tt$p.value >= alpha) {
           return(0)
       } else {
          return(1 * (sign(dy)))
       }
    } else if (method %in% c('spearman','pearson')) {
         i <- seq_along(x)          
         options(warn=-1)
         ct <- cor.test(i, x, method = method)  
         options(warn=0)
         # >0 upward, <0 downward
         if (ct$p.value > alpha) {
            return(0)
         } else {
            return(1 * sign(ct$estimate))
         }   
    }  else {
        stop(sprintf("Error: Unknown method '%s'! Known methods are 'pearson', 'spearman' and 'mean'!",method))
    }
}

sbi_series_trend = sbi$series_trend

#' FILE: sbi/man/sbi_shape.Rd
#' \name{sbi$shape}
#' \title{Create Polygon shapes centered at given x and y Coordinates}
#' \alias{sbi$shape}
#' \alias{sbi_shape}
#' \description{Function which returns random polygon shapes.}
#' \usage{sbi_shape(x=0,y=0,width=1,height=1,type="circle", 
#'                  seed=17, dir="left", arrow=FALSE, ...)}
#' \arguments{
#'   \item{x}{horizontal center of shape, default: 0}
#'   \item{y}{vertical center of shape, default: 0}
#'   \item{width}{the shape width, default: 1}
#'   \item{height}{the shape height, default: 1}
#'   \item{type}{the shape type, either 'circle', 'diamond', 'doc',
#'         'fstart','fnext','fend','hexagon', 'octagon' or 'rand', default: 'circle'}
#'   \item{seed}{set a seed for a random polygon, default: 17}
#'   \item{dir}{for some shapes such as pentagon a direction, default: 'left'}
#'   \item{arrow}{for some shapes such as pentagon or hexagon a boolean to change to a more arrow like style, default: FALSE}
#'   \item{...}{arguments forwarded to the function data.spline}
#' }
#' \value{polygon as list of x and y coordinates}
#' \examples{ %options: fig.width=9,fig.height=9
#' par(mfrow=c(2,2),mai=rep(0.5,4))
#' plot(1,xlim=c(-1,1.5),ylim=c(-1,1.5),axes=TRUE,xlab="",ylab="",type="n")
#' grid()
#' polygon(sbi$shape(-0.5,-0.5,type="circle",width=0.3,height=0.3),col="skyblue")
#' polygon(sbi$shape(0,-0.5,type="rand",width=0.3,height=0.3),col="skyblue")
#' polygon(sbi$shape(0.5,-0.5,type="rand",width=0.3,height=0.3,seed=19),col="salmon")
#' polygon(sbi$shape(-0.5,0,type="circle",width=0.4,height=0.2),col="cornsilk")
#' polygon(sbi$shape(0,0,type="rect",width=0.3,height=0.2),col="cornsilk")
#' polygon(sbi$shape(0.5,0,type="rect",width=0.2,height=0.2),col="cornsilk")
#' polygon(sbi$shape(-0.5,0.5,type="hexagon",width=0.4,height=0.2),col="cornsilk")
#' polygon(sbi$shape(0,0.5,type="diamond",width=0.4,height=0.2),col="bisque")
#' polygon(sbi$shape(0.5,0.5,type="octagon",width=0.4,height=0.2),col="bisque")
#' polygon(sbi$shape(-0.5,1,type="pentagon",width=0.4,height=0.2),col="bisque")
#' polygon(sbi$shape(0,1,type="pentagon",width=0.4,height=0.2,dir="right"),col="bisque")
#' polygon(sbi$shape(0.5,1,type="pentagon",width=0.4,height=0.2,dir="right",arrow=TRUE),col="bisque")
#' polygon(sbi$shape(1,1,type="hexagon",width=0.4,height=0.2,dir="right",arrow=TRUE),col="cornsilk")
#' polygon(sbi$shape(1,0.5,type="hexagon",width=0.4,height=0.2,arrow=TRUE),col="cornsilk")
#' polygon(sbi$shape(1,0,type="doc",width=0.2,height=0.3),col="cornsilk")
#' polygon(sbi$shape(1,-0.5,type="cylinder",width=0.4,height=0.2),col="cornsilk")
#' plot(1,xlim=c(-1,1),ylim=c(-1,1),axes=FALSE,xlab="",ylab="",type="n")
#' for (i in 1:20) {
#'    col=colors()[sample(2:50,1)]
#'    x=runif(1,min=-0.8,max=0.8)
#'    y=runif(1,min=-0.8,max=0.8)
#'    polygon(sbi$shape(x,y,type="rand",width=0.25,height=0.25,
#'       seed=20+i),col=col,border=col)
#'    text(x,y,20+i,col="white")
#' }
#' # chessboard
#' par(mai=rep(0.2,4))
#' plot(1,xlim=c(-0.5,9.5),ylim=c(-0.5,9.5),axes=FALSE,xlab="",ylab="",type="n")
#' cols=c(rep(c("burlywood3","bisque"),4),rep(c("bisque","burlywood3"),4))
#' c=0
#' polygon(sbi$shape(4.5,4.5,type="rect",width=10,height=10),col="burlywood3")
#' polygon(sbi$shape(4.5,4.5,type="rect",width=9.8,height=9.8),col="bisque2",border="burlywood3",lwd=4)
#' for (col in 1:8) {
#'    for (row in 1:8) {
#'       c=c+1
#'       polygon(sbi$shape(col,row,type="rect",width=1,height=1),col=cols[c])
#'       if (c==16) { c = 0 }
#'    }
#' }
#' text(1:8,rep(0,8),LETTERS[1:8],cex=1.5)
#' text(rep(0,8),1:8,1:8,cex=1.5)
#' text(1:8,1,c("\u2656","\u2658","\u2657","\u2655",
#'              "\u2654","\u2657","\u2658","\u2656"),cex=3)
#' text(1:8,2,rep("\u2659",8),cex=3)
#' text(1:8,7,rep("\u265F",8),cex=3)
#' text(1:8,8,c("\u265C","\u265E","\u265D","\u265B",
#'              "\u265A","\u265D","\u265E","\u265C"),cex=3)
#' # Go board
#' plot(1,xlim=c(0,20),ylim=c(0,20),axes=FALSE,xlab="",ylab="",type="n")
#' polygon(sbi$shape(10,10,type="rect",width=20.5,height=20.5),col="burlywood3")
#' polygon(sbi$shape(10,10,type="rect",width=19.5,height=19.5),col="bisque2",border="burlywood3",lwd=4)
#' # grid
#' res=lapply(1:19, function (x) lines(c(x,x),c(1,19),lwd=1))
#' res=lapply(1:19, function (x) lines(c(1,19),c(x,x),lwd=1))
#' # markers
#' for (i in c(5,10,15)) {
#'     for (j in c(5,10,15)) {
#'        polygon(sbi$shape(i,j,type="circle",width=0.3,height=0.3),col="black")
#'     }
#' }
#' # some stones
#' set = function(x,y,col="black") {
#'     w=0.9
#'     if (col=="white") {
#'        w=0.95
#'     }
#'     polygon(sbi$shape(x,y,type="circle",width=w,height=w),col=col,border="grey20")
#' }
#' set(3,4,"black")
#' set(5,3,"white")
#' set(16,3,"black")
#' set(16,15,"white")
#' set(4,16,"black")
#' text(3,14,"X",cex=2) # set suggestion
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}

#' FILE: sbi/R/shape.R

sbi$shape <- function (x=0,y=0,width=1,height=1,type="circle",
                       seed=17,dir="left", arrow=FALSE,...) {
    circle = function(x,y, radius=1,length=100) {
        theta = seq(0, 2 * pi, length = 100) 
        return(list(x=radius*cos(theta)+x,
                    y=radius*sin(theta)+y))
    }
    # https://gis.stackexchange.com/questions/24827/smoothing-polygons-in-contour-map/24929#24929
    randPoly = function(n=6,seed=17) {
        set.seed(seed)
        n.vertices <- 10
        theta <- (runif(n.vertices) + 1:n.vertices - 1) * 2 * pi / n.vertices
        r <- rgamma(n.vertices, shape=3)
        xy <- cbind(cos(theta) * r, sin(theta) * r)
        xy=spline.poly(xy)
        return(list(x=xy[,1],y=xy[,2]))
    }
    # Splining a polygon.
    #
    #   The rows of 'xy' give coordinates of the boundary vertices, in order.
    #   'vertices' is the number of spline vertices to create.
    #              (Not all are used: some are clipped from the ends.)
    #   'k' is the number of points to wrap around the ends to obtain
    #       a smooth periodic spline.
    #
    #   Returns an array of points. 
    # 
    spline.poly = function(xy, vertices=100, k=3, ...) {
        # Assert: xy is an n by 2 matrix with n >= k.
        
        # Wrap k vertices around each end.
        n <- dim(xy)[1]
        if (k >= 1) {
            data <- rbind(xy[(n-k+1):n,], xy, xy[1:k, ])
        } else {
            data <- xy
        }
        
        # Spline the x and y coordinates.
        data.spline <- spline(1:(n+2*k), data[,1], n=vertices, ...)
        x <- data.spline$x
        x1 <- data.spline$y
        x2 <- spline(1:(n+2*k), data[,2], n=vertices, ...)$y
        # Retain only the middle part.
        cbind(x1, x2)[k < x & x <= n+k, ]
    }
    center = function(poly) {
        poly$x=poly$x-mean(range(poly$x))
        poly$x=poly$x/diff(range(poly$x))
        poly$y=poly$y-mean(range(poly$y))
        poly$y=poly$y/diff(range(poly$y))
        return(poly)
    }
    if (substr(type,1,4) == "circ") {
        poly=circle(0,0,radius=1)
    } else if (substr(type,1,4) == "elli") {
        poly=circle(0,0,radius=1)
        poly$x=poly$x*1.2
        poly$y=poly$y*0.8
    } else if (substr(type,1,3) == "cyl") {
        poly=circle(0,0,radius=1)
        poly$x=poly$x*1.2
        poly$y=poly$y*0.8
        xy=poly
        poly$y=poly$y+(height/2)
        xy$y=xy$y-(height/2)
        poly$x=c(poly$x,xy$x)
        poly$y=c(poly$y,xy$y)
    } else if (type == "rand") {
        poly=randPoly(seed=seed) 
    } else if (type %in% c("rect","rectangle")) {
        poly=list(x=c(-0.5,0.5,0.5,-0.5),
                  y=c(-0.5,-0.5,0.5,0.5))
    } else if (type == "diamond") {
        poly=list(x=c(-0.5,  0,   0.5,0  ),
                  y=c( 0  , -0.5, 0.0,0.5))
    } else if (type == "doc") {
        poly=list(x=c(-0.5,0.3,0.5,0.3,0.3,0.5,0.5,-0.5,-0.5),
                  y=c(0.5,0.5,0.2,0.2,0.5,0.2,-0.5,-0.5,-0.5))
        #poly=list(x=c(-0.5,0.5,0.5,0.3,-0.5),
        #          y=c(-0.5,-0.5,0.3,0.5,0.5))

    } else if (type == "hexagon") {
        poly=list(x=c(-0.5,-0.3,+0.3,+0.5,+0.3,-0.3),
                  y=c(+0.0,-0.5,-0.5,+0.0,+0.5,+0.5))
        if (arrow) {
            poly$x[1]=-0.1 #-0.05
        }
        if (dir == "right") {
            poly$x=poly$x*-1
        }
            
    } else if (type == "octagon") {
        poly=list(x=c(-0.5,-0.5,-0.3,0.3,0.5,0.5,0.3,-0.3),
                  y=c(0.25,-0.25,-0.5,-0.5,-0.25,+0.25,0.5,0.5))
    } else if (type == "pentagon") {
        poly=list(x=c(-0.5,-0.3,0.5,0.5,-0.3),
                  y=c(0,0.5,0.5,-0.5,-0.5))
        if (arrow) {
            poly$y[3]=0.3
            poly$y[4]=-0.3
        }
        if (dir == "right") {
            poly$x=poly$x*-1
        }
    } else if (type %in% c("fstart","fnext","fend")) {
        poly = list(x=c(-0.5,0.3,0.5,0.3,-0.5,-0.3),
                    y=c(0.25,0.25,0,-0.25,-0.25,0))
        if (type=="fstart") {
            poly$x=poly$x[1:5]
            poly$y=poly$y[1:5]
            
        }
        if (type=="fend") {
            poly$x[2]=poly$x[4]=0.5
        }
                    
    } else {
        stop(paste("Error: Unknown type '",type,"'!",sep=""))
    }
    poly=center(poly)
    poly$x=poly$x*width+x
    poly$y=poly$y*height+y
    return(poly)
}

sbi_shape = sbi$shape

#' FILE: sbi/man/sbi_skewness.Rd
#' \name{sbi$skewness}
#' \alias{sbi$skewness}
#' \alias{sbi_skewness}
#' \title{third central moment of a distribution}
#' \description{
#'   Calculate the third central moment of a distribution. Values higher than zero
#'   indicate right-tailed distributions, values of lower than zero mean 
#'   left-tailed distributions. Values around zero mean normal value
#'   like distribution. 
#' }
#' \usage{sbi_skewness(x, na.rm=FALSE)}
#' \arguments{
#'   \item{x}{vector with positive numerical values}
#'   \item{na.rm}{should NA's be removed, default: FALSE}
#' }
#' \value{numerical value for the skewness of the vector}
#' \examples{
#' sbi$skewness(1:100)          # very uniform, 0
#' sbi$skewness(rnorm(100))     # normal, close to 0
#' # now with right tail
#' sbi$skewness(c(rnorm(100,mean=20),rnorm(30,mean=23,sd=2)))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_kurtosis]{sbi$kurtosis}}
#' FILE: sbi/R/skewness.R
sbi$skewness <- function (x,na.rm=FALSE) {
    if (na.rm) {
        x=x[!is.na(x)]
    } else {
        if (any(is.na(x))) {
            return(NA)
        }
    }
    g=(sum((x-mean(x,na.rm=na.rm))^3)/
       length(x))/(sd(x)^3)
    return(g)
}

sbi_skewness <- sbi$skewness

#' FILE: sbi/man/sbi_shell.Rd
#' \name{sbi$shell}
#' \alias{sbi$shell}
#' \alias{sbi_shell}
#' \title{executes a given shell script in text format (Unix only)}
#' \description{
#'   This function can be used to execute shell script text and embed the output in the
#'   current document.
#' }
#' \usage{sbi_shell(script,filename="shell-script.sh")}
#' \arguments{
#'   \item{script}{text of a shell script}
#'   \item{filename}{the script filename, default: "shell-script.sh"}
#' }
#' \value{The script output printed to stdout}
#' \details{
#'  Typical application examples of this function are the embedding of diagram
#'  code or database output if tools like sqlite3, GraphViz dot, PlantUML or fossil
#'  are installed locally. In contrast to the 'sbi$kroki' function in this case no 
#'  internet connection is required. This code is tested on Unix systems like Linux
#'  and MacOS only. Windows with Unix like shells Msys2 or Cygwin might work as well
#'  but are untested.
#' }
#' \examples{ %options eval=FALSE
#' \dontrun{
#' ### The resulting png file can be embedded using standard Markdown syntax
#' sbi$shell("#!/usr/bin/env -S dot -Tpng -odot.png
#' digraph G {
#' rankdir=LR;
#'   node[style=filled,fillcolor=skyblue];
#'   a -> b [arrowhead=none];
#'   b -> c [arrowhead=none];
#'   c -> d [arrowhead=none];
#'   a [shape=rpromoter,label=\"UAS\",fillcolor=salmon];
#'   b [shape=rectangle,label=\"LacI\"];
#'   c [shape=rpromoter,label=\"UAS\",fillcolor=salmon];
#'   d [shape=rectangle,label=\"Reporter\"];
#'   }
#'  ")
#'  }
#' } %## 
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_kroki]{sbi$kroki}.}
#' FILE: sbi/R/shell.R
sbi$shell <- function (script,filename="shell-script.sh") {
    fout = file(filename,'w')
    cat(script,"\n",file=fout)
    close(fout)
    system(sprintf("chmod 755 %s",filename))
    res=system(sprintf("./%s\n",filename))
    return(res)
}
sbi_shell <- sbi$shell

#' FILE: sbi/man/sbi_smartbind.Rd
#' \name{sbi$smartbind}
#' \alias{sbi$smartbind}
#' \alias{sbi_smartbind}
#' \title{Bind two Data frames by matching Column names}
#' \description{Bind two data frames by matching column names, filling in missing columns with NAs.}
#' \usage{sbi_smartbind(x, y)}
#' \arguments{
#'   \item{x}{A data frame or matrix.}
#'   \item{y}{A data frame or matrix.}
#' }
#' \details{
#' This function takes two data frames (or matrices) and combines them, ensuring that columns are matched by name. Columns that don't exist in one data frame are filled with \code{NA}.
#' }
#' \value{A data frame or matrix with combined rows of \code{x} and \code{y}.}
#' \examples{
#' df1 <- data.frame(a = 1:3, b = 4:6)
#' df2 <- data.frame(b = 7:9, c = 10:12)
#' sbi$smartbind(df1, df2)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/smartbind.R
sbi$smartbind <- function (x, y) {
  nxcols <- setdiff(colnames(y), colnames(x))
  nycols <- setdiff(colnames(x), colnames(y))
  for (c in nxcols) {
    x <- cbind(x, temp = rep(NA, nrow(x)))
    colnames(x)[ncol(x)] <- c
  }
  for (c in nycols) {
    y <- cbind(y, ncol = rep(NA, nrow(y)))
    colnames(y)[ncol(y)] <- c
  }
  y <- y[, colnames(x)]
  x <- rbind(x, y)
  return(x)
}
sbi_smartbind <- sbi$smartbind

#' FILE: sbi/man/sbi_textplot.Rd
#' \name{sbi$textplot}
#' \alias{sbi$textplot}
#' \alias{sbi_textplot}
#' \title{Display a Data frame or a Matrix in a Plot}
#' \description{Write the data for a data frame or matrix into a plot.}
#' \usage{sbi_textplot(x, cex=1, caption=NULL, ...)}
#' \arguments{
#'   \item{x}{A data frame or matrix.}
#'   \item{cex}{Character expansion factor for text size, default: \code{1}.}
#'   \item{caption}{An optional caption to display below the table, default: \code{NULL}.}
#'   \item{...}{Other arguments passed to the \code{plot} function.}
#' }
#' \details{
#' This function can be used as a workaround to display data for small data frames or matrices within a plot.
#' }
#' \value{NULL}
#' \examples{
#' par(mai=rep(0.1,4))
#' sbi$textplot(head(swiss), caption="Table 1: Swiss data first six lines",cex=2)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/textplot.R

sbi$textplot <- function (x, cex = 1, caption = NULL, ...) {
  xlim <- c(-0.5, ncol(x) + 0.5)
  ylim <- c(0, nrow(x) + 1.4)
  if (!is.null(caption)) {
    ylim[1] <- -1
  }
  plot(1, type = "n", xlim = xlim, ylim = ylim, axes = FALSE, xlab = "", ylab = "", ...)
  if (!is.null(caption)) {
    text(mean(xlim), -0.6, caption, cex = cex * 1.2)
  }
  abline(h = nrow(x) + 1.5, lwd = 2)
  abline(h = nrow(x) + 0.6, lwd = 2)
  abline(h = 0.3, lwd = 2)
  for (i in 1:nrow(x)) {
    text(-0.5, nrow(x) + 1 - i, rownames(x)[i], cex = cex, adj = 0)
    for (j in 1:ncol(x)) {
      if (i == 1) {
        text(j, nrow(x) + 1, colnames(x)[j], cex = cex)
      }
      text(j, nrow(x) + 1 - i, x[i, j], cex = cex)
    }
  }
}
sbi_textplot <- sbi$textplot

#' FILE: sbi/man/sbi_transform.Rd
#' \name{sbi$transform}
#' \alias{sbi$transform}
#' \alias{sbi_transform}
#' \title{Transform numerical data towards a normal distribution}
#' \description{Implements a few methods to transform data to a more normal distribution.}
#' \usage{sbi_transform(x, method="slog",lambda=NULL,from=-3,to=3)}
#' \arguments{
#'   \item{x}{A numerical vector.}
#'   \item{method}{Method to be used for transformation, can be either 'slog' - Signed Log Transform, 'yj' - 'Yeo-Johnson', default: 'slog'.}
#'   \item{lambda}{Given lambda for transformation, if not given the optimal lambda is selected within the given range and returned, default: \code{NULL}.}
#'   \item{from}{lowest Lambda value to start searching, default: -3}
#'   \item{to}{highest lambda value to stop searching for optimal value, default: 3}
#' }
#' \details{
#' This function can be used to normalize the given vector, matrix or data frame.
#' In case of Yeo-Johnson transformation a Lambda value must be provided or 
#' as many lambda values as there are columns. If lambda is null, the method just returns
#' optimal lambda values for every given column or vector. They can be then used to run the
#' method again and perform the actual normalization.
#' }
#' \value{normalized values for the given vector}
#' \examples{
#' data(iris)
#' shapiro.test(iris[,1])
#' shapiro.test(sbi$transform(iris[,1],method="slog"))
#' lambda=sbi$transform(iris[,1],method="yj")
#' lambda
#' tr=sbi$transform(iris[,1],method="yj",lambda=lambda)
#' shapiro.test(tr)
#' slog.iris=sbi$transform(iris[,1:4],method="slog")
#' head(slog.iris)
#' yj.iris=sbi$transform(iris[,1:4],method="yj",
#'   lambda=sbi$transform(iris[,1:4],method="yj"))
#' head(yj.iris)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package},
#' \link[sbi:sbi_untransform]{sbi$untransform}}
#' FILE: sbi/R/transform.R

sbi$transform <- function (x, method = 'slog', lambda=NULL, from=-3,to=3) {
    yj <- function(y, lambda) {
        # Piecewise implementation based on Source [2]
        yt <- numeric(length(y))
        
        # Case 1: y >= 0 and lambda != 0
        idx1 <- y >= 0 & lambda != 0
        yt[idx1] <- ((y[idx1] + 1)^lambda - 1) / lambda
        
        # Case 2: y >= 0 and lambda == 0
        idx2 <- y >= 0 & lambda == 0
        yt[idx2] <- log(y[idx2] + 1)
        
        # Case 3: y < 0 and lambda != 2
        idx3 <- y < 0 & lambda != 2
        yt[idx3] <- -(((-y[idx3] + 1)^(2 - lambda) - 1) / (2 - lambda))
        
        # Case 4: y < 0 and lambda == 2
        idx4 <- y < 0 & lambda == 2
        yt[idx4] <- -log(-y[idx4] + 1)
        
        return(yt)
    }
    best_lambda <- function(y) {
        # Initial search range and steps [4]
        current_best <- 0
        search_range <- 4
        for (step in c(1, 0.1, 0.01)) {
            lambdas <- seq(current_best - search_range, current_best + search_range, by = step)
            w_stats <- sapply(lambdas, function(l) {
                              transformed <- yj(y, l)
                              # Shapiro-Wilk requires at least 3 values and < 5000
                              shapiro.test(transformed)$statistic
                          })
                current_best <- lambdas[which.max(w_stats)]
                search_range <- step # Narrow search for next iteration
       }
       return(current_best)
    }

    if (method == 'yj') {
        if (is.null(lambda)) {
            if (is.matrix(x) | is.data.frame(x)) {
                lambdas=c()
                for (i in 1:ncol(x)) {
                    lambdas=c(lambdas,best_lambda(x[,i]))
                }
                return(lambdas)
            } else {
                return(best_lambda(x))
            }
        } else {
            if (is.matrix(x) | is.data.frame(x)) {
                if (length(lambda) == 1) {
                    lambda=rep(lambda,ncol(x))
                }
                if (length(lambda) != ncol(x)) {
                    stop("Error: For Yeo-Johnson transformation either one lambda value or a value for every column must be given!")
                }
                for (i in 1:ncol(x)) {
                    x[,i]=yj(x[,i],lambda[i])
                }
            } else {
                x=yj(x,lambda)
            }
            return(x)
        }
    } else if (method == 'slog') {
        result = sign(x)*log(abs(x)+1)
        return(result)
        #return(list(x=result,lambda=NULL,method=method,W=shapiro.test(result)$statistic))
    }

}
sbi_transform <- sbi$transform


#' FILE: sbi/man/sbi_untransform.Rd
#' \name{sbi$untransform}
#' \alias{sbi$untransform}
#' \alias{sbi_untransform}
#' \title{Undo a transformation which was done to normalize data}
#' \description{Implements two methods to undo a data transformation.}
#' \usage{sbi_untransform(x, method="slog",lambda=NULL)}
#' \arguments{
#'   \item{x}{A numerical vector.}
#'   \item{method}{Method to be used for transformation, can be either 'slog' - Signed Log Transform, 'yj' - 'Yeo-Johnson', default: 'slog'.}
#'   \item{lambda}{Given lambda for transformation, required for backtransfom Yeo-Johnson data, default: \code{NULL}.}
#' }
#' \details{
#' This function can be used to undo a transformation for instance to communicate
#' confidence intervals in the original scale.
#' In case of Yeo-Johnson transformation a Lambda value must be provided or 
#' as many lamba values as there are columns. 
#' }
#' \value{the original data before they were transformed}
#' \examples{
#' data(iris)
#' head(iris)
#' tf=sbi$transform(iris[,1:4],method="slog")
#' head(tf)
#' head(sbi$untransform(tf,method="slog"))
#' lambdas=sbi$transform(iris[,1:4],method="yj")
#' tf=sbi$transform(iris[,1:4],method="yj",lambda=lambdas)
#' head(sbi$untransform(tf,method="yj",lambda=lambdas))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package},
#' \link[sbi:sbi_transform]{sbi$transform}}
#' FILE: sbi/R/untransform.R

sbi$untransform <- function (x,method="slog",lambda=NULL) {
    stopifnot(method %in% c("slog","yj"))
    if (is.matrix(x) | is.data.frame(x)) {
        if (method == "slog") {
            for (i in 1:ncol(x)) {
                x[,i] = sbi$untransform(x[,i],method=method)
            }
            return(x)
        } else if (method == "yj") {
            if (is.null(lambda)) {
                stop("Error: For Yeo-Johnson transformation a Lambda value must be given!")
            } 
            if (length(lambda) > 1 & length(lambda) != ncol(x)) {
                stop("Error: For Yeo-Johnson transformation either one lambda value or a value for every column must be given!")
            }

            if (length(lambda)==1) {
                lambda=rep(lambda,ncol(x))
            }
            for (i in 1:ncol(x)) {
                x[,i] = sbi$untransform(x[,i],method=method,lambda=lambda[i])
            }
            return(x)
        } 
    }
    if (method == "slog") {
        return(sign(x)*exp(abs(x))-1)
    } else if (method == "yj") {
        if (is.null(lambda)) {
            stop("Error: For Yeo-Johnson transformation a Lambda value must be given!")
        } 
        y <- numeric(length(x))
    
        # Case for non-negative transformed values
        pos_idx <- which(x >= 0)
        if (lambda != 0) {
            y[pos_idx] <- (lambda * x[pos_idx] + 1)^(1/lambda) - 1
        } else {
            y[pos_idx] <- exp(x[pos_idx]) - 1
        }
    
        # Case for negative transformed values
        neg_idx <- which(x < 0)
        if (lambda != 2) {
            y[neg_idx] <- 1 - (-(2 - lambda) * x[neg_idx] + 1)^(1 / (2 - lambda))
        } else {
            y[neg_idx] <- 1 - exp(-x[neg_idx])
        }
    
        return(y)
    } 
}
sbi_untransform <- sbi$untransform

#' FILE: sbi/man/sbi_ts_data.Rd
#' \name{sbi$ts_data}
#' \alias{sbi$ts_data}
#' \alias{sbi_ts_data}
#' \title{Create random time series data}
#' \description{Creates a set of random time series data,
#'   optional with a sinus baseline.}
#' \usage{sbi_ts_data(n=100, noise=1,sin=FALSE)}
#' \arguments{
#'   \item{n}{number of values to create, default: 100}
#'   \item{noise}{How much noise based on SD with a mean of 0 should be added on the final vector, default: sd=1}
#'   \item{sin}{Should the data follow a sinus curve, default: FALSE}
#' }
#' \details{
#' This function can be used to create some random data which follow
#' eventually a sinus curve. There are two vectors created, x and y. The values of x are influenced by the values of x.
#' }
#' \value{data frame with two vectors, x and y,  is derived from x, so shuld be sorrelated, possibly with some delay.}
#' \examples{
#' tsd=sbi$ts_data(n=100,noise=0.01,sin=FALSE)
#' cor(tsd)
#' sbi$ts_plot(tsd)
#' tsd2=sbi$ts_data(n=100,noise=0.01,sin=FALSE)
#' cor(cbind(tsd,tsd2))
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package},
#' \link[sbi:sbi_ts_plot]{sbi$ts_plot}}
#' FILE: sbi/R/ts_data.R

sbi$ts_data = function (n=100,noise=1,sin=FALSE) {
    x=rnorm(1,mean=100)
    y=rnorm(1,mean=100)
    xres=x
    yres=y
    for (i in 1:(n-1)) {
        mn=0
        if (sin) {
            mn=sin(i*0.05)*2
        }
        xn=xres[i]+rnorm(1,mean=mn,sd=0.05)
        yn=0.8*yres[i]+0.2*xn
        yn=yn+rnorm(1,mean=0,sd=0.05)
        xres=c(xres,xn)
        yres=c(yres,yn)
    }
    xres=xres+rnorm(n,sd=noise)
    yres=yres+rnorm(n,sd=noise)    
    return(data.frame(x=xres,y=yres))
}

sbi_ts_data = sbi$ts_data

#' FILE: sbi/man/sbi_ts_plot.Rd
#' \name{sbi$ts_plot}
#' \alias{sbi$ts_plot}
#' \alias{sbi_ts_plot}
#' \title{plot time series data}
#' \description{Creates a plot for one or more time series vectors}
#' \usage{sbi_ts_plot(x, ylim, ...)}
#' \arguments{
#'   \item{x}{a single vector or a data frame with several vectors}
#'   \item{ylim}{an optional y limit vector, if not given, ylims will be calculated autmatically}
#'   \item{\ldots}{Additional arguments delegated to the normal plot function.}
#' }
#' \details{
#' This function can be used to plot timer series data.
#' }
#' \value{NULL}
#' \examples{
#' tsd=sbi$ts_data(n=100,noise=0.01,sin=TRUE)
#' sbi$ts_plot(tsd)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package},
#' \link[sbi:sbi_ts_data]{sbi$ts_data}}
#' FILE: sbi/R/ts_plot.R

sbi$ts_plot = function (x,ylim,...) {
    if (missing(ylim)) {
        ylim=c(min(x),max(x))
    } 
    if (is.data.frame(x)) {
        s=c(seq(1,nrow(x)-1,by=10),nrow(x))
        xlim=c(0,nrow(x))
    } else {
        s=c(seq(1,length(x)-1,by=10),length(x))
        xlim=c(0,length(x))
    }
    plot(1,type="n",ylim=ylim,xlim=xlim,...)
    grid()
    if (is.data.frame(x)) {
        for (i in 1:ncol(x)) {
            points(x[,i],type="l",col=2)
            points(s,x[s,i],pch=15,col="grey89",cex=6)
            text(s,x[s,i],label=s,cex=1.5)
        }
    } else {
        points(x,type="l",col=4)
        points(s,x[s],pch=15,col="grey89",cex=6)
        text(s,x[s],label=s,cex=1.5)
    }
}

sbi_ts_plot = sbi$ts_plot

#' FILE: sbi/man/sbi_tt_plot.Rd
#' \name{sbi$tt_plot}
#' \alias{sbi$tt_plot}
#' \alias{sbi_tt_plot}
#' \title{Prepare a time table plot for adding items}
#' \description{Function to create a timetable using textual descriptions of the axes. Used together with
#'  the function `sbi_tt_item` to add items on the existing plot}
#' \usage{sbi_tt_plot(xlabels=c("Mon","Tue","Wed","Thu","Fri", "Sat", "Sun"),
#'     ylabels=c("08:00","10:00","12:00","14:00","16:00","18:00","20:00"), display="xy",...)}
#' \arguments{
#'   \item{xlabels}{Vector of labels for the x-axis, default: xlabels=c("Mon","Tue","Wed","Thu","Fri", "Sat", "Sun"),ylabels=c("08:00","10:00","12:00","14:00","16:00","18:00","20:00")}
#'   \item{ylabels}{Vector of labels for the y-axis, default: ylabels=c("08:00","10:00" .. "20:00")}
#'   \item{display}{lowercase letters for which labels should be displayed, default: 'xy'}
#'   \item{...}{Other arguments passed to the \code{plot} and \code{text} functions.}
#' }
#' \details{
#' This function can be used as to draw time tables using 
#'  textual descriptions.
#' }
#' \value{NULL}
#' \examples{
#' par(mai=rep(0.1,4))
#' sbi$tt_plot(xlabels=c("Mon","Tue","Wed","Thu","Fri"),
#'  ylabels=c("08:00","10:00","12:00","14:00","16:00","18:00"),cex=1.5,
#'  main="Winter Semester",cex.main=2)
#' sbi$tt_item("Mon","10:00",dy=0.5,label="AMBI/L",width=1.1,col="skyblue")
#' sbi$tt_item("Mon","12:00",dy=0.5,label="AMBI/E",width=1.1,col="skyblue")
#' sbi$tt_item("Tue","08:00",dy=0.5,label="SEQ/L",width=1.1,col="skyblue")
#' sbi$tt_item("Tue","10:00",dy=0.5,label="SEQ/E",width=1.1,col="skyblue")
#' sbi$tt_item("Wed","10:00",dy=0.5,label="SBI/L",width=1.1,col="skyblue")
#' sbi$tt_item("Wed","12:00",dy=0.5,label="SBI/E",width=1.1,col="skyblue")
#' sbi$tt_item("Thu","10:00",dy=0.5,label="CMCN/L",width=1.1,col="skyblue")
#' sbi$tt_item("Thu","12:00",dy=0.5,label="CMCN/E",width=1.1,col="skyblue")
#' sbi$tt_item("Fri","08:00",dy=0.5,label="DBP/L",width=1.1,col="beige")
#' sbi$tt_item("Fri","10:00",dy=0.5,label="DBP/E",width=1.1,col="beige")
#' sbi$tt_item("Wed","16:00",dy=0.5,label="SABM/L",width=1.1,col="salmon")
#' sbi$tt_item("Thu","14:00",dy=0.5,label="BIOC/L",width=1.1,col="salmon")
#' sbi$tt_item("Fri","14:00",dy=0.5,label="GENE/L",width=1.1,col="salmon")
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package},
#' \link[sbi:sbi_tt_item]{sbi$tt_item}}
#' FILE: sbi/R/tt_plot.R

sbi$tt_plot <- function (xlabels=c("Mon","Tue","Wed","Thu","Fri", "Sat", "Sun"),
                         ylabels=c("08:00","10:00","12:00","14:00","16:00","18:00","20:00"),
                         display="xy",...) {
    plot(1,type="n",ylim=c(length(ylabels)+0.5,0.5),
         xlim=c(0.25,length(xlabels)+0.5),
         axes=FALSE,xlab="",ylab="",...)  
    if (grepl("y",display)) {
        text(0.25,1:length(ylabels),label=paste("",ylabels),...)
    }
    if (grepl("x",display)) {
        text(1:length(xlabels),length(ylabels)+0.5,xlabels,...)
    }
    .sbi_env$tt_xlabs=xlabels
    .sbi_env$tt_ylabs=ylabels
}
#' FILE: sbi/man/sbi_tt_item.Rd
#' \name{sbi$tt_item}
#' \alias{sbi$tt_item}
#' \alias{sbi_tt_item}
#' \title{Add a timeslot item to an existing tt-plot}
#' \description{Function to add items to the timetable plot, so the function `
#'  `sbi_tt_plot` has to be called first.}
#' \usage{sbi_tt_item(x, y, dx=0, dy=0, label="", subtitle="", border="black", col="beige",
#'    cex=1.8,width=1,...)}
#' \arguments{
#'   \item{x}{xlabel as text or as number where to place the item}
#'   \item{y}{ylabel as text or as number where to place the item}
#'   \item{dx}{increment or decrement relative to the given x-label}
#'   \item{dy}{increment or decrement relative to the given y-label}
#'   \item{label}{label to be placed in the rectangle}
#'   \item{subtitle}{label to be placed in a second row in the  rectangle}
#'   \item{border}{border color around the rectangle, default: 'black'}
#'   \item{col}{color of the rectangle, default: 'beige'}
#'   \item{cex}{character expansion of the label, subtitle is scaled to 60\%, default: 1.8}
#'   \item{width}{the relative width of the rectangle, default: 1}
#'   \item{...}{other arguments delegated to the text function}
#' }
#' \details{
#' This function can be used as to draw time tables using 
#'  textual descriptions.
#' }
#' \value{NULL}
#' \examples{
#' par(mai=rep(0.1,4))
#' sbi$tt_plot(xlabels=1:8,ylabels=c("FS1","FS2","FS3","FS4"),
#'   main="Master Bioinformatics",cex.main=2,display="y")
#' sbi$tt_item(1,"FS1",label="DBP")
#' sbi$tt_item(2,"FS1",label="SBMB",col="salmon")
#' sbi$tt_item(3,"FS1",label="AMBI",col="skyblue")
#' sbi$tt_item(4,"FS1",label="SBI" ,col="skyblue")
#' sbi$tt_item(5,"FS1",label="SEQ" ,col="skyblue")
#' sbi$tt_item(6,"FS1",label="CMCN",col="skyblue")
#' sbi$tt_item(1,"FS2",label="PEX",col="beige")
#' sbi$tt_item(2,"FS2",label="MSEB",col="salmon")
#' sbi$tt_item(3,"FS2",label="ACN",col="skyblue")
#' sbi$tt_item(4,"FS2",label="TSB",col="skyblue")
#' sbi$tt_item(5,"FS2",label="STR",col="grey80")
#' sbi$tt_item(6,"FS2",label="MLB",col="grey80")
#' sbi$tt_item(7,"FS2",label="ICLS",col="grey80")
#' sbi$tt_item(8,"FS2",label="DICN",col="grey80")
#' sbi$tt_item(2,"FS3",label="Project Work",col="skyblue",width=3)
#' sbi$tt_item(4,"FS3",label="AMBN",col="grey80")
#' sbi$tt_item(5,"FS3",label="PSA",col="grey80")
#' sbi$tt_item(6,"FS3",label="IPPT",col="grey80")
#' sbi$tt_item(7,"FS3",label="QUGE",col="grey80")
#' sbi$tt_item(3,"FS4",label="Master Thesis",col="skyblue",width=5)
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package},
#' \link[sbi:sbi_tt_plot]{sbi$tt_plot}}
#' FILE: sbi/R/tt_item.R

sbi$tt_item <- function(x,y,dx=0,dy=0,label="",subtitle="",border="black",
                        col="beige",cex=1.8,width=1,...) {
    w = (width/2)-0.1 
    if (is.character(x)) {
        x=which(grepl(x,.sbi_env$tt_xlabs))
    }
    if (is.character(y)) {
        y=which(grepl(y,.sbi_env$tt_ylabs))
    }
    x=x+dx
    y=y+dy
    rect(x-w,y-0.4,x+w,y+0.4,col=col,border=border)
    if (subtitle == "") {
        text(x,y,label,cex=cex)
    } else {
        text(x,y+0.2,label,cex=cex*0.9)
        text(x,y-0.2,subtitle,cex=cex*0.6)
    }
}

sbi_tt_plot = sbi$tt_plot
sbi_tt_item = sbi$tt_item

                     
#' FILE: sbi/man/sbi_untab.Rd
#' \name{sbi$untab}
#' \alias{sbi$untab}
#' \alias{sbi_untab}
#' \title{Convert a Contingency table to a Data frame one Item per Row}
#' \description{
#'   This function takes a contingency table and expands it two a data frame
#'   where every level combination is created according to the number of entries in the
#'   contingency table. You can reverse the process using the table command. The procedure is useful for
#'   instance for performing sample bootstrapping.
#' }
#' \usage{sbi_untab(x)}
#' \arguments{
#'   \item{x}{a contingency table or a matrix}
#' }
#' \value{data frame with two columns, column names are either the dimnames of the given table or
#'             generic columnames like 'rowvar' and 'colvar'}
#' \examples{
#' M=matrix(c(4,3,1,2),ncol=2,dimnames=list(
#'          size=c('small','tall'),
#'         smoking=c('no','yes')))
#' M
#' N=sbi$untab(M)
#' head(N)
#' summary(N)
#' table(N[,1],N[,2])
#' }
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/untab.R

sbi$untab <- function (x) {
    tab=x
    nms=names(dimnames(tab))
    if (any(is.null(nms))) {
        nms=c('rowvar','colvar')
    }
    df=data.frame(a=c(),b=c())
    for (i in 1:nrow(tab)) {
        for (j in 1:ncol(tab)) {
            if (tab[i,j]> 0) {
                for (k in 1:tab[i,j]) {
                    if (nrow(df)==0) {
                        df=data.frame(vrow=rownames(tab)[i],vcol=colnames(tab)[j])
                    } else {
                        df=rbind(df,data.frame(vrow=rownames(tab)[i],vcol=colnames(tab)[j]))
                    }
                }
            }
        }
    }   
    df[,1]=as.factor(df[,1])
    df[,2]=as.factor(df[,2])
    colnames(df)=nms
    return(df)
}

sbi_untab <- sbi$untab

#' FILE: sbi/man/sbi_venn.Rd
#' \name{sbi$venn}
#' \alias{sbi$venn}
#' \alias{sbi_venn}
#' \title{Plot Venn diagram for logical Relations between two or three Sets}
#' \description{
#'   This function takes a contingency table and expands it two a data frame
#'   where every level combination is created according to the number of entries in the
#'   contingency table. You can reverse the process using the table command. The procedure is useful for
#'   instance for performing sample bootstrapping.
#' }
#' \usage{sbi_venn(x,y=NULL,z=NULL,vars=NULL,col=c("#cc888899","#8888cc99","#88cc8899"),cex=1.6,...)}
#' \arguments{
#'   \item{x}{data frame or matrix or vector, in the latter case y and for 3 sets as well z must be given}
#'   \item{y}{vector if x is vector, default: NULL}
#'   \item{z}{vector if x and y are vectors, default: NULL}
#'   \item{vars}{variable names to display if x, y and z are vectors, default: NULL}
#'   \item{col}{background colors for the circles, default: c("#cc888899","#8888cc99","#88cc8899")}
#'   \item{cex}{character expansion for the text characters, default: 1.6}
#'   \item{...}{argument delegated to the plot function}
#' }
#' \examples{
#' X=matrix(rnorm(2700),ncol=3)
#' colnames(X)=c("A","B","C")
#' X=X>0.4
#' Y=X[,1:2]
#' Y=Y>0.7
#' par(mfrow=c(2,2),mai=rep(0.1,4),pty='s')
#' sbi$venn(X)
#' sbi$venn(Y)
#' sbi$venn(x=LETTERS[1:9],y=LETTERS[3:6],z=LETTERS[4:12],vars=c('Xvar','Yvar','Zvar'))
#' sbi$venn(x=LETTERS[1:9],y=LETTERS[3:6],vars=c('Xvar','Yvar'))
#' }
#' \keyword{plot}
#' \seealso{\link[sbi:sbi-package]{sbi-package}}
#' FILE: sbi/R/venn.R

sbi$venn <- function (x,y=NULL,z=NULL,vars=NULL,col=c("#cc888899","#8888cc99","#88cc8899"),cex=1.6,...) {
    circle = function(x,y, radius=1,length=100) {
        theta = seq(0, 2 * pi, length = 100) 
        return(list(x=radius*cos(theta)+x,
                    y=radius*sin(theta)+y))
    }
    venn2D = function(x,col=c("#cc888899","#8888cc99"),cex=1.6,...) {
        if (!is.data.frame(x) & !is.matrix(x)) {
            stop("Error: Not a two column matrix or data frame!")
        }
        if (ncol(x) != 2) {
            stop("Error: Not a two column matrix or data frame!")   
        }
        # reset to useful values, slightly smaller than the defaults:
        # defaults: mai=c(1.02, 0.82, 0.82, 0.42)
        #opar=par(mai=c(1, 0.8, 0.8, 0.4),pty='s')
        # compute circle size
        circ.cex=60*par()$fin[1]/9
        
        plot(c(1,2),c(1,1),xlim=c(0.5,2.5),ylim=c(0.5,2.5),
             pch=19,cex=circ.cex,axes=FALSE,type="n",
             xlab="",ylab="",
             col=col,...)
        polygon(circle(1.2,1.5,radius=0.65),col=col[1],border=col[1])
        polygon(circle(1.8,1.5,radius=0.65),col=col[2],border=col[2])
        text(1.1,2.3,colnames(x)[1],cex=cex)
        text(1.9,2.3,colnames(x)[2],cex=cex)
        # the changes
        if (class(x[,1]) == "logical") {
            is=length(which(x[,1] & x[,2]))
            ls=length(which(x[,1] & !x[,2]))
            rs=length(which(!x[,1] & x[,2]))
            os=length(which(!x[,1] & !x[,2]))
        } else {
            xv=x[,1]
            xv=xv[xv!=""]
            yv=x[,2]
            yv=yv[yv!=""]
            is=length(intersect(xv,yv))
            ls=length(setdiff(xv,yv))
            rs=length(setdiff(yv,xv))
            os=""
        }   
        text(1.5,1.5,is,cex=cex)
        text(0.9,1.5,ls,cex=cex)
        text(2.1,1.5,rs,cex=cex)
        text(1.5,0.7,os,cex=cex)
        #par(opar)
    }                                                   
    if (class(y)[1] != "NULL" & class(z)[1]!="NULL") {
        M=matrix('',ncol=3,nrow=max(c(length(x),length(y),length(z))))
        M[1:length(x),1]=x
        M[1:length(y),2]=y
        M[1:length(z),3]=z        
        colnames(M)=c('x','y','z')
        if (class(vars[1])!="NULL") {
            colnames(M)=vars
        }
        sbi$venn(M,col=col,cex=cex,...)
    } else if (class(y)[1] != "NULL") {
        M=matrix('',ncol=2,nrow=max(c(length(x),length(y))))
        M[1:length(x),1]=x
        M[1:length(y),2]=y
        colnames(M)=c('x','y')
        if (class(vars[1])!="NULL") {
            colnames(M)=vars
        }
        sbi$venn(M,col=col,cex=cex,...)
    } else if (!is.data.frame(x) & !is.matrix(x)) {
        stop("Error: Not a matrix or data frame!")
    } else if (ncol(x) == 2) {
        venn2D(x,col=col[1:2],cex=cex,...)
    } else if (ncol(x) != 3) {
        stop("Error: Only two or three column matrix or data frame is accepted!")  
    } else if (!class(x[,1]) == "logical") {    
        rnames=unique(c(x[,1],x[,2],x[,3]))
        rnames=rnames[which(rnames!="")]
        M=matrix(FALSE,ncol=3,nrow=length(rnames))
        rownames(M)=rnames
        colnames(M)=colnames(x)
        for (i in 1:3) {
            idx=which(rnames%in%x[,i])
            M[idx,i]=TRUE
        }   
        sbi$venn(M,col=col,cex=cex,...)
    } else {  
        #opar=par(mai=c(0.5, 0.4, 0.4, 0.2),pty='s')
        circ.cex=70*par()$fin[1]/9
        plot(c(3.5,5.5,4.5),c(5.5,5.5,3.5),xlim=c(0,9),ylim=c(0,9),
             pch=19,cex=circ.cex,axes=FALSE,asp=1,
             xlab="",ylab="", col=col,type="n",...)
        polygon(circle(3.5,5.5,radius=2.3),col=col[1],border=col[1])
        polygon(circle(5.5,5.5,radius=2.3),col=col[2],border=col[2])
        polygon(circle(4.5,3.5,radius=2.3),col=col[3],border=col[3])
        
        text(0.5,7,colnames(x)[1],cex=cex)
        text(8.5,7,colnames(x)[2],cex=cex)
        text(4.5,0.25,colnames(x)[3],cex=cex)
        is=length(which(x[,1] & x[,2] & x[,3]))
        ls=length(which(x[,1] & !x[,2] & !x[,3]))
        rs=length(which(!x[,1] & x[,2] & !x[,3]))
        bs=length(which(!x[,1] & !x[,2] & x[,3]))        
        os=length(which(!x[,1] & !x[,2] & !x[,3]))
        xys=length(which(x[,1] & x[,2] & !x[,3]))
        xzs=length(which(x[,1] & !x[,2] & x[,3]))        
        yzs=length(which(!x[,1] & x[,2] & x[,3]))                
        text(4.5,4.8,is,cex=cex*0.8)
        if (os>0) {
            text(4.5,8.5,os,cex=cex*0.8)
        }
        text(2.2,6,ls,cex=cex*0.8)
        text(6.8,6,rs,cex=cex*0.8)
        text(4.5,2.1,bs,cex=cex*0.8)
        text(4.5,6.6,xys,cex=cex*0.8)    
        text(2.9,4,xzs,cex=cex*0.8)        
        text(6,4,yzs,cex=cex*0.8)            
        #par(opar)
    }   
}

sbi_venn <- sbi$venn

#' FILE: sbi/man/sbi_wilcoxR.Rd
#' \name{sbi$wilcoxR}
#' \alias{sbi$wilcoxR}
#' \alias{sbi_wilcoxR}
#' \title{Calculate the Effect size for a Wilcox test (Rosenthal 1991)}
#' \description{
#'   Calculate the effect size for a wilcox test due to Rosenthal (1991).
#'   Cohen's rule of thumb for interpretation is: approx 0.1 small, 0.3 medium and 0.5 and above is a large effect. 
#' }
#' \usage{sbi_wilcoxR(x,y=NULL,n=NULL)}
#' \arguments{
#'   \item{x}{either a wilcox test object or a vector with numerical values}
#'   \item{y}{if x is numerical vector either a vector with numerical values or a vector with categorical data having the same length as x}
#'   \item{n}{number of samples, required if x is a wilcox.test object}
#' }
#' \value{numerical value for effect size r having the same interpretation rules a Pearson's r}
#' \examples{
#' set.seed(123)
#' rn1=rnorm(100,mean=10,sd=1)
#' rn2=rnorm(80,mean=11,sd=1)
#' rn2=c(rn2,rnorm(20,mean=12,sd=2)) # bimodal distribution
#' mean(rn1)
#' mean(rn2)
#' sbi$wilcoxR(rn1,rn2) # two numerical vectors
#' cor(rn1,rn2)
#' wt=wilcox.test(rn1,rn2,exact=FALSE) 
#' sbi$wilcoxR(wt,n=200) # a test object
#' cat = as.factor(c(rep('A',100),rep('B',100)))
#' sbi$wilcoxR(x=c(rn1,rn2),y=cat) # num ~ cat
#' }
#' \keyword{effect-size}
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_cohensD]{sbi$cohensD}.}
#' FILE: sbi/R/wilcoxR.R

sbi$wilcoxR <- function (x,y=NULL,n=NULL) {
    if (class(y)[1] %in% c("numeric","integer")) {
        wt=wilcox.test(x,y,exact=FALSE)
        n=length(x[which(!is.na(x))]) + length(y[which(!is.na(y))])
        return(sbi$wilcoxR(wt,n=n))
    }  else if (class(y)[1] %in% c("factor")) {
        wt=wilcox.test(x~y,exact=FALSE)
        n=length(x[which(!is.na(x) & !is.na(y))])        
        return(sbi$wilcoxR(wt,n=n))
    } else {
        z = qnorm(x$p.value/2)
        return(abs(z/sqrt(n)))
    }
}

sbi_wilcoxR <- sbi$wilcoxR

#' FILE: sbi/man/sbi_ni.Rd
#' \name{sbi$ni}
#' \alias{sbi$ni}
#' \alias{sbi_ni}
#' \alias{\%ni\%}
#' \title{NOT-IN Operator}
#' \description{
#'   The `\%ni\%` operator is the inverse of the `\%in\%` operator.
#' }
#' \usage{lhs \%ni\% rhs}
#' \arguments{
#'   \item{lhs}{input vector to be matched}
#'   \item{rhs}{vector with matching values}
#' }
#' \value{vector of the same length as `lhs` with TRUE and FALSE values}
#' \examples{
#' data(mtcars)
#' v1=1:5
#' v2=3:7
#' v1 \%ni\% v2
#' v1 \%in\% v2
#' v2 \%ni\% v1
#' v2 \%in\% v1
#' }
#' \keyword{operator}
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_pipe]{\%>\%}.}
#' FILE: sbi/R/ni.R

'%ni%' <- function (lhs, rhs) {
    return(!(lhs %in% rhs))
}

#' FILE: sbi/man/sbi_pipe.Rd
#' \name{sbi$pipe}
#' \alias{sbi$pipe}
#' \alias{sbi_pipe}
#' \alias{\%>\%}
#' \title{Forward Pipe Operator}
#' \description{
#'   Pipe a data structure using a R expression.
#'   Unlike the `magrittr` pipe, you must supply an actual function 
#'   instead of just a function name. For example
#'   `mtcars %>% head` will not work, but `mtcars %>% head()` will. 
#'   Furthermore note that since R 4.1 standard R has its own pipe operator, 
#'   the `|>` operator. The operator is part of Nathan Eastwoods poorman package
#'   \url{https://github.com/nathaneastwood/poorman} and taken from this package
#'   for illustrative purposes.
#' }
#' \usage{lhs \%>\% rhs}
#' \arguments{
#'   \item{lhs}{the input data, usually vector, matrix or data frame}
#'   \item{rhs}{the expression, condition used to filter the data}
#' }
#' \value{same data structure as `lhs` but filtered by `rhs` expression}
#' \examples{
#' data(mtcars)
#' mtcars %>% head()
#' mtcars %>% subset(select=c(mpg,cyl,disp,drat)) %>% head()
#' }
#' \author{Nathan Eastwood, Etienne Bacher}
#' \keyword{pipe}
#' \seealso{\link[sbi:sbi-package]{sbi-package}, \link[sbi:sbi_ni]{\%ni\%}.}
#' FILE: sbi/R/pipe.R

'%>%' <- function (lhs, rhs) {
  lhs <- substitute(lhs)
  rhs <- substitute(rhs)
  eval(as.call(c(rhs[[1L]], lhs, as.list(rhs[-1L]))), envir = parent.frame())
}

#' FILE: EOF

VIGNETTE = "---
title: %s tutorial
author: Detlef Groth, University of Potsdam, Germany
date: %s
output:
   html_document:
      toc: true
      theme: null
vignette: >
   %%\\VignetteEngine{knitr::rmarkdown}
   %%\\VignetteIndexEntry{%s tutorial}
include-before: |
    <style>
    body { max-width: 900px; font-family: Candara, sans-serif; padding: 1em; margin: auto;}
    pre  { font-family: Consolas; monospaced; }
    pre, blockquote pre, #TOC {
        font-size: 90%%;
        border-top:    0.1em #9ac solid;
        border-bottom: 0.1em #9ac solid;
        padding: 10px;
        background: #e9f9ff;
    }
    #TOC ul, #TOC ul li, #TOC ul li a,
    code, .hljs-literal, .hljs-number, .hljs-comment, .hljs-keyword, .hljs-string {  background: #e9f9ff; }
    table { min-width: 400px; border-spacing: 5px;  border-collapse: collapse; }
    .title, .author, .date { text-align: center ; }
    #TOC > ul { margin-left: -20px;  list-style-type: square ; }
    a { color: #0655cc; text-decoration: none; }
    a:visited { color: #5506cc; }
    a:hover { color: #cc5506; }    
    table {    
        border-collapse: collapse;
        border-bottom: 2px solid;
        border-spacing: 5px;
        min-width: 400px;
    }
    table thead tr th { 
        background-color: #fde9d9;
        text-align: left; 
        padding: 10px;
        border-top: 2px solid;
        border-bottom: 2px solid;
    }
    table td { 
        background-color: #fff9e9;

        text-align: left; 
        padding: 10px;
    }
    table td strong { background-color: #fff9e9; }
    p code { background: #f1f7fa ; font-size: 90%%;}
    </style>
    <center>some links on top</center>
---

## Introduction

"

USAGE = "
Usage:
=====
  %s [OPTIONS] [PKGNAME|SRCFILE|PKGDIR|RDFILE|PKGFILE]

  OPTIONS

    --help                 - show this help page%s
    --process      SRCFILE - create package structure from the given
                             R package source file
                             
    --build        PKGDIR  - build a package from the given package dir
    --check        PKGFILE - check the given package file (tar.gz file)
    --check-man    PKGDIR  - check the created Rd files from the package
    --doc          RDFILE  - view a package Rd file usually piped into less
    --vignettex    SRCFILE - extract the examples as pkg-examples.md
    --install      PKGFILE - install the given package file (tar.gz file)
    
  ARGUMENTS
  
    PKGNAME - the name of a new package, name should only consist of
              letters and numbers
    SRCFILE - a R package source file like sbi-src.R
    PKGDIR  - the directory containing the package files created
    RDFILE  - a documentation file in R-Docu format (Rdoc)
    PKGFILE - the package tar.gz file made from the --build argument
    
  AUTHOR
  
    Detlef Groth, Laura Schander, University of Potsdam  
    
  HELP     
  
    Use the issue tracker at Github https://github.com/mittelmark/rsfp/issues
  
  LICENSE and COPYRIGHT
  
    Copyright : 2024 - Detlef Groth, University of Potsdam  
    License   : See the file LICENSE
    
    
"
NP="
    --new-package  PKGNAME - create a new PKGNAME-src.R file
"

CheckRd <- function (pkg) {
    pwd=getwd()
    setwd(file.path(pkg,"man"))
    rd_files <- list.files(pattern = "\\.Rd$", full.names = TRUE)
    check_rd_file <- function(file) {
        result <- tools::checkRd(file)
        if (length(result) > 0) {
            return(data.frame(file = file, messages = paste(result, collapse = "; ")))
        }
        return(NULL)
    }
    check_results <- do.call(rbind, lapply(rd_files, check_rd_file))
    if (!is.null(check_results)) {
        print(check_results)
    } else {
        cat("No issues found in the Rd files.\n")
    }
    setwd(pwd)
}

ExtractEx <- function (srcfile) {
    fin  = file(srcfile, "r")
    fout = NULL
    ex = FALSE
    dr = FALSE
    lastindent = 0;
    usage=FALSE
    descr=FALSE
    while(length((line = readLines(fin,n=1)))>0) {
        if (descr) {
            line=gsub("\\\\code\\{(.+)\\}","`\\1`",line)
        }
        if (grepl("^#' Package:",line)) {
            pkg = gsub("#' Package: +","",line)
            rmdfile=paste(pkg,"-examples.Rmd",sep="")
            fout = file(rmdfile,'w')
            code=gsub("Introduction","EXAMPLES",gsub("tutorial","examples",VIGNETTE))
            cat(sprintf(code,pkg,Sys.Date(),pkg),file=fout)
            if (dir.exists("inst")) {
                if (!dir.exists(file.path(pkg,"inst"))) {
                    file.copy("inst",file.path(pkg,recursive=TRUE))
                } else {
                    for (dir in list.dirs("inst")) {
                        file.copy(dir,file.path(pkg,"inst"),recursive=TRUE)
                    }
                }
            }
            cat("Files from inst folder copied into package folder!\n")
        } else if (grepl("^#' \\\\name",line)) {
             cat(paste("### ",gsub(".+\\{(.+)\\}","\\1",line),"\n"),file=fout)
             name=gsub("[^A-Za-z0-9]","_",gsub(".+\\{(.+)\\}.*","\\1",line))
        } else if (grepl("^#' \\\\title",line)) {
            cat(paste("\n\n",gsub(".+\\{(.+)\\}","\\1",line),".\n",sep=""),file=fout)
            ex = FALSE
        } else if (grepl("^#' \\\\usage",line)) {
            if (grepl("^#' \\\\usage\\{.+\\}",line)) {
               cat(paste("\n\n__Usage:__\n\n```\n",gsub(".+\\{(.+)\\}","\\1",line),"\n```\n",sep=""),file=fout)
            } else if (grepl("^#' \\\\usage\\{.+",line)) {
               cat(paste("\n\n__Usage:__\n\n```{r eval=FALSE}\n",gsub(".+\\{(.+)","\\1",line),"\n",sep=""),file=fout)
               usage=TRUE    
            } else if (grepl("^#' \\\\usage\\{",line)) {
               cat(paste("\n\n__Usage:__\n\n```{r eval=FALSE}\n",sep=""),file=fout)
               usage=TRUE    
            }
        } else if (grepl("^#' \\\\description",line)) {
            if (grepl("^#' \\\\description\\{.+\\}",line)) {
               line=gsub("\\\\code\\{(.+)\\}","`\\1`",line)                                   
               cat(paste("\n\n",gsub(".+\\{(.+)\\}","\\1",line),"\n",sep=""),file=fout)
            } else if (grepl("^#' \\\\description\\{.+",line)) {
               cat(paste("\n\n",gsub(".+\\{(.+)","\\1",line),"\n",sep=""),file=fout)
               descr=TRUE    
            } else if (grepl("^#' \\\\description\\{",line)) {
               cat(paste("\n\n",sep=""),file=fout)
               descr=TRUE    
            }
        } else if ( (usage | descr)  & grepl("^#' .*\\}",line)) {
            if (usage) {                                 
                cat("```\n",file=fout)                     
                usage = FALSE
            } else {
                descr = FALSE
            }
        } else if (usage | descr) {
            cat(gsub("#' ","",line),"\n",file=fout)
        } else if (grepl("^#' \\\\examples",line)) {
            opt=""             
            if (grepl("%options:",line)) {
                opt=gsub(".+%options:","",line)
            }
            if (opt != "") {
                opt=paste(",",opt,sep="")
            }
            cat(sprintf("\n__Examples:__\n\n```{r label=%s%s}\n",name,opt),file=fout)
            ex = TRUE
        } else if (ex & lastindent < 3 & substr(line,1,4) == "#' }") {
            cat("```\n\n",file=fout)                   
            if (grepl("%## !\\[\\].+",line)) {
                cat(gsub(".+## ","",line),file=fout)
                cat("\n\n",file=fout)
            }
            ex = FALSE
        } else if (ex & substr(line,1,11) == "#' \\dontrun") {
            dr = TRUE
        } else if (dr & substr(line,1,5) == "#'  }") {
            dr = FALSE
        } else if (ex) {
            lastindent = nchar(gsub("#'([ ]+).*","\\1",line))
            cat(gsub("\\\\%","%",gsub("#' ", "",line)),file=fout)  
            cat("\n",file=fout)         
        }
    }
    if (is.null(fout)) {
        close(fout)
    }
    close(fin)
    if (!dir.exists(file.path(pkg,"vignettes"))) {
        dir.create(file.path(pkg,"vignettes"))
    }
    file.copy(rmdfile,file.path(pkg,"vignettes",rmdfile),overwrite=TRUE)
    cat(sprintf("File: %s was written\n",file.path(pkg,"vignettes",rmdfile)))
                      
}

Usage <- function (argv) {
  if (!grepl("rsfp-src.",argv[1])) {
    help=sprintf(USAGE,argv[1],"")
  } else {
    help=sprintf(USAGE,argv[1],NP)
  }
  cat(help)
}
Main <- function (argv) {
  VERSION=""
  PACKAGE=""
  if ("--help" %in% argv) {
    Usage(argv)
    
  } else if ("--new-package" %in% argv & length(argv) == 3) {
    if (!grepl("sbi",argv[1])) {
      cat("Error: Only the file sbi-src.R can be used to create new packages!\n")
      return()
    }
    idx=which(argv=="--new-package") ;
    if (idx != 2) {
      Usage(argv)
    } else {
      new_pkgname = argv[3]
      if (!grepl("^[a-zA-Z][A-Za-z0-9]{2,}$",new_pkgname)) {
        cat("Error: The package name should only consist of numbers and letters!\n")
      } else {
        fin = file(argv[1],'r')
        outname = paste(new_pkgname,"-src.R",sep="")
        if (file.exists(outname)) {
          cat(sprintf("Error: File '%s' already exists, remove if you like to create a new package!\n",outname))
          return()
        }
        fout = file(outname,'w')
        main = FALSE
        while(length((line = readLines(fin,n=1)))>0) {
          if (grepl("^#' +FILE: +EOF",line)) {
            main = TRUE      
          } 
          if (main) {
            cat(sprintf("%s\n",line),file=fout)
          } else {
            cat(sprintf("%s\n",gsub("rsfp",new_pkgname,line)),file=fout)
          }
        }
        close(fin)
        close(fout)
      }
    }
    if (!file.exists(sprintf("%s-vignette.Rmd",new_pkgname))) {
      fout=file(sprintf("%s-vignette.Rmd",new_pkgname),'w')
      cat(sprintf(VIGNETTE,new_pkgname,Sys.Date(),new_pkgname),file=fout)
      close(fout)
    }
    cat("\nDone!\n\nYou can create a directory structure for your package file like this:\n\n")
    cat(gsub("rsfp",new_pkgname,sprintf("  Rscript %s --process %s\n",argv[1],argv[1])))
  } else if ("--process" %in% argv & length(argv) > 2) {
    idx=which(argv=="--process")
    rfile = argv[idx+1]
    if (!file.exists(rfile)) {
      cat(sprintf("Error: File '%s' does not exist!",rfile))
      return
    }
    fin = file(rfile,'r')
    fout = NULL
    while(length((line = readLines(fin,n=1)))>0) {
      if (grepl("^#' +FILE:",line)) {
        f = gsub("#' +FILE: +([^ ]+)","\\1",line)
        if (!is.null(fout)) {
          close(fout)
          fout = NULL
        }
        if (f == "EOF") {
          next
        }
        print(paste("creating", f))
        if (grepl(".+/",f)) {
          d = gsub("(.+)/.+","\\1",f) 
          if (!dir.exists(d)) {
            print(paste("creating",d))
            dir.create(d,recursive=TRUE,showWarnings=FALSE)
          }
          fout=file(f,'w') 
          next
        } else {
          fout=file(f,'w') 
        }
      } else if (!is.null(fout)) {
        if (grepl("^#' Package:",line)) {
          PACKAGE=gsub("^#' Package: +([^ ]+) ?.*","\\1",line)
        } else if (grepl("^#' Version:",line)) {
          VERSION=gsub("^#' Version: +([^ ]+) ?.*","\\1",line)
        }
        cat(gsub("^#' ?","",line),"\n",file=fout)
      }
    }
    close(fin)
    if (!is.null(fout)) {
      close(fout)
    }
    ## TODO extract 
    ## DESCRIPTION, NAMESPACE, LICENSE, NEWS
    ## extract tests/* files
    ## extract inst/files/* files
    vignette=sprintf("%s-vignette.Rmd",PACKAGE)
    vigdir  = sprintf("%s/vignettes",PACKAGE)
    if (file.exists(vignette)) {
      if (!dir.exists(vigdir)) {
        dir.create(vigdir)
      }
      file.copy(vignette,vigdir)
    }
    cat("\nDone!\n\nYou can create and install a package file like this:\n\n")
    cat(sprintf("  Rscript %s --build   %s\n",argv[1],PACKAGE))
    cat(sprintf("  Rscript %s --check   %s_%s.tar.gz\n",argv[1], PACKAGE, VERSION))
    cat(sprintf("  Rscript %s --install %s_%s.tar.gz\n\n", argv[1], PACKAGE, VERSION))
  } else if ("--build" %in% argv & length(argv) == 3) {
    library(tools)
    tools::Rcmd(c("build", argv[3]))
  } else if ("--check" %in% argv & length(argv) == 3) {
    library(tools)
    tools::Rcmd(c("check", "--no-manual",argv[3]))
  } else if ("--install" %in% argv & length(argv) == 3) {
    library(tools)
    tools::Rcmd(c("INSTALL", argv[3]))
  } else if ("--check-man" %in%  argv) {
    CheckRd(argv[3])
  } else if ("--vignettex" %in% argv) {
    ExtractEx(argv[3])
  } else if ("--doc" %in% argv & length(argv) == 3) {
    if (!file.exists(argv[3])) {
      cat(sprintf("Error: File '%s' does not exist!\n",argv[3]))
    } else if (!grepl("Rd$",argv[3])) {
      cat(sprintf("Error: File '%s' is not an Rd file!\n",argv[3]))
    } else {
      cat(tools::Rd2txt(argv[3]))
    }
  } else {
    Usage(argv)
  }
}
if (sys.nframe() == 0L && !interactive()) {
  ## extract application's filename
  binname = gsub("--file=", "", grep("--file", commandArgs(), value=TRUE)[1])
  Main(c(binname,commandArgs(trailingOnly=TRUE)))
  
}
