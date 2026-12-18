#packages
install.packages("lavaan")
install.packages("semPlot")
install.packages("readxl")

#libraries
library(lavaan)
library(semPlot)
library(readxl)

#data HMB_Data <- read_excel("C:C:/Users/YourName/Documents/HMB_Data.xlsx")  

#descriptive statistics
summary(HMB_Data)

#sem model
MyModel <-'
           #measurement model
             Demographic =~ df1 + df2 + df3
             Behavior =~ bf1 + bf2 + bf3 + bf4
             Organization =~ of1 + of2 + of3 + of4
             MBE =~ mb1 + mb2 + mb3 + mb4

           #factor correlation
             Demographic ~~ Behavior + Organization
             Behavior ~~ Organization

           #regression
             MBE ~ Demographic + Behavior + Organization'

#model fit
set.seed(10)
fit1 <- sem (MyModel, data = HMB_Data, se = "bootstrap",
             bootstrap = 1000) 
summary(fit1, fit.measures = TRUE,
        ci = TRUE , standardized = TRUE, rsquare = TRUE)
inspect(fit1, what = "std")

#fit measures
fitmeasures(fit1)
fitmeasures(fit1,              
            c("chisq","df","cfi","tli","nfi","gfi","rmsea"))

#path diagram 
#observed model
semPaths(fit1, what = "path", whatLabels = "stand", layout = "tree2",
         rotation = 2 ,nCharNodes = 0, edge.color = "black")

#structural model 
semPaths(fit1, what = "path", whatLabels = "stand",
         layout = "tree2", residuals = FALSE, rotation = 2,
         nCharNodes = 0, sizeLat = 10, edge.color = "black",
         structural = TRUE) 
