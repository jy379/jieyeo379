data <- read.table("Wine.dat", header = TRUE)

print(data)
plot(data)

data_red <- ts(data$red, start = 1980, freq = 12)
print(data_red)
plot(data_red)
plot(decompose(data_red))
exp_smooth <- HoltWinters(data_red, beta = 0, gamma = 0)
print(exp_smooth)
plot(exp_smooth)