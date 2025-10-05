#' Maternal Mortality Data (World Bank)
#'
#' This dataset contains maternal mortality ratios for countries around the world,
#' as reported by the World Bank. It can be used to demonstrate data cleaning,
#' visualization, and analysis functions in this package.
#'
#' @docType data
#'
#' @usage data(maternal_mortality)
#'
#' @format A data frame with observations by country and year.
#' \describe{
#'   \item{Country}{Country name}
#'   \item{Country_Code}{Three-letter ISO country code}
#'   \item{Year}{Year of observation}
#'   \item{Maternal_Mortality_Ratio}{Maternal mortality ratio (per 100,000 live births)}
#' }
#'
#' @source \url{https://data.worldbank.org/indicator/SH.STA.MMRT}
#'
#' @examples
#' data(maternal_mortality)
#' head(maternal_mortality)
"maternal_mortality"
