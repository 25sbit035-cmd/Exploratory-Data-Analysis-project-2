# plot2.R: Total PM2.5 emissions in Baltimore City, 1999-2008 (base plotting system)

NEI <- readRDS("summarySCC_PM25.rds")

baltimore <- subset(NEI, fips == "24510")
total <- tapply(baltimore$Emissions, baltimore$year, sum)

png("plot2.png", width = 480, height = 480)
barplot(total,
        names.arg = names(total),
        xlab = "Year",
        ylab = "Total PM2.5 emissions (tons)",
        main = "Total PM2.5 Emissions in Baltimore City, Maryland",
        col = "tomato")
dev.off()
