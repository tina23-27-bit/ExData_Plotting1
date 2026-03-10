
data <- read.table("C:/Users/sarma/Downloads/exdata_data_household_power_consumption/household_power_consumption.txt",
                   header = TRUE,
                   sep = ";",
                   na.strings = "?",
                   stringsAsFactors = FALSE)


data <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))


data$Global_active_power <- as.numeric(data$Global_active_power)


png("plot1.png", width = 480, height = 480)


hist(data$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")

dev.off()

