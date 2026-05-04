## Code for Kaggle competition (part 7)

# Load Data

library(Proj6)
library(tidyverse)
library(readr)

raw_df <- read.csv("data/test.csv")

clean_df <- raw_df |>
  mutate(
    clavicle_trauma = 0,
    PosIntFinal = 0,
    Age = 0,
    .id = row_number()
    )

# new_log_preds <- predict(log_fit, new_data = clean_df, type = "class")

log_probs <- predict(log_fit, new_data = clean_df, type = "prob")  

threshold <- 0.22

new_log_preds <- log_probs |>
  mutate(
    .pred_class =  ifelse(log_probs$.pred_TRUE >= threshold, TRUE, FALSE) ,
    .id = clean_df$.id
  )


final_output <- clean_df |>
  select(id) |>                     # keep only the id column
  bind_cols(new_log_preds |>            # add the predictions
              rename(target_feature = .pred_class)) |>
  mutate(
    target_feature = ifelse(target_feature == TRUE, 1, 0)
  )

write.csv(final_output |> select(id, target_feature),
          "data/my_predictions.csv",
          row.names = FALSE)
  