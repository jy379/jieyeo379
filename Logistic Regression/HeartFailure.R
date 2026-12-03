data_path <- "Datasets/heart_failure_data.csv"
data <- read.csv(data_path)

print(head(data))
print(dim(data))

model <- glm(HF ~ EF, data = data, family = "binomial")
print(summary(model))

library(nnet)
#install.packages("caret")
library(caret)

data_path <- "Datasets/heart_failure_data_complete.csv"
data <- read.csv(data_path)

print(head(data))
print(dim(data))
print("Value counts of heart failure classes")
print(table(data$HF))

model <- multinom(HF ~ EF + GLS, data = data)
print(summary(model))
Yhat <- predict(model, data = data)
conf_matrix <- confusionMatrix(factor(data$HF), factor(Yhat))
print(conf_matrix)

model <- multinom(HF ~ EF + QRS, data = data)
print(summary(model))
Yhat <- predict(model, data = data)
conf_matrix <- confusionMatrix(factor(data$HF), factor(Yhat))
print(conf_matrix)