library(caret)
library(dplyr)

### 0. prepare data
df_src <- read.csv("employee_burnout_attrition.csv")
levels_sort <- c("Junior", "Mid", "Senior", "Lead", "Director")
df <- df_src %>%
  mutate(
    attrition_12m = factor(attrition_12m, levels = c(0,1), 
                           labels = c("No", "Yes")), # change to factor
    department = factor(department), # change to factor
    level = as.integer(factor(level, levels = levels_sort)) # change to ordinal 
  ) %>%
  select(-c(employee_id,attrition_12m)) # drop employee_id

### 1. split data
set.seed(38)
n <- nrow(df)
train_id <- sample(1:n, size = 0.8*n)
train_data <- df[train_id,]
test_data <- df[-train_id,]

### 2. train model
# control resampling technique
ctrl <- trainControl(method = "cv", number = 5)
# first model - use all features
lm_model <- train_data %>% 
  train(
  burnout_score ~ .,
  data = .,
  method = "lm",
  trControl = ctrl
)
# check which columns should be dropped
summary(lm_model)
# new classification model
lm_model_v2 <- train_data %>%
  train(
  burnout_score ~ weekly_hours + overtime_hours + manager_support + autonomy + workload + pto_days_taken + sleep_hours + company_layoffs_recently,
  data = .,
  method = "lm",
  trControl = ctrl
)

### 3. score
test_data <- test_data %>%
  mutate(
  #  pred_score = predict(lm_model, newdata = .), # use all features
    pred_score2 = predict(lm_model_v2, newdata = .) # use specific features
  )

### 4. evaluation
# use all features
paste("RMSE of train set by model 1:", lm_model$results$RMSE)
paste("RMSE of test set by model 1:", RMSE(test_data$pred_score,test_data$burnout_score))
# use only significant features
paste("RMSE of train set by model 2:", lm_model_v2$results$RMSE)
paste("RMSE of test set by model 2:", RMSE(test_data$pred_score2,test_data$burnout_score))
