#' Manipulate a dataset by reshaping and renaming columns
#'
#' This function reads a CSV file from the `data/original/` directory, reshapes
#' columns starting with "X" into a long format, and cleans up the year column.
#'
#' @param name A string. The base filename (without ".csv") of the dataset to read.
#'
#' @return A data frame in long format.
#' @export
#'
#' @examples
#' \dontrun{
#' manipulate_data("airlines")
#' }
manipulate_data <- function(data) {
  data %>%
    pivot_longer(
      cols = starts_with("X"),
      names_to = "Year",
      values_to = name
    ) %>%
    mutate(Year = as.numeric(sub("^X", "", Year))) %>%
    rename(year = Year)
}
