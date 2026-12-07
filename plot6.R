# plot6.R: Motor vehicle emissions, Baltimore City vs Los Angeles County

library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

vehicle_scc <- SCC$SCC[grepl("^Mobile - On-Road", SCC$EI.Sector)]
mv <- subset(NEI, fips %in% c("24510", "06037") & SCC %in% vehicle_scc)
mv$county <- ifelse(mv$fips == "24510", "Baltimore City", "Los Angeles County")

total <- aggregate(Emissions ~ year + county, data = mv, FUN = sum)

# Change relative to each county's 1999 level, so the two are comparable
base <- total$Emissions[total$year == 1999]
names(base) <- total$county[total$year == 1999]
total$change <- total$Emissions - base[total$county]

p <- ggplot(total, aes(x = year, y = change, colour = county)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  scale_x_continuous(breaks = c(1999, 2002, 2005, 2008)) +
  labs(x = "Year",
       y = "Change in PM2.5 emissions since 1999 (tons)",
       colour = "County",
       title = "Motor Vehicle Emission Change: Baltimore City vs Los Angeles County")

png("plot6.png", width = 700, height = 480)
print(p)
dev.off()
