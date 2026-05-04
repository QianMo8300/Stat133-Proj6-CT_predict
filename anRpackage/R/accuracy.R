#' function to calculate accuracy
#' @export
accuracy <- function(reality, model) {
  TP <- tp(reality, model)
  TN <- tn(reality, model)
  FP <- fp(reality, model)
  FN <- fn(reality, model)
  (TP+TN)/(TP+TN+FP+FN)
}

