#' change all 91, 92 to NA


#' @param df A dataframe
#' @export


to_na <- function(df) {
  df <- mutate(df, 
    across(
      .cols = everything(),
      .fns = ~ case_when (
        .x == "91" ~ NA,
        .x == "92" ~ NA,
        TRUE ~ .x
      )
    )
  )
} 
 