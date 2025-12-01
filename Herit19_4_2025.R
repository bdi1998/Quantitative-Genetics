Data_Heritability19042025 <- read_excel("LABEF/Courses-M2/QUANTITATIVE GENETICS/Data_Heritability19042025.xlsx")
View(Data_Heritability19042025)
data<-Data_Heritability19042025
attach(data)
names(data)

# Fitting ANOVA model
model <- lm(W ~ SIRE, data = data)

# View ANOVA table
summary.aov(model)

# Getting mean squares
anova_table <- summary.aov(model)[[1]]
MS_sire <- anova_table["SIRE", "Mean Sq"]
MS_residual <- anova_table["Residuals", "Mean Sq"]

# Number of replicates per genotype
ni <- length(data$W) / length(unique(data$SIRE))

# Estimate variance components
genetic_var <- (MS_sire - MS_residual) / ni
residual_var <- MS_residual
phenotypic_var <- genetic_var + residual_var

# Heritability
h2 <- 4*genetic_var / phenotypic_var;h2

