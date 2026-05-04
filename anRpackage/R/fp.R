
#' A function to calculate false-positive
#'@param reality: the reality
#' @param model: what the model predict
#' 
#' @export
fp <- function(reality, model) {
  sum((reality == FALSE) & (model == TRUE), na.rm = TRUE)
}

