#' A function to calculate true-negative
#' @param reality: the reality
#' @param model: what the model predict
#' 
#' @export



tn <- function(reality, model) {
  sum((reality == FALSE) & (model == FALSE), na.rm = TRUE)
}