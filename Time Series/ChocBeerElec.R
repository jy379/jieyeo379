data <- read.table("ChocBeerElec.dat", header = TRUE)

print(data)
plot(data)

data_choc <- ts(data$choc, start = 1958, freq = 12)
data_beer <- ts(data$beer, start = 1958, freq = 12)
data_elec <- ts(data$elec, start = 1958, freq = 12)

print(data_choc)
plot(data_choc)
plot(decompose(data_choc))
exp_smooth <- HoltWinters(data_beer, beta = 0, gamma = 0)
plot(exp_smooth)
print(exp_smooth)

print(data_beer)
plot(data_beer)
plot(decompose(data_beer))
exp_smooth <- HoltWinters(data_beer, beta = 0, gamma = 0)
plot(exp_smooth)
print(exp_smooth)

print(data_elec)
plot(data_elec)
plot(decompose(data_elec, type = "additive"))
exp_smooth <- HoltWinters(data_elec, beta = 0, gamma = 0)
print(exp_smooth)
plot(exp_smooth)