data_path <- "Datasets/SMarket.csv"
data <- read.csv(data_path)

print(head(data))
data["Direction"] <- +(data["Direction"] == "Up")
print(head(data))

print(class(data))
print(dim(data))
print(colnames(data))

model <- glm(Direction ~ Lag1 + Lag2 + Lag3 + Lag4 + Lag5 + Volume, data = data, family = "binomial")
print(summary(model))

cat("Separating into train and test sets by year\n\n")

data_train <- subset(data, Year < 2005)
data_test <- subset(data, Year == 2005)
cat(dim(data_train), "\n")
cat(dim(data_test), "\n\n")

cat("Training logistic regression model on train set (data from before 2005)\n")

model <- glm(Direction ~ Lag1 + Lag2 + Lag3 + Lag4 + Lag5 + Volume, data = data_train, family = "binomial")
print(summary(model))

Y_train_hat_proba <- predict(model, data_train, type = "response")
Y_train_hat <- +(Y_train_hat_proba > 0.5)
Y_train <- data_train["Direction"]

cat("Train accuracy = ", 1-sum(abs(Y_train_hat - Y_train)) / dim(Y_train)[1], "\n")

a = (Y_train_hat == 0 & Y_train == 0)
b = (Y_train_hat == 0 & Y_train == 1)
c = (Y_train_hat == 1 & Y_train == 0)
d = (Y_train_hat == 1 & Y_train == 1)
A = sum(a)
B = sum(b)
C = sum(c)
D = sum(d)
cat("Train confusion matrix\n")
cat(A, B, "\n")
cat(C, D, "\n\n")

cat("Testing logistic regression model on test set (data from 2005)\n")

Y_test_hat_proba <- predict(model, data_test, type = "response")
Y_test_hat <- +(Y_test_hat_proba > 0.5)
Y_test <- data_test["Direction"]

cat("Test accuracy = ", 1-sum(abs(Y_test_hat - Y_test)) / dim(Y_test)[1], "\n")

a = (Y_test_hat == 0 & Y_test == 0)
b = (Y_test_hat == 0 & Y_test == 1)
c = (Y_test_hat == 1 & Y_test == 0)
d = (Y_test_hat == 1 & Y_test == 1)
A = sum(a)
B = sum(b)
C = sum(c)
D = sum(d)
cat("Test confusion matrix\n")
cat(A, B, "\n")
cat(C, D, "\n")
# print((A+D)/(A+B+C+D))