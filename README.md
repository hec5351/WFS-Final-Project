## Project Title: Pollen Nutrient Content by Bee Genus, Habitat, and Season. 


This project aims to compare the pollen composition of bumble bee and honey bee pollen. Pollen was collected from bumble bees and honey bees from three
different habitat types in Pennsylvania across June, July, and August. Using pollen nutritional assays (Bradford and Vanillin assays), we determined differences in nutritional content via the protein-to-lipid (P:L) ratio in pollen collected by bumble bees and honey bees across habitat type and sampling period. 
These differences will help establish how honey bees and bumble bees differ in pollen nutritional needs. 


### My folder structure:  

**README.md**: Contains data structure and instructions on how to run the analysis.


**final.project.Rmd**: The markdown file containing my analysis.


**final-project.html**: The knitted HTML final of my analysis.


**WFS-final-project**: Parent directory that contains the following directories: data_raw ; data_processed ; scripts ; outputs_figures   


**data_raw**: My CSV files that will remain untouched.  


**data_processed**: My processed CSV file.  

**scripts**: Contains my analysis in a .R file.  

**output_figures**: Figures generated from my analysis.  


**My data source**: This data was collected in central Pennsylvania during the Summer of 2026 via aerial netting of bumble bees and honey bees and removal of pollen with tweezers.

The project is stored in a GitHub repository: <https://github.com/hec5351/WFS-Final-Project>
The report is published at <https://hec5351.github.io/WFS-Final-Project/>

### Packages needed

The R packages needed are rmarkdown, knitr, dplyr, tidyverse, svglite, and ggplot2. If these packages are not already installed, do so before running the code:

```bash
          install.packages(c(
            "rmarkdown",  # renders the .Rmd report into HTML
            "knitr",      # runs the R code chunks
            "dplyr",      # filters summarizes the data
            "tidyverse",  # data-wrangling 
            "ggplot2",    # plots data
            "svglite"     # save figures as .svg files
          ))
```

### Instructions

Download the packages using the instructions above before running the code. Download the .Rmd file. From there, load the required packages and run all commands in the order they appear. You can also click "Knit" and view the analysis as HTML. Alternatively, download scripts/final-project.R and run all commands in order. This is the same analysis, but in .R format without the report. 
