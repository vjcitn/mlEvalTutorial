# Not run as part of the tutorial. Documents how mnist_digits.rds was built,
# starting from dslabs::read_mnist() (a ~24MB download, cached locally by
# dslabs after the first call). Re-running requires the dslabs package.
#
# Produces 150 examples each of handwritten digits "2", "3", and "8", at the
# original 28x28 pixel resolution (784-dimensional numeric vectors). Only the
# number of images is subsampled, not the pixel grid. Digit "2" is sampled
# first, so its 150 images (and their row order) are identical to the earlier
# two-digit (2 vs. 8) version of this dataset.

library(dslabs)
set.seed(2026)

d <- read_mnist(download = FALSE)
imgs <- rbind(d$train$images, d$test$images)
labs <- c(d$train$labels, d$test$labels)

n_each <- 150
digits <- c(2, 3, 8)
sel <- unlist(lapply(digits, function(k) sample(which(labs == k), n_each)))

X <- imgs[sel, ]
y <- labs[sel]
colnames(X) <- paste0("p", 1:784)

mnist_digits <- data.frame(label = factor(y), X)
saveRDS(mnist_digits, "mnist_digits.rds")
