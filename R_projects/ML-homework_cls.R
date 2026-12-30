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
  select(-c(employee_id, burnout_score)) # drop employee_id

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
glm_model <- train_data %>%
  train(
  attrition_12m ~ .,
  data = .,
  method = "glm",
  trControl = ctrl
)
# check which columns should be dropped
summary(glm_model)
# new classification model
glm_model_v2 <- train(
  attrition_12m ~ . - (department + team_size + weekly_hours),
  data = train_data,
  method = "glm",
  metric = "Accuracy",
  trControl = ctrl
)
glm_model_v2 <- train_data %>% 
  train(
  attrition_12m ~ tenure_years + manager_support + autonomy + workload + salary_percentile + company_layoffs_recently,
  data = .,
  method = "glm",
  trControl = ctrl
)

### 3. score
threshold <- 0.5
train_data <- train_data %>%
  mutate(
    # use all features
    prob1 = predict(glm_model, newdata = ., type = "prob")$Yes,
    pred1 = ifelse(prob1 >= threshold, "Yes", "No"),
    # use specific features
    prob2 = predict(glm_model_v2, newdata = ., type = "prob")$Yes,
    pred2 = ifelse(prob2 >= threshold, "Yes", "No")
  )
test_data <- test_data %>%
  mutate(
    # use all features
    prob1 = predict(glm_model, newdata = ., type = "prob")$Yes,
    pred1 = ifelse(prob1 >= threshold, "Yes", "No"),
    # use specific features
    prob2 = predict(glm_model_v2, newdata = ., type = "prob")$Yes,
    pred2 = ifelse(prob2 >= threshold, "Yes", "No")
  )

### 4. evaluation
# use all features
paste("Accuracy of train set by model 1:", mean(train_data$pred1 == train_data$attrition_12m))
paste("Accuracy of test set by model 1:", mean(test_data$pred1 == test_data$attrition_12m))
# use specific features
paste("Accuracy of train set by model 2:", mean(train_data$pred2 == train_data$attrition_12m))
paste("Accuracy of test set by model 2:", mean(test_data$pred2 == test_data$attrition_12m))
