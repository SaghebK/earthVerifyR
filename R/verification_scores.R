#' Compute bias between forecast and reference vectors using Rcpp
#'
#' @param forecast Numeric vector of forecast values.
#' @param reference Numeric vector of reference/observation values.
#' @return Numeric scalar mean bias (`mean(forecast - reference)`), ignoring `NA`.
#' @export
bias_score <- function(forecast, reference) {
  cpp_bias_score(as.numeric(forecast), as.numeric(reference))
}

#' Compute RMSE between forecast and reference vectors using Rcpp
#'
#' @param forecast Numeric vector of forecast values.
#' @param reference Numeric vector of reference/observation values.
#' @return Numeric scalar root-mean-square error, ignoring `NA`.
#' @export
rmse_score <- function(forecast, reference) {
  cpp_rmse_score(as.numeric(forecast), as.numeric(reference))
}
