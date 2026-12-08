data <- read.table("USRates.dat", header = TRUE)

print(data)
plot(data)

data_uk <- ts(data$UK, start = 2004, freq = 365)
plot(data_uk)
plot(decompose(data_uk))