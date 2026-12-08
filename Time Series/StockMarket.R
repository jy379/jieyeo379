data <- read.table("StockMarket.dat", header = TRUE)

print(data)
plot(data)

data_singapore <- ts(data$Singapore, start = c(1986, 1, 6), freq = 365)
print(data_singapore)
plot(data_singapore)
plot(decompose(data_singapore))
exp_smooth <- HoltWinters(data_singapore, beta = 0, gamma = 0)
print(exp_smooth$alpha)
plot(exp_smooth)