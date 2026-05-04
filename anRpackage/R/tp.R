#' A function to calculate true-positive
#' @param reality: the reality
#' @param model: what the model predict
#' 
#' @export

tp <- function(reality, model) {
  sum((reality == TRUE) & (model == TRUE), na.rm = TRUE)
}