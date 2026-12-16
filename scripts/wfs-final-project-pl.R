#Step 1: Load Packages
library(dplyr) #core functions
library(tidyverse) #core functions
library(ggplot2) #used to generate plots
library(AICcmodavg) #used to determine significance in the models

#Step 2: Load Datasets
#Dataset summary: Data is in long format, with each bee as its own row. The values in the columns are day collected, bee ID (Bombus or Apis), bee caste, Site, Site Type, Mass protein used for Bradford Assay, 
# Mass Lipid used for vanillin assay, concentration of lipids in the sample, concentration of protein in the sample, protein-to-lipid ratio in the sample, protein plate, lipid plate, and sampling period.
# Samples only included in that data_pl dataset if both honey bees and bumble bees were collected at the site. 
# data_pl_no_queens is the same as data_pl, but with queen data removed. This dataset was used for habitat type and Bee ID calculations, 
# so that queen data did not interfere with or skew the results.
setwd("/Users/haleyecurtis/WFS-final-project/data_raw")
data_pl <- read.csv("data_pl.csv")
  data_pl$bee_id <- trimws(data_pl$bee_id) #Trimmed because their was an error with how one bumble bee sample was labelled in Excel. This fixes the format.
  setwd("/Users/haleyecurtis/WFS-final-project/data_processed") #save script to data_processed
  write.csv(data_pl, file = "data_pl.csv", row.names = FALSE)
data_pl_no_queens <- data_pl %>% # Exclude queens
  filter(bee_caste != "Queen")
write.csv(data_pl_no_queens, file = "data_pl_no_queens.csv", row.names = FALSE) #save script to data_processed



#save as csv to data_processed
write.csv(data_pl, file = "data_pl.csv", row.names = FALSE)
write.csv(data_pl_no_queens, file = "data_pl_no_queens.csv", row.names = FALSE) #save script to data_processed

#Step 3: Create models (ANOVA) and run normality tests
#These models are used to determine significance between factors.
#Model: #blocked factorial model
#Used to determine how genus interacts with sampling period and habitat, but not how habitat and sampling period interact with each other.
#Normality Tests:
#TukeyHSD: a comparison performed after running an ANOVA to determine which values significantly differ from each other
#Histogram: visually displays the distribution of the data. A normal distribution will be a "bell shape" in the data bars
#Q-Q Plot: compares the values in my data to a standard normal distribution. The more linear the distribution, the more normal my data distribution,
#Shapiro-Wilk test: establishes if my data comes from a population with a normal distribution by comparing my data with the expected values if it was perfectly normal. 1 is a perfect normal distribution. 
#Protein (Queens Included):
prot_blocked <- aov(concentration_protein ~ bee_id * sampling_period + bee_id * site_type, data = data_pl)
AICc(prot_blocked) #596.9805
summary(prot_blocked)
TukeyHSD(prot_blocked) 
hist(resid(prot_blocked)) #normal bell-shaped
qqnorm(resid(prot_blocked))
qqline(resid(prot_blocked)) 
shapiro.test(resid(prot_blocked)) #W=0.97
#Protein (Queens Excluded):
nqprot_blocked <- aov(concentration_protein ~ bee_id * sampling_period + bee_id * site_type, data = data_pl_no_queens)
AICc(nqprot_blocked) #505.8665
summary(prot_blocked)
TukeyHSD(prot_blocked) 
hist(resid(prot_blocked)) #normal bell-shaped
qqnorm(resid(prot_blocked))
qqline(resid(prot_blocked)) 
shapiro.test(resid(prot_blocked)) #W=0.97
#Lipids (Queens Included):
lipid_blocked <- aov(concentration_lipid ~ bee_id * Sampling_Period + Bee_ID * Site_Type, data = data_pl)
AICc(lipid_blocked) #478.5202
summary(lipid_blocked)
TukeyHSD(lipid_blocked) 
hist(resid(lipid_blocked)) #normal bell-shaped
qqnorm(resid(lipid_blocked))
qqline(resid(lipid_blocked)) 
shapiro.test(resid(lipid_blocked)) #W=0.1
#Lipids (Queens Excluded):
nqlipid_blocked <- aov(concentration_lipid ~ bee_id * sampling_period + bee_id * site_type, data = data_pl_no_queens)
AICc(nqlipid_blocked) #401.5416
summary(nqlipid_blocked)
TukeyHSD(nqlipid_blocked) 
hist(resid(nqlipid_blocked)) #multi-modal distribution
qqnorm(resid(nqlipid_blocked))
qqline(resid(nqlipid_blocked)) 
shapiro.test(resid(nqlipid_blocked)) #W=0.99
#Protein:Lipid Ratio (Queens Included):
pl_blocked <- aov(concentration_pl ~ bee_id * sampling_period + bee_id * site_type, data = data_pl)
AICc(pl_blocked) #227.4652
summary(pl_blocked)
TukeyHSD(pl_blocked) 
hist(resid(pl_blocked)) #normal bell-shaped
qqnorm(resid(pl_blocked))
qqline(resid(pl_blocked)) 
shapiro.test(resid(pl_blocked)) #W=0.93
#Protein:Lipid Ratio (Queens Excluded):
nqpl_blocked <- aov(concentration_pl ~ bee_id * sampling_period + bee_id * site_type, data = data_pl_no_queens)
AICc(nqpl_blocked) #187.1355
summary(nqpl_blocked)
TukeyHSD(nqpl_blocked) 
hist(resid(nqpl_blocked)) #normal bell-shaped
qqnorm(resid(nqpl_blocked))
qqline(resid(nqpl_blocked)) 
shapiro.test(resid(nqpl_blocked)) #W=0.95

#Step 4: Create violin plots using ggplot2

#Figure 1a-c: Protein-Lipid ratio comparisons

#Figure 1a: Protein:Lipid ratio between honey bees and bumble bees (no queens)
#Plot Figure:
ggplot(data_pl_no_queens, aes(x = bee_id, y = concentration_pl)) + geom_violin(aes(fill = bee_id)) +
  stat_summary(fun = "mean", geom = "crossbar", width = 1, color = "black") +  
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure:
setwd("/Users/haleyecurtis/WFS-final-project/outputs_figures")
ggsave("Figure2a.svg", width = 8, height = 6)

#Figure 1b: Protein:Lipid ratio between sampling periods (queens)
#Sort values so they appear chronologically on the plot: 
data_pl$sampling_period <- factor(data_pl$sampling_period, levels = c("Spring", "June", "July", "Early_August", "Late_August"))
#Plot Figure:
ggplot(data_pl, aes(x = sampling_period, y = concentration_pl, fill = bee_id)) + 
  geom_boxplot(position = position_dodge2(preserve= "single"), outlier.shape = NA) + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure:
ggsave("Figure1b.svg", width = 12, height = 6)

#Figure 1c: Protein:Lipid ratio between habitat types (no queens)
#Sort values so they appear chronologically on the plot: 
data_pl_no_queens$site_type <- factor(data_pl_no_queens$site_type, levels = c("Valley", "Edge", "Forest"))
#Plot Figure:
ggplot(data_pl_no_queens, aes(x = site_type, y = concentration_pl, fill = bee_id)) + 
  geom_boxplot(position = position_dodge2(preserve= "single"), outlier.shape = NA) + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure
ggsave("Figure1c.svg", width = 8, height = 6)

#Figure 1d-f: Protein ratio comparisons

#Figure 1d: Protein content between honey bees and bumble bees (no queens)
#Plot Figure:
ggplot(data_pl_no_queens, aes(x = bee_id, y = concentration_protein)) + geom_violin(aes(fill = bee_id)) +
  stat_summary(fun = "mean", geom = "crossbar", width = 1, color = "black") + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure:
ggsave("Figure1d.svg", width = 8, height = 6)

#Figure 1e: Protein ratio between sampling periods (queens)
#Sort values so they appear chronologically on the plot: 
data_pl$sampling_period <- factor(data_pl$sampling_period, levels = c("Spring", "June", "July", "Early_August", "Late_August"))
#Plot Figure:
ggplot(data_pl, aes(x = sampling_period, y = concentration_protein, fill = bee_id)) + 
  geom_boxplot(position = position_dodge2(preserve= "single"), outlier.shape = NA) + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) + 
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure:
ggsave("Figure1e.svg", width = 12, height = 6)

#Figure 1f: Protein ratio between habitat types (no queens)
#Sort values so they appear chronologically on the plot: 
data_pl_no_queens$site_type <- factor(data_pl_no_queens$site_type, levels = c("Valley", "Edge", "Forest"))
#Plot Figure:
ggplot(data_pl_no_queens, aes(x = site_type, y = concentration_protein, fill = bee_id)) + 
  geom_boxplot(position = position_dodge2(preserve= "single"), outlier.shape = NA) + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure
ggsave("Figure1f.svg", width = 8, height = 6)


#Figure 1g-i: Lipid ratio comparisons
#Figure 1g: Lipid content between honey bees and bumble bees (no queens)
#Plot Figure:
ggplot(data_pl_no_queens, aes(x = bee_id, y = concentration_lipid)) + geom_violin(aes(fill = bee_id)) +
  stat_summary(fun = "mean", geom = "crossbar", width = 1, color = "black") +  
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure:
ggsave("Figure1g.svg", width = 8, height = 6)

#Figure 1h: Lipid ratio between sampling periods (queens)
#Sort values so they appear chronologically on the plot: 
data_pl$sampling_period <- factor(data_pl$sampling_period, levels = c("Spring", "June", "July", "Early_August", "Late_August"))
#Plot Figure:
ggplot(data_pl, aes(x = sampling_period, y = concentration_lipid, fill = bee_id)) + 
  geom_boxplot(position = position_dodge2(preserve= "single"), outlier.shape = NA) + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure:
ggsave("Figure1h.svg", width = 12, height = 6)

#Figure 1i: Lipid ratio between habitat types (no queens)
#Sort values so they appear chronologically on the plot: 
data_pl_no_queens$site_type <- factor(data_pl_no_queens$site_type, levels = c("Valley", "Edge", "Forest"))
#Plot Figure:
ggplot(data_pl_no_queens, aes(x = site_type, y = concentration_lipid, fill = bee_id)) + 
  geom_boxplot(position = position_dodge2(preserve= "single"), outlier.shape = NA) + 
  geom_point(position=position_jitterdodge(), alpha = 0.5) +
  theme(text = element_text(family = "serif", color = "black"), axis.text = element_text(size=20), axis.title = element_text(size=20), legend.title = element_text(size = 20), legend.text = element_text(size=20))
#Save Figure
ggsave("Figure1i.svg", width = 8, height = 6)




