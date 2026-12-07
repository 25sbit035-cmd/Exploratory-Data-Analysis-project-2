# plot5.R: Motor vehicle emissions in Baltimore City, 1999-2008

library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

# Motor vehicles = on-road mobile sources
vehicle_scc <- SCC$SCC[grepl("^Mobile - On-Road", SCC$EI.Sector)]
baltimore_mv <- subset(NEI, fips == "24510" & SCC %in% vehicle_scc)

total <- aggregate(Emissions ~ year, data = baltimore_mv, FUN = sum)

p <- ggplot(total, aes(x = factor(year), y = Emissions)) +
  geom_col(fill = "tomato") +
  labs(x = "Year",
       y = "Total PM2.5 emissions (tons)",
       title = "Motor Vehicle PM2.5 Emissions in Baltimore City")

png("plot5.png", width = 600, height = 480)
print(p)
dev.off()
