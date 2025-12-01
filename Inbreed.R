#QGen: Inbreeding coefficient and genetic relation
library(Matrix)
library(quadprog)
library(kinship2)
## Plot a pedigree

### Cleaning environment
rm(list = ls(all = TRUE))

### Set the working directory

### Import the pedigree data set 
data_Imbreed <- read_excel("LABEF/Courses-M2/QUANTITATIVE GENETICS/IMBREED_Pratical Sessions/data_Imbreed.xlsx")
View(data_Imbreed)
pre<- data_Imbreed


### Construct and plot the pedigree
library(kinship2)
ped <- pedigree(pre$id,pre$Father,pre$mother,pre$sex)
plot(ped)

## Inbreeding coefficient
### Create a simple pedigree data frame
pedigree_data <- data.frame(
  sire = c(NA, NA, 1, 3),  # Father IDs (NA for no father)
  dam = c(NA, NA, 2, 2),  # Mother IDs (NA for no mother)
  label= 1:4
)

### Create a pedigree object using the kinship2 package
library(lme4)
library(pedigreemm)
ped <- pedigree(sire = pedigree_data$sire,
                dam = pedigree_data$dam, label=pedigree_data$label)

### Calculate inbreeding coefficients

inbreeding_coeffs <- inbreeding(ped)
print(inbreeding_coeffs)
### for individuals 1,2,3; the imbreeding coeff=0 because their parents aren't imbreeded
## Additive genetic relation
getA(ped)

