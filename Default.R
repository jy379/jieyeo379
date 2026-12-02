# install.packages("openxlsx")
library(openxlsx)

data_path <- "Datasets/Default.xlsx"
data <- read.xlsx(data_path)

print(head(data))

data["default"] <- +(data["default"] == "Yes")
data["student"] <- +(data["student"] == "Yes")

print(head(data))
print(class(data))
print(dim(data))
print(colnames(data))

model <- glm(default ~ balance, family = "binomial", data = data)
options(scipen=999)
print(summary(model))

model <- glm(default ~ student, family = "binomial", data = data)
options(scipen=999)
print(summary(model))

model <- glm(default ~ balance + income + student, family = "binomial", data = data)
options(scipen=999)
print(summary(model))