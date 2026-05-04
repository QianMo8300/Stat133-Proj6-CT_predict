#' function that return a df of tp, tn, fp, fn for a model
#' @param reality the reality
#' @param model the model
#' @export

combo <- function(reality, model) {
  df <- tibble(
    status = c("true_positive", "true_negative", "false_positive","false_negative"),
    model = c(tp(reality, model), tn(reality, model), fp(reality, model), fn(reality, model))
  )
}
