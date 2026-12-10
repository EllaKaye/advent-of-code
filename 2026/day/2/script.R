library(aochelpers)
# input <- aoc_input_vector(2, 2026) # uncomment at end, once correct on test input
# also consider aoc_input_data_frame() or aoc_input_matrix(), with view = TRUE

browseURL("https://adventofcode.com/2026/day/2")
# use datapasta addin to copy in test input from the website
# triple-click in test input box in the puzzle to select,
# then choose appropriate paste format from addin
# comment out once ready to run on full input

input <- aoc_input_vector(2, 2026)
input <- strsplit(input, "") |> unlist()

# Part 1 ---------------------------------------------------------------------

# roygbvroygbv

dists <- matrix(
  c(6:1, 1, 6:2, 2:1, 6:3, 3:1, 6:4, 4:1, 6:5, 5:1, 6),
  6,
  6
)
colnames(dists) <- rownames(dists) <- c("r", "o", "y", "g", "b", "v")

from <- "r"
distance <- 0

for (i in seq_along(input)) {
  distance <- distance + dists[from, input[i]]
  from <- input[i]
}

distance

# Part 2 ---------------------------------------------------------------------

# Want all "r" - each contributes 6
# then all "v" - first contributes 5, then the rest contribute 6
# then all "b" - first contributes 5, then the rest contribute 6
# then all "g" - first contributes 5, then the rest contribute 6
# then all "y" - first contributes 5, then the rest contribute 6
# then all "o" - first contributes 5, then the rest contribute 6

tab <- table(input)
tab["b"] * 6
tab["g"] * 6

length(input) * 6 - length(unique(input)) + 1 # not right (was off by one)

length(unique(input)[unique(input) != "r"])

# Want all "r" - each contributes 6
# then all "v" - first contributes 5, then the rest contribute 6
# then all "g" - first contributes 4, then the rest contribute 6
# then all "y" - first contributes 5, then the rest contribute 6
# then all "o" - first contributes 5, then the rest contribute 6

length(input) * 6 - 5

# another approach
fct_input <- factor(input, levels = c("r", "v", "b", "g", "y", "o"))

sorted <- sort(fct_input) |> as.character()

from <- "r"
distance <- 0

for (i in seq_along(sorted)) {
  distance <- distance + dists[from, sorted[i]]
  from <- sorted[i]
}

distance
