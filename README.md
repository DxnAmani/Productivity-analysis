# Productivity-analysis

Using R, I carried out productivity analysis for various apple-producing farms in a cross-sectional data format.

The analysis computes partial productivity measures (average products) and Total Factor Productivity (TFP) for 140 French apple producers, then explores how productivity relates to farm size.

## Repository contents

| File | Description |
|------|-------------|
| `Productivity_Measures.R` | Main script: data preparation, average products, TFP, and exploratory analysis |

## Data

The script uses the `appleProdFr86` dataset from the [`micEcon`](https://cran.r-project.org/package=micEcon) package, which contains cross-sectional data on 140 French apple producers in 1986. It is loaded directly from the package, so no separate data file is needed.

Variables used:

- `qOut`: quantity of output (used as a measure of farm size)
- `vCap`, `vLab`, `vMat`: value (cost) of capital, labour and materials
- `pCap`, `pLab`, `pMat`: prices of capital, labour and materials

## Requirements

- R (any recent version)
- The `micEcon` package

```r
install.packages("micEcon")
```

## What the script does

1. **Data preparation**: loads `appleProdFr86`, renames it `dat`, and derives input quantities (`qCap`, `qLab`, `qMat`) by dividing each input value by its price.
2. **Average products**: calculates output per unit of capital, labour and materials (`apCap`, `apLab`, `apMat`) and visualises them with histograms.
3. **Productivity and farm size**: plots average products against output (`qOut`), using a log scale on the x-axis because output is highly skewed. Larger farms tend to have higher average products for every input.
4. **Total Factor Productivity**:
   - Builds Paasche (`XP`) and Laspeyres (`XL`) input quantity indices, using sample means as base values.
   - Combines them into a Fisher index (`XF`), the geometric mean of the two.
   - Computes `TFP = qOut / XF` and its natural log (`lnTFP`), then plots both as histograms.
5. **Exploring TFP**:
   - Confirms that all TFP values are positive, as expected since they are ratios of non-negative quantities.
   - Sorts farms from lowest to highest TFP.
   - Examines the relationship between TFP and output using a scatter plot and an OLS regression of TFP on `qOut`.

## How to run

1. Clone or download this repository.
2. Open `Productivity_Measures.R` in R or RStudio.
3. Run the script from top to bottom (or section by section).

## Notes

- Results and plots are produced when the script is run; no output files are saved.
- The script calls `install.packages("micEcon")`, which reinstalls the package each time. If it is already installed, you can skip that line.

## Author

DxnAmani
