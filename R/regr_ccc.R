#' @title Lin's Concordance Correlation Coefficient
#'
#' @details
#' Lin's concordance correlation coefficient measures agreement between truth and response.
#' It penalizes differences in location and scale as well as imperfect correlation.
#' For truth \eqn{t} and response \eqn{r}, the coefficient is
#' \deqn{
#'   \frac{2\operatorname{cov}(t,r)}{\operatorname{var}(t) + \operatorname{var}(r) + (\bar t - \bar r)^2}.
#' }
#' The covariance and both variances use the population divisor \eqn{n}.
#' If both vectors are constant and equal, the denominator is zero and the measure returns `na_value`.
#' If only one vector is constant or the constants differ, the coefficient is zero.
#'
#' @templateVar mid ccc
#' @template regr_template
#'
#' @references
#' `r format_bib("lin_1989")`
#'
#' @inheritParams regr_params
#' @template regr_example
#' @export
ccc = function(truth, response, na_value = NaN, ...) {
  assert_regr(truth, response = response, na_value = na_value)

  # Shift same-sign inputs before scaling to retain small differences at large offsets.
  lo = min(truth, response)
  hi = max(truth, response)
  if (lo == hi) {
    return(na_value)
  }
  origin = max(min(hi, 0), lo)
  scale = max(hi - origin, origin - lo)
  x = (truth - origin) / scale
  y = (response - origin) / scale
  mx = mean(x)
  my = mean(y)
  x = x - mx
  y = y - my
  2 * mean(x * y) / (mean(x^2) + mean(y^2) + (mx - my)^2)
}

#' @include measures.R
add_measure(ccc, "Lin's Concordance Correlation Coefficient", "regr", -1, 1, FALSE)
