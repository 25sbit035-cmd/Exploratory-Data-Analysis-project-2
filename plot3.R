# plot3.R: Baltimore City emissions by source type, 1999-2008 (ggplot2)

library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")

baltimore <- subset(NEI, fips == "24510")
by_type <- aggregate(Emissions ~ year + type, data = baltimore, FUN = sum)

p <- ggplot(by_type, aes(x = factor(year), y = Emissions)) +
  geom_col(fill = "steelblue") +
  facet_wrap(~ type, scales = "free_y") +
  labs(x = "Year",
       y = "Total PM2.5 emissions (tons)",
       title = "PM2.5 Emissions in Baltimore City by Source Type")

png("plot3.png", width = 700, height = 520)
print(p)
dev.off()
