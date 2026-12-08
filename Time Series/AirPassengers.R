data <- AirPassengers

print(data)
plot(data)

# comps <- decompose(data)
# 
# print(comps$trend)
# plot(comps$trend)
# 
# print(comps$seasonal)
# plot(comps$seasonal)
# 
# print(comps$random)
# plot(comps$random)

# plot(decompose(data))

# exp_smooth <- HoltWinters(data, beta = 0, gamma = 0)
# plot(exp_smooth)
# print(exp_smooth)

hw_smooth <- HoltWinters(data, seasonal = "multiplicative")
plot(hw_smooth)
print(hw_smooth)
hw_predict <- predict(hw_smooth, n.ahead = 4 * 12)
ts.plot(data, hw_predict, lty = 1:2)