library(tidyverse)
library(haven)

nfhs <- read_dta("IAHR52FL.dta")

nfhs_modified <- select(nfhs, hhid:shstruc)

ggplot(data = nfhs)+ geom_histogram(mapping = aes(x=hv009), binwidth = 1 )
          + xlab("Number of Household Members")

nfhs_urban <- nfhs %>% filter (hv025 ==1)

nfhs %>% 
    summarize(mean_hv009 = mean(hv009, na.rm = TRUE),
               median_hv009 = median(hv009, na.rm = TRUE)
              )