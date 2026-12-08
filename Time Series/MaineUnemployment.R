data <- read.table("MaineUnemployment.dat", header = TRUE)
data <- ts(data$unemploy, start = c(1996, 1), freq = 12)

print(data)
plot(data)

comps <- decompose(data)

print(comps$trend)
plot(comps$trend)

print(comps$seasonal)
plot(comps$seasonal)

print(comps$random)
plot(comps$random)

plot(decompose(data))
exp_smooth <- HoltWinters(data, beta = 0, gamma = 0)
plot(exp_smooth)
print(exp_smooth)