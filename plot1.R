# plot1.R: Total PM2.5 emissions in the US, 1999-2008 (base plotting system)

NEI <- readRDS("summarySCC_PM25.rds")

# Total emissions (tons) for each year
total <- tapply(NEI$Emissions, NEI$year, sum)

png("plot1.png", width = 480, height = 480)
barplot(total / 1e6,
        names.arg = names(total),
        xlab = "Year",
        ylab = "Total PM2.5 emissions (million tons)",
        main = "Total PM2.5 Emissions in the United States",
        col = "steelblue")
dev.off()
