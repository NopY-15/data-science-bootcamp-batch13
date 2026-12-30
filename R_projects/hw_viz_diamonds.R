library(ggplot2)
library(dplyr)
# 1. distribution of price
diamonds %>% 
  ggplot(., aes(price)) +
  geom_histogram(bins = 40, fill = "blue", alpha = 0.75) +
  geom_vline(
    xintercept = fivenum(diamonds$price),
    color = "orange", 
    linetype = "dashed",
    linewidth = 1) +
  labs(title = "Distribution of price") +
  theme_minimal()

# 2. numbers of diamond by color
diamonds %>%
  ggplot(., aes(color)) +
  geom_bar(fill = "magenta") +
  labs(title = "Numbers of diamond by color") +
  theme_minimal()

# 3. relation carat vs. price classified by color
set.seed(23)
diamonds %>%
  sample_n(10000) %>%
  ggplot(., aes(x = carat, y = price, color = color)) + 
  geom_point(alpha = 0.75) +
  labs(title = "Relationship between weight and price classified by color") + 
  theme_minimal() +
  facet_wrap(~color, nrow = 2, ncol = 4) + 
  geom_smooth(color = "black")

# 4. proportion of cut in each color
diamonds %>%
  ggplot(., aes(color, fill = cut)) +
  geom_bar(position = "fill") +
  labs(
    title = "Proportion of cut by color",
    y = "proportion"
  ) +
  theme_minimal()

# 5. distribution of price by clarity
diamonds %>%
  ggplot(., aes(x = clarity, y = price)) +
  geom_boxplot() +
  labs(title = "Distribution of price by clarity") +
  theme_minimal()
