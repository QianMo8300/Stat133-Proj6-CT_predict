#' A function to calculate false-negative
#' @param reality: the reality
#' @param model: what the model predict
#' 
#' 
#' @export
fn <- function(reality, model) {
  sum((reality == TRUE) & (model == FALSE), na.rm = TRUE)
}
