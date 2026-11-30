# mlEvalTutorial

An interactive [learnr](https://rstudio.github.io/learnr/) tutorial
(~30 minutes) on the basic vocabulary of supervised machine learning
and performance metrics — overall accuracy, confusion matrices,
sensitivity/specificity, the F1/F-beta score, ROC and precision-recall
curves, prevalence effects, and mean squared error. It uses the
`heights` dataset from the **dslabs** package.

## Quick start

Open R or RStudio and run:

```r
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")

remotes::install_github("vjcitn/mlEvalTutorial", upgrade = "never")

learnr::run_tutorial("intro-ml-evaluation", package = "mlEvalTutorial")
```

`upgrade = "never"` tells `remotes` to install only whichever
dependencies (learnr, shiny, caret, dslabs, tidyverse, ggbeeswarm) are
**missing**, and to leave any packages you already have alone — most
students will already have most of these installed, so this step
should be fast.

The tutorial opens in your browser (or the RStudio Viewer pane).

## If you need to clone the repository instead

Some environments (e.g. no internet access to GitHub from within R,
or you want to inspect/edit the tutorial first) call for cloning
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

Alternatively, without installing the package at all, you can run the
tutorial file directly:

```r
if (!requireNamespace("rmarkdown", quietly = TRUE)) install.packages("rmarkdown")

rmarkdown::run("inst/tutorials/intro-ml-evaluation/tutorial.Rmd")
```

## Contents

The tutorial covers:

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
