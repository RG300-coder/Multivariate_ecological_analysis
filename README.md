# Multivariate Ecological Analysis

Analyse ecological community composition, biodiversity and environmental associations using multivariate statistical methods in R.

### Part 1 – Hierarchical Cluster Analysis

- Calculates Euclidean and Jaccard dissimilarities.
- Performs hierarchical clustering using Ward's method.
- Compares bird communities using abundance and presence/absence data.
- Produces dendrograms showing similarities between forest sites.

### Part 2 – Principal Component Analysis

- Examines relationships between biodiversity metrics, biomass and productivity.
- Produces a correlation matrix visualisation.
- Performs principal component analysis (PCA).
- Fits linear regression models using principal component scores.

### Part 3 – NMDS Ordination and PERMANOVA

- Performs non-metric multidimensional scaling (NMDS).
- Visualises differences in bird community composition between forest types.
- Tests differences in community composition using PERMANOVA.

### Part 4 – Environmental Associations with Community Composition

- Performs NMDS on saltmarsh vegetation communities.
- Examines environmental associations using environmental vector fitting.
- Produces environmental response surfaces.
- Identifies combinations of environmental variables associated with community composition.

### Example data

- `forest_birds.csv` – bird community data from 17 forest sites.
- `forest_diversity.csv` –  biodiversity, biomass and productivity data from 90 forest plots.
- `saltmarsh.csv` –  vegetation community and environmental data from 419 saltmarsh quadrats.

All datasets are synthetic intended to demonstrate the analytical workflow rather than represent genuine ecological observations.

#### Requirements

- R
- vegan
- corrplot

#### Running the script

Set the working directory to the project folder in RStudio and run the R script.

#### Output

- Hierarchical clustering dendrograms.
- Correlation matrix visualisations.
- PCA biplots.
- Linear regression results.
- NMDS ordination plots.
- PERMANOVA results.
- Environmental vector and response surface plots.

## Acknowledgements

This project was adapted from statistical analysis practicals completed during my MSc in Animal Behaviour and Evolution at Manchester Metropolitan University.