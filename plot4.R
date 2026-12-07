# plot4.R: US coal combustion-related emissions, 1999-2008

library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

# Coal combustion sources, e.g. "Fuel Comb - Electric Generation - Coal"
coal_scc <- SCC$SCC[grepl("coal", SCC$EI.Sector, ignore.case = TRUE)]
coal <- subset(NEI, SCC %in% coal_scc)

total <- aggregate(Emissions ~ year, data = coal, FUN = sum)

p <- ggplot(total, aes(x = factor(year), y = Emissions / 1000)) +
  geom_col(fill = "darkgrey") +
  labs(x = "Year",
       y = "Total PM2.5 emissions (thousand tons)",
       title = "US PM2.5 Emissions from Coal Combustion Sources")

png("plot4.png", width = 600, height = 480)
print(p)
dev.off()
