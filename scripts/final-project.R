## Step 1: Load Packages
library(rmarkdown) #renders .Rmd into HTML
library(knitr) #runs code chunks
library(dplyr) #filters and summarizes data
library(tidyverse) #data-wrangling
library(ggplot2) #used to generate plots
library(svglite) #save figures as .svg

## Step 2: Load Datasets
setwd <- ("../WFS-final-project")
data_pl <- read.csv("data_raw/data_pl.csv")
data_pl$bee_id <- trimws(data_pl$bee_id) # Trimmed because one bumble bee sample was mislabeled in Excel; this fixes the format

### save data
write.csv(data_pl, file = "data_processed/data_pl.csv", row.names = FALSE)

## Step 3: Run anova on the data
pl_aov <- aov(concentration_pl ~ bee_id * sampling_period + bee_id * site_type, data = data_pl)
summary(pl_aov)

## Step 4: Create plots using ggplot2

### Figure 1a-c: Protein-Lipid ratio comparisons

#### Figure 1a: Protein:Lipid ratio between honey bees and bumble bees

##### plot figure
ggplot(data_pl, aes(x = bee_id, y = concentration_pl)) + geom_violin(aes(fill = bee_id)) +
  stat_summary(fun = "mean", geom = "crossbar", width = 1, color = "black") +  
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))

##### save figure
ggsave("outputs_figures/Figure1a.svg", width = 8, height = 6)

#### Figure 1b: Protein:Lipid ratio between sampling periods

##### sort values so they appear chronologically on the plot
data_pl$sampling_period <- factor(data_pl$sampling_period, levels = c("Spring", "June", "July", "Early_August", "Late_August"))

##### plot figure
ggplot(data_pl, aes(x = sampling_period, y = concentration_pl, fill = bee_id)) + 
  geom_boxplot(position = position_dodge2(preserve= "single"), outlier.shape = NA) + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))

##### save figure
ggsave("outputs_figures/Figure1b.svg", width = 12, height = 6)

#### Figure 1c: Protein:Lipid ratio between habitat types

##### sort values so they appear chronologically on the plot
data_pl$site_type <- factor(data_pl$site_type, levels = c("Valley", "Edge", "Forest"))

###### plot figure
ggplot(data_pl, aes(x = site_type, y = concentration_pl, fill = bee_id)) + 
  geom_boxplot(position = position_dodge2(preserve= "single"), outlier.shape = NA) + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))

###### save figure
ggsave("outputs_figures/Figure1c.svg", width = 8, height = 6)

