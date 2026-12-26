test_that("ccc measures agreement, including location and scale", {
  expect_equal(ccc(1:3, 1:3), 1)
  expect_equal(ccc(1:3, 3:1), -1)
  expect_equal(ccc(1:3, 2:4), 4 / 7)
  expect_equal(ccc(-1:1, 2 * (-1:1)), 0.8)
  expect_equal(ccc(c(1, 1, 3), c(1, 3, 1)), -0.5)
})

test_that("ccc handles constant and single observations", {
  expect_true(is.nan(ccc(1, 1)))
  expect_equal(ccc(1, 2), 0)
  expect_equal(ccc(rep(1, 3), 1:3), 0)
  expect_equal(ccc(1:3, rep(1, 3)), 0)
  expect_equal(ccc(c(1, 1), c(2, 2)), 0)
  expect_equal(ccc(c(1, 1), c(1, 1), na_value = -2), -2)
})

test_that("ccc is symmetric and invariant under common shifts and rescaling", {
  x = c(0, 1, 2)
  y = c(1, 2, 3)
  expect_equal(ccc(x, y), ccc(y, x))
  expect_equal(ccc(x + 1e15, y + 1e15), 4 / 7)
  expect_equal(ccc(x * 1e-200, y * 1e-200), 4 / 7)
  expect_equal(ccc(x * 1e200, y * 1e200), 4 / 7)
  z = c(-1, 1) * .Machine$double.xmax
  expect_equal(ccc(z, -z), -1)
})

test_that("ccc validates regression inputs", {
  expect_error(ccc(numeric(), numeric()))
  expect_error(ccc(1:3, 1:2))
  expect_error(ccc(1:3, letters[1:3]))
  expect_error(ccc(1:3, 1:3, na_value = "missing"))
  for (bad in c(NA_real_, NaN, Inf, -Inf)) {
    expect_error(ccc(c(1, bad), 1:2))
    expect_error(ccc(1:2, c(1, bad)))
  }
})
