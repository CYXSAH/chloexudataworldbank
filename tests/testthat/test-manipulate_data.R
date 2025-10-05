test_that("manipulate_data reshapes and renames correctly", {

  # Create a small test data frame similar to your real data
  test_df <- data.frame(
    Country = c("A", "B"),
    X2000 = c(1, 3),
    X2001 = c(2, 4)
  )

  # Run your function
  result <- manipulate_data(test_df)

  # Check that output has expected columns
  expect_true(all(c("Country", "year") %in% names(result)))

  # Check that 'year' is numeric
  expect_true(is.numeric(result$year))

  # Check that data has been pivoted correctly (4 rows: 2 countries × 2 years)
  expect_equal(nrow(result), 4)

  # Optionally: check that values are as expected
  expect_equal(result[[3]], c(1, 2, 3, 4))
})
