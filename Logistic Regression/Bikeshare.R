# install.packages("fastDummies")
library(fastDummies)

data_path <- "Bikeshare.csv"
data <- read.csv(data_path)
print(head(data))

cloudy_misty <- ifelse(data$weathersit == 'cloudy/misty', 1, 0)
light_rain_snow <- ifelse(data$weathersit == 'light rain/snow', 1, 0)
heavy_rain_snow <- ifelse(data$weathersit == 'heavy rain/snow', 1, 0)

data["cloudy_misty"] = cloudy_misty
data["light_rain_snow"] = light_rain_snow
data["heavy_rain_snow"] = heavy_rain_snow

data <- dummy_cols(data, select_columns = "mnth")
data <- dummy_cols(data, select_columns = "hr")
print(colnames(data))

model <- glm(bikers ~ workingday + temp + cloudy_misty + light_rain_snow + heavy_rain_snow
             + mnth_Jan + mnth_Feb + mnth_March + mnth_April + mnth_May + mnth_June
             + mnth_July + mnth_Aug + mnth_Sept + mnth_Oct + mnth_Nov + mnth_Dec
             + hr_0 + hr_1 + hr_2 + hr_3 + hr_4 + hr_5 + hr_6 + hr_7 + hr_8 + hr_9 + hr_10 + hr_11
             + hr_12 + hr_13 + hr_14 + hr_15 + hr_16 + hr_17 + hr_18 + hr_19 + hr_20 + hr_21 + hr_22 + hr_23, data = data, family = poisson)

model <- glm(bikers ~ workingday + temp + cloudy_misty + light_rain_snow + heavy_rain_snow
             + mnth_Feb + mnth_March + mnth_April + mnth_May + mnth_June
             + mnth_July + mnth_Aug + mnth_Sept + mnth_Oct + mnth_Nov + mnth_Dec
             + hr_1 + hr_2 + hr_3 + hr_4 + hr_5 + hr_6 + hr_7 + hr_8 + hr_9 + hr_10 + hr_11
             + hr_12 + hr_13 + hr_14 + hr_15 + hr_16 + hr_17 + hr_18 + hr_19 + hr_20 + hr_21 + hr_22 + hr_23, data = data, family = poisson)

model <- glm(bikers ~ workingday + temp + cloudy_misty + light_rain_snow + heavy_rain_snow
             + mnth_Jan + mnth_Feb + mnth_March + mnth_April + mnth_May + mnth_June
             + mnth_July + mnth_Aug + mnth_Sept + mnth_Oct + mnth_Nov
             + hr_0 + hr_1 + hr_2 + hr_3 + hr_4 + hr_5 + hr_6 + hr_7 + hr_8 + hr_9 + hr_10 + hr_11
             + hr_12 + hr_13 + hr_14 + hr_15 + hr_16 + hr_17 + hr_18 + hr_19 + hr_20 + hr_21 + hr_22, data = data, family = poisson)

print(summary(model))
