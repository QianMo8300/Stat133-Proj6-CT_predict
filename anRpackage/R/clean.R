#' Clean other things in the dataframe
#' Including rename, change to bool, add age-in-year


#' @param df A dataframe
#' 
#' @export
clean <- function(df) {
  df <- df|> 
    rename(
    clavicle_trauma = Clav
  ) |>  
    mutate(ciTBI = case_when(
    PosIntFinal == 1 ~ TRUE,
    PosIntFinal == 0 ~ FALSE
  ))|> 
    mutate(Age = round(AgeInMonth / 12))
} 
