library(aochelpers)
input <- aoc_input_vector(11, 2026, "test_input") # uncomment at end, once correct on test input
# also consider aoc_input_data_frame() or aoc_input_matrix(), with view = TRUE

browseURL("https://adventofcode.com/2026/day/11")
# use datapasta addin to copy in test input from the website
# triple-click in test input box in the puzzle to select,
# then choose appropriate paste format from addin
# comment out once ready to run on full input

# Part 1 ---------------------------------------------------------------------
input <- strsplit(input, "if")

acc <- 2026
for (i in seq_along(input)) {
  # RHS only evaluates if length(input[[i]]) != 1, i.e. if 2, so the indexing is safe
  if (length(input[[i]]) == 1 || eval(str2lang(input[[i]][2]))) {
    eval(str2lang(input[[i]][1]))
  }
}
acc
# Part 2 ---------------------------------------------------------------------

acc <- 412
for (i in seq_along(input)) {
  # RHS only evaluates if length(input[[i]]) != 1, i.e. if 2, so the indexing is safe
  if (length(input[[i]]) == 1 || eval(str2lang(input[[i]][2]))) {
    eval(str2lang(input[[i]][1]))
  }
}
acc
input

code <- sapply(input, \(x) x[1])
library(readr)
parse_number(code) |> sum()
