library(aochelpers)
input <- aoc_input_vector(5, 2026) # uncomment at end, once correct on test input
# also consider aoc_input_data_frame() or aoc_input_matrix(), with view = TRUE

browseURL("https://adventofcode.com/2026/day/5")
# use datapasta addin to copy in test input from the website
# triple-click in test input box in the puzzle to select,
# then choose appropriate paste format from addin
# comment out once ready to run on full input

# for example
app9 <- function(x) x * 10 + 9
mult9 <- function(x) x * 9
div2 <- function(x) floor(x / 2)
one_nine <- function(x) {
  chars <- unlist(strsplit(as.character(x), ""))
  chars[chars == "1"] <- "9"
  as.integer(paste(chars, collapse = ""))
}
oct <- function(x) {
  x |>
    as.octmode() |>
    strtoi(base = 10)
}
bksp <- function(x) floor(x / 10)

# functions for my input
# "[7] [*5] [1->9] [/3] [oct] [0->5] [9] [*9] [bksp]"
app7 <- function(x) x * 10 + 7
mult5 <- function(x) x * 5
one_nine <- function(x) {
  chars <- unlist(strsplit(as.character(x), ""))
  chars[chars == "1"] <- "9"
  as.integer(paste(chars, collapse = ""))
}
div3 <- function(x) floor(x / 3)
oct <- function(x) {
  x |>
    as.octmode() |>
    strtoi(base = 10)
}
zero_five <- function(x) {
  chars <- unlist(strsplit(as.character(x), ""))
  chars[chars == "0"] <- "5"
  as.integer(paste(chars, collapse = ""))
}
app9 <- function(x) x * 10 + 9
mult9 <- function(x) x * 9
bksp <- function(x) floor(x / 10)

# use funs themselves

#funs <- c(app9, mult9, div2, one_nine, oct, bksp)
funs <- c(app7, mult5, one_nine, div3, oct, zero_five, app9, mult9, bksp)
n <- length(funs)
one_fun <- data.frame(f1 = 1:n, f2 = NA, f3 = NA)
two_funs <- expand.grid(f1 = 1:n, f2 = 1:n)
two_funs$f3 <- NA
three_funs <- expand.grid(f1 = 1:n, f2 = 1:n, f3 = 1:n)
all_combs <- rbind(one_fun, two_funs, three_funs)

# Part 1 ---------------------------------------------------------------------

## Iterative function application:
# Example from ?Reduce
Funcall <- function(f, ...) f(...)
## Compute log(exp(acos(cos(0))))
#Reduce(Funcall, list(log, exp, acos, cos), 0, right = TRUE)

apply_funs <- function(idx) {
  fns <- funs[idx[!is.na(idx)]]
  Reduce(Funcall, fns, 0, right = TRUE)
}

apply(all_combs, 1, apply_funs) |> unique() |> sum()
# Part 2 ---------------------------------------------------------------------
