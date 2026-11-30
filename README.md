# mlEvalTutorial

A collection of interactive [learnr](https://rstudio.github.io/learnr/)
tutorials (~30 minutes each) on machine learning topics:

- **`intro-ml-evaluation`** — the basic vocabulary of supervised
  machine learning and performance metrics: overall accuracy,
  confusion matrices, sensitivity/specificity, the F1/F-beta score,
  ROC and precision-recall curves, prevalence effects, and mean
  squared error. Uses the `heights` dataset from **dslabs**.
- **`kmeans-silhouette-crabs`** — using k-means and silhouette width
  to choose a number of clusters, and how PCA re-expression of
  correlated anatomical measurements changes what the clusters find.
  Uses the `crabs` dataset from **MASS**.

## Quick start

Open R or RStudio and run:

```r
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")

remotes::install_github("vjcitn/mlEvalTutorial", upgrade = "never")

learnr::run_tutorial("intro-ml-evaluation", package = "mlEvalTutorial")
# or:
learnr::run_tutorial("kmeans-silhouette-crabs", package = "mlEvalTutorial")
```

`upgrade = "never"` tells `remotes` to install only whichever
dependencies (learnr, shiny, caret, dslabs, tidyverse, ggbeeswarm,
MASS, cluster) are **missing**, and to leave any packages you already
have alone — most students will already have most of these installed,
so this step should be fast.

To see everything available in the package:

```r
learnr::available_tutorials(package = "mlEvalTutorial")
```

Each tutorial opens in your browser (or the RStudio Viewer pane).

## If you need to clone the repository instead

Some environments (e.g. no internet access to GitHub from within R,
or you want to inspect/edit a tutorial first) call for cloning
directly:

```bash
git clone https://github.com/vjcitn/mlEvalTutorial.git
cd mlEvalTutorial
```

Then, from R, with the working directory set to the cloned folder:

```r
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")

remotes::install_local(".", upgrade = "never")

learnr::run_tutorial("intro-ml-evaluation", package = "mlEvalTutorial")
```

Alternatively, without installing the package at all, you can run a
tutorial file directly:

```r
if (!requireNamespace("rmarkdown", quietly = TRUE)) install.packages("rmarkdown")

rmarkdown::run("inst/tutorials/intro-ml-evaluation/tutorial.Rmd")
# or:
rmarkdown::run("inst/tutorials/kmeans-silhouette-crabs/tutorial.Rmd")
```

## Contents

### `intro-ml-evaluation`

- Exploratory beeswarm plots of height, overall and stratified by sex
- Training vs. test sets, and why tuning must stay on the training set
- Overall accuracy, and where it can mislead
- The confusion matrix, sensitivity, and specificity
- Balanced accuracy and the F1 / F-beta score
- ROC and precision-recall curves
- Why prevalence in the deployment setting affects precision
- Mean squared error (MSE) and RMSE for continuous outcomes

It accompanies the "Machine Learning" and "Performance Metrics"
chapters of an introductory data science textbook.

### `kmeans-silhouette-crabs`

- Exploratory plots of the five anatomical measurements in `crabs`,
  and why they are all highly correlated (allometric growth/size)
- K-means clustering on the (scaled) raw measurements
- Using average silhouette width to choose a number of clusters
- PCA on log-transformed measurements, and interpreting the first
  principal component as an overall-size axis
- Re-clustering on the remaining ("shape") components, which recovers
  the four known species-by-sex groups almost perfectly — even though
  this solution does not have the highest average silhouette width
- The general lesson: a dominant nuisance factor can mislead both
  distance-based clustering and silhouette-based model selection,
  and re-expressing the data can reveal subtler structure
