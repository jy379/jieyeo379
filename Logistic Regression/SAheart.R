library(nnet)
library(caret)

data_path <- "../Datasets/SAheart.csv"
data <- read.csv(data_path)

print(head(data))

data["famhist"] <- +(data["famhist"] == "Present")
print(head(data))
print(dim(data))
print(colnames(data))

model <- multinom(chd ~ sbp + tobacco + ldl + famhist + obesity + alcohol + age, data = data)
print(summary(model))
Yhat <- predict(model, data)
confusion_matrix <- confusionMatrix(Yhat, factor(data$chd))
print(confusion_matrix)

model <- multinom(chd ~ tobacco + ldl + famhist + age, data = data)
print(summary(model))
Yhat <- predict(model, data)
confusion_matrix <- confusionMatrix(Yhat, factor(data$chd))
print(confusion_matrix)