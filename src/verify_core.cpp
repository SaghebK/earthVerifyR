#include <Rcpp.h>
#include <cmath>
using namespace Rcpp;

// [[Rcpp::export]]
double cpp_bias_score(NumericVector forecast, NumericVector reference) {
  if (forecast.size() != reference.size()) {
    stop("forecast and reference must have the same length.");
  }
  double sum_diff = 0.0;
  int n = 0;
  for (int i = 0; i < forecast.size(); ++i) {
    if (!NumericVector::is_na(forecast[i]) && !NumericVector::is_na(reference[i])) {
      sum_diff += (forecast[i] - reference[i]);
      ++n;
    }
  }
  if (n == 0) return NA_REAL;
  return sum_diff / static_cast<double>(n);
}

// [[Rcpp::export]]
double cpp_rmse_score(NumericVector forecast, NumericVector reference) {
  if (forecast.size() != reference.size()) {
    stop("forecast and reference must have the same length.");
  }
  double sum_sq = 0.0;
  int n = 0;
  for (int i = 0; i < forecast.size(); ++i) {
    if (!NumericVector::is_na(forecast[i]) && !NumericVector::is_na(reference[i])) {
      double diff = forecast[i] - reference[i];
      sum_sq += diff * diff;
      ++n;
    }
  }
  if (n == 0) return NA_REAL;
  return std::sqrt(sum_sq / static_cast<double>(n));
}
