# Exploratory Data Analysis - Course Project 2

This repository contains my solution for Course Project 2 of the Exploratory Data Analysis course. The project explores the EPA National Emissions Inventory (NEI) to see how fine particulate matter (PM2.5) emissions changed in the United States between 1999 and 2008.

## Dataset

The data come from the EPA **National Emissions Inventory**, which records the tons of PM2.5 emitted from each source over a full year. The years covered are 1999, 2002, 2005 and 2008.

| File | Description |
|---|---|
| `summarySCC_PM25.rds` | Emissions data: `fips`, `SCC`, `Pollutant`, `Emissions` (tons), `type`, `year` |
| `Source_Classification_Code.rds` | Maps each SCC code to a named source and sector |

The data files are not included in this repository because of their size. Download them from the course website.

## Questions and Plots

| Plot | Question | System |
|---|---|---|
| `plot1.R` / `plot1.png` | Have total PM2.5 emissions in the US decreased from 1999 to 2008? | Base |
| `plot2.R` / `plot2.png` | Have total emissions decreased in Baltimore City (`fips == "24510"`)? | Base |
| `plot3.R` / `plot3.png` | Which of the four source types (point, nonpoint, onroad, nonroad) increased or decreased in Baltimore City? | ggplot2 |
| `plot4.R` / `plot4.png` | How have emissions from coal combustion-related sources changed across the US? | ggplot2 |
| `plot5.R` / `plot5.png` | How have motor vehicle emissions changed in Baltimore City? | ggplot2 |
| `plot6.R` / `plot6.png` | Compare motor vehicle emissions in Baltimore City with Los Angeles County (`fips == "06037"`). Which has changed more? | ggplot2 |

## Method Notes

- **Coal combustion sources:** SCC codes whose `EI.Sector` contains "coal".
- **Motor vehicle sources:** SCC codes whose `EI.Sector` starts with "Mobile - On-Road".
- Each script reads the data itself and produces exactly one PNG, so each plot can be reproduced on its own.

## Findings

- **Plot 1:** Total US PM2.5 emissions decreased from 1999 to 2008.
- **Plot 2:** Total emissions in Baltimore City decreased overall from 1999 to 2008.
- **Plot 3:** *(add which source types increased or decreased, based on your plot)*
- **Plot 4:** Emissions from coal combustion-related sources decreased.
- **Plot 5:** Motor vehicle emissions in Baltimore City decreased.
- **Plot 6:** *(add which county changed more and whether you mean absolute or relative change, based on your plot)*

## How to Reproduce

1. Clone this repository:
   ```
   git clone https://github.com/YOUR-USERNAME/YOUR-REPO-NAME.git
   ```
2. Download and unzip the NEI data so that `summarySCC_PM25.rds` and `Source_Classification_Code.rds` are in the repository folder.
3. Install ggplot2 if needed:
   ```r
   install.packages("ggplot2")
   ```
4. In R, set the working directory to the repository folder and run each script:
   ```r
   setwd("path/to/your-repo-folder")
   for (i in 1:6) source(paste0("plot", i, ".R"))
   ```

Running the scripts creates `plot1.png` to `plot6.png` in the working directory.