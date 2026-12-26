#' @title Nominal Krippendorff's Alpha
#'
#' @details
#' Treats the two label vectors as interchangeable raters with complete nominal ratings.
#' Observed disagreement is the fraction of items with different labels.
#' Expected disagreement is the probability of drawing different labels without replacement
#' from the pooled ratings. The measure is one minus the ratio of these two disagreements.
#'
#' @note Returns `na_value` when all pooled ratings have the same label.
#' @templateVar mid kripp_alpha
#' @template classif_template
#' @inheritParams classif_params
#' @template classif_example
#' @export
kripp_alpha = function(truth, response, na_value = NaN, ...) {
  assert_classif(truth, response = response, na_value = na_value)
  n = 2 * length(truth)
  counts = as.double(tabulate(truth, nlevels(truth))) + tabulate(response, nlevels(truth))
  different = sum(counts * (n - counts))
  if (different == 0) {
    return(na_value)
  }
  1 - 2 * sum(truth != response) * (n - 1) / different
}

#' @include measures.R
add_measure(kripp_alpha, "Nominal Krippendorff's Alpha", "classif", -1, 1, FALSE)
