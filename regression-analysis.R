# 1) Load Data
data <- read.csv("data/day.csv")

# 2) Preview data
head(data)
dim(data)
str(data)

# 3) Summary data
summary(data)
colSums(is.na(data))

# 4) Select Variables for Correlation Analysis

numeric_data <- data[, c(
  "temp",
  "atemp",
  "hum",
  "windspeed",
  "casual",
  "registered",
  "cnt"
)]

head(numeric_data)
str(numeric_data)
dim(numeric_data)

# 5) Calculate Correlation Matrix
correlation_matrix <- cor(numeric_data)
round(correlation_matrix, 3)

# 6) Correlation Heatmap

library(corrplot)

corrplot(
  correlation_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45,
  diag = FALSE
)

# 7) Linear Regression
model_temp <- lm(cnt ~ temp, data = data)

summary(model_temp)

plot(
  data$temp,
  data$cnt,
  xlab = "Normalized Temperature",
  ylab = "Daily Rentals",
  main = "Daily Rentals vs. Temperature",
  pch = 19,
  col = "gray"
)

abline(model_temp, col = "red", lwd = 2)

model_weather <- lm(
  cnt ~ temp + hum + windspeed,
  data = data
)

summary(model_weather)

model_full <- lm(
  cnt ~ temp + hum + windspeed +
    factor(season) +
    factor(weathersit) +
    factor(workingday) +
    factor(yr),
  data = data
)

summary(model_full)

AIC(model_temp, model_weather, model_full)

model_step <- step(
  model_full,
  direction = "both",
  trace = 1
)

summary(model_step)

AIC(model_full)
AIC(model_step)

par(mfrow = c(2, 2))
plot(model_full)
par(mfrow = c(1, 1))

#Residuals vs Fitted is linear, so a linear model captures the relationship properly
#The tails may not be normally distributed but the rest is
#The red line is mostly linear so this has low homoscedascity
#No Cook's distances with large leverages that influence the predictor values (just one at 0.15)