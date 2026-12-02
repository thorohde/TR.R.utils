# TR.R.utils

Utility functions for R workflows, including caching, downloads, arrays,
missing values, and plotting.

## Installation

Install from a local checkout with:

```r
install.packages("path/to/TR.R.utils", repos = NULL, type = "source")
```

## Examples

```r
library(TR.R.utils)

# Create a named array and inspect its first two rows and columns.
x <- empty_array(list(row = c("a", "b"), col = c("x", "y")), values = 0)
inspect_matrix(x, n = 2)

# Calculate the proportion of missing values and impute them by column.
values <- matrix(c(1, NA, 3, 4), nrow = 2)
na_perc(values)
impute_NAs(values, axis = "cols")

# Cache an expression as an RDS file.
result <- cacheR(mean(1:10), fname = "example")
```

Use `help(package = "TR.R.utils")` to browse the available functions.
