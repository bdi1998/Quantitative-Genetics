#QGen: Genetic and Phenotipic parameters

## Heritablility using the regression method

### Cleaning environment
rm(list = ls(all = TRUE))

### Set the working directory

### Import the data set 
Data <- read.table("Heri.txt",header=T, dec=",")
attach(Data)

### Fit a linear regression model
model <- lm(Offspring ~ Parent)

### Summary of the regression model
summary(model)

### Heritability estimate
heri_reg <- 2*coef(model)[2]  # The slope coefficient
print(paste("Heritability estimate:", round(heri_reg, 2)))
names
#cov(Parent,Offspring)
#var(Parent)
#2*(cov(Parent,Offspring)/var(Parent))

## Heritablility using the correlation method
heri_cor <-2*cor(Parent,Offspring)
round(heri_cor,2)

#cov(Parent,Offspring)
#var(Parent)
#var(Offspring)
#2*(cov(Parent,Offspring)/sqrt(var(Parent)*var(Offspring)))
