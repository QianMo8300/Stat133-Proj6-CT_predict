#' function to calculate recall
#' 
#' @export
recall <- function(reality, model) {
  TP <- tp(reality, model)
  TN <- tn(reality, model)
  FP <- fp(reality, model)
  FN <- fn(reality, model)
  TP/(TP+FN)
}