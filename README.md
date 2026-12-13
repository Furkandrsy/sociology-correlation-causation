# Correlation vs. Causation: Seeing Beyond the Numbers

This repository contains the R scripts and data visualizations created for the **Introduction to Sociology** presentation on **Correlation vs. Causation & The Induced Demand Paradox**.

## Repository Contents

* **`graphic_1.R`** — Scatter plot illustrating the spurious correlation between monthly U.S. ice cream production and homicide counts, highlighting seasonal temperature as a hidden confounding variable.
* **`graphic_2.R`** — Directed Acyclic Graph (DAG) visualizing the Third Variable Problem (Confounding) framework.
* **`graphic_3.R`** — Time-series comparison of urban highway lane capacity vs. Vehicle Miles Traveled (VMT) from 1980 to 2019, demonstrating the Induced Demand paradox.

## Data Sources & Theoretical References

* **Duranton, G., & Turner, M. A. (2011).** The Fundamental Law of Road Congestion: Evidence from US Cities. *American Economic Review*, 101(6), 2616–2652.
* **Pearl, J. (2009).** *Causality: Models, Reasoning, and Inference* (2nd ed.). Cambridge University Press.
* **Empirical Datasets:** Federal Reserve Economic Data (FRED Index `IPN31152N`), CDC WONDER Mortality Database, NOAA Climatology, and U.S. Federal Highway Administration (FHWA) *Highway Statistics Series*.

## Requirements

To run the scripts locally in RStudio, install the required visualization packages:

```r
install.packages(c("ggplot2", "ggrepel"))
