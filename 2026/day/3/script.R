library(aochelpers)
# input <- aoc_input_vector(3, 2026) # uncomment at end, once correct on test input
# also consider aoc_input_data_frame() or aoc_input_matrix(), with view = TRUE

input <- aoc_input_matrix(3, 2026)

browseURL("https://adventofcode.com/2026/day/3")
# use datapasta addin to copy in test input from the website
# triple-click in test input box in the puzzle to select,
# then choose appropriate paste format from addin
# comment out once ready to run on full input

input <- matrix(
  c(
    "#",
    ".",
    ".",
    ".",
    "#",
    rep(".", 5),
    ".",
    ".",
    "#",
    ".",
    "#",
    rep(".", 5),
    "#",
    ".",
    "#",
    ".",
    "#"
  ),
  nrow = 5,
  byrow = TRUE
)

# Part 1 ---------------------------------------------------------------------
# don't worry about out of bounds indices here, will take care of that later
# n is length of square side
get_vertices <- function(mat, i, j, n) {
  m <- n - 1
  c(mat[i, j], mat[i + m, j], mat[i, j + m], mat[i + m, j + m])
}

get_vertices(input, 4, 4, 2)

is_square <- function(vertices) {
  all(vertices == "#")
}

input |>
  get_vertices(1, 1, 5) |>
  is_square()

# check input is square
nrow(input) == ncol(input)
N <- nrow(input)

# check all squares for a fixed n (here, 2)
n <- 5
squares <- 0
for (i in 1:(N - n + 1)) {
  for (j in 1:(N - n + 1)) {
    squares <- squares + is_square(get_vertices(input, i, j, n))
  }
}
squares

# now loop over square sizes
squares <- 0
for (n in 2:N) {
  for (i in 1:(N - n + 1)) {
    for (j in 1:(N - n + 1)) {
      squares <- squares + is_square(get_vertices(input, i, j, n))
    }
  }
}
squares

# Part 2 ---------------------------------------------------------------------

# Get all squares of size n rotated clockwise from i, j
