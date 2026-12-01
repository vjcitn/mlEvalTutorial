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
- **`distance-concepts`** — Euclidean vs. Mahalanobis distance for
  multivariate data: why correlated, differently-scaled variables can
  mislead Euclidean distance, and how Mahalanobis distance accounts
  for the covariance structure. Also uses the `crabs` dataset.
- **`mnist-distances`** — the same distance concepts applied to images:
  a subset of MNIST `2`s, `3`s, and `8`s at full 28x28 resolution (only
  the number of images is subsampled), explored with an interactive PCA
  scatterplot matrix, and a PCA-based Mahalanobis distance built to
  handle a high-dimensional, small-sample setting where the raw
  covariance matrix cannot be inverted.

## Quick start

Open R or RStudio and run:

```r
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")

remotes::install_github("vjcitn/mlEvalTutorial", upgrade = "never")

learnr::run_tutorial("intro-ml-evaluation", package = "mlEvalTutorial")
# or:
learnr::run_tutorial("kmeans-silhouette-crabs", package = "mlEvalTutorial")
# or:
learnr::run_tutorial("distance-concepts", package = "mlEvalTutorial")
# or:
learnr::run_tutorial("mnist-distances", package = "mlEvalTutorial")
```

`upgrade = "never"` tells `remotes` to install only whichever
dependencies (learnr, shiny, caret, dslabs, tidyverse, ggbeeswarm,
MASS, cluster, GGally, plotly, scales) are **missing**, and to leave
any packages you already have alone — most students will already have
most of these installed, so this step should be fast.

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
# or:
rmarkdown::run("inst/tutorials/distance-concepts/tutorial.Rmd")
# or:
rmarkdown::run("inst/tutorials/mnist-distances/tutorial.Rmd")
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

### `distance-concepts`

- Euclidean distance between multivariate observations, and why it
  treats every variable as equally important and uncorrelated
- Mahalanobis distance, which standardizes by the full covariance
  matrix instead of treating each variable independently
- A worked example on `crabs` where the two metrics disagree about
  which observation is most unusual: a uniformly small crab is
  extreme in Euclidean terms but unremarkable in Mahalanobis terms,
  while a crab with an atypical ratio between two measurements is the
  reverse
- Scale-invariance of Mahalanobis distance vs. Euclidean distance's
  sensitivity to measurement units

### `mnist-distances`

- Treating full-resolution (28x28, 784-pixel) handwritten digit images
  (a 450-image subset of MNIST `2`s, `3`s, and `8`s — only the number
  of images is subsampled, not the pixel grid) as numeric pixel vectors
- Euclidean distance between images, and how it is dominated by total
  ink/stroke thickness rather than digit shape — strongly enough that
  two images of the same digit can end up farther apart than two images
  of different digits
- Visualizing digit images in PCA space: with three digit classes, a
  single PC1-vs-PC2 plot no longer cleanly separates everything, which
  motivates an **interactive scatterplot matrix** (via plotly) across
  several components, plus a simple classifier's accuracy rising
  gradually as more components are added — both showing that the
  separating information is spread across many components, not just
  the first two
- Why a full pixel-space covariance matrix can't be inverted when there
  are more pixels than images, and how restricting to the leading
  principal components gives a practical, well-conditioned
  Mahalanobis-style distance instead
- A worked example (restricted to the `2` images) where the most
  extreme image by raw Euclidean distance is just drawn with heavy ink
  (unremarkable in shape, but visible even in a 4-component PCA plot),
  while a shape-atypical image with ordinary ink is invisible to
  Euclidean distance *and* to any low-dimensional PCA scatterplot, yet
  is a clear outlier by the PCA-based Mahalanobis distance, which
  aggregates many moderate deviations spread across several components
  at once
