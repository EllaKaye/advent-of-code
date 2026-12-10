library(aochelpers)
input <- aoc_input_vector(1, 2026, mode = "numeric") # uncomment at end, once correct on test input
# also consider aoc_input_data_frame() or aoc_input_matrix(), with view = TRUE

browseURL("https://adventofcode.com/2026/day/1")
# use datapasta addin to copy in test input from the website
# triple-click in test input box in the puzzle to select,
# then choose appropriate paste format from addin
# comment out once ready to run on full input

# input <-

# Part 1 ---------------------------------------------------------------------

input |>
  table() |>
  sort(decreasing = TRUE, partial = 1:3) |>
  head(3) |>
  names() |>
  as.integer() |>
  prod()

library(tidyverse)

input_df <- tibble(id = input)

input_df |>
  count(id) |>
  arrange(desc(n)) |>
  slice(1:3) |>
  summarise(prod = prod(id))

# Part 2 ---------------------------------------------------------------------

input |>
  table() |>
  sort(partial = 1:3) |>
  head(3) |>
  names() |>
  as.integer() |>
  prod()

input_df |>
  count(id) |>
  arrange(n) |>
  slice(1:3) |>
  summarise(prod = prod(id))
