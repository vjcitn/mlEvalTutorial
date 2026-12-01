# Not run as part of the tutorial. Documents how mnist_2_8.rds was built,
# starting from dslabs::read_mnist() (a ~24MB download, cached locally by
# dslabs after the first call). Re-running requires the dslabs package.
#
# Produces 150 examples each of handwritten digits "2" and "8", downsampled
# from the original 28x28 pixel grid to 14x14 by 2x2 block-averaging, so
# that each image is a 196-dimensional numeric vector with a manageable
# sample-size-to-dimension ratio for covariance-based distance metrics.

library(dslabs)
set.seed(2026)

d <- read_mnist(download = FALSE)
imgs <- rbind(d$train$images, d$test$images)
labs <- c(d$train$labels, d$test$labels)

n_each <- 150
sel <- c(
  sample(which(labs == 2), n_each),
  sample(which(labs == 8), n_each)
)

X28 <- imgs[sel, ]
y <- labs[sel]

downsample <- function(vec784) {
  m <- matrix(vec784, nrow = 28, ncol = 28, byrow = TRUE)
  m14 <- matrix(0, 14, 14)
  for (i in 1:14) {
    for (j in 1:14) {
      block <- m[(2 * i - 1):(2 * i), (2 * j - 1):(2 * j)]
      m14[i, j] <- mean(block)
    }
  }
  as.vector(t(m14))
}

X14 <- t(apply(X28, 1, downsample))
colnames(X14) <- paste0("p", 1:196)

mnist_2_8 <- data.frame(label = factor(y), X14)
saveRDS(mnist_2_8, "mnist_2_8.rds")
