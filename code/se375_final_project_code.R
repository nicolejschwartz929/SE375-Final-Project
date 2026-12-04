#Code for Final Project, see Acknowlegements of Assistance for ChatGPT citations. 

#Import data and get summary statistics
install.packages("readxl")
library(readxl)
df <- read_excel(file.choose())
head(df)
str(df)
summary(df)

# Convert projectile type, hook position, arm angle to factors
df$Projectile_Type <- as.factor(df$Projectile_Type)
df$Hook_position <- as.factor(df$Hook_position)
df$Arm_angle <- as.factor(df$Arm_angle)

# Verify experimental design
table(df$Projectile_Type, df$Hook_position, df$Arm_angle)

#More summary statistics and visuals (shows mean with all levels of all factors)
summary(df$Distance)
sd(df$Distance)
boxplot(Distance ~ Projectile_Type, data = df)
boxplot(Distance ~ Hook_position, data = df)
boxplot(Distance ~ Arm_angle, data = df)

#Overall Summary Stats box plot 
boxplot(df$Distance,
        main = "Overall Distribution of Projectile Distance",
        ylab = "Projectile Distance",
        col = "lightblue",
        border = "black")
points(1, mean(df$Distance), col = "red", pch = 19)

legend("topright", legend = "Mean",
       col = "red", pch = 19)

#Main Effects Analysis
aggregate(Distance ~ Projectile_Type, data = df, mean)
aggregate(Distance ~ Hook_position, data = df, mean)
aggregate(Distance ~ Arm_angle, data = df, mean)

install.packages("ggplot2")
library(ggplot2)

par(mfrow = c(1, 3))

# Calculate means 
A <- aggregate(Distance ~ Projectile_Type, data = df, mean)
B <- aggregate(Distance ~ Hook_position, data = df, mean)
C <- aggregate(Distance ~ Arm_angle, data = df, mean)

#MAIN EFFECT PLOTS FOR ALL 3 FACTORS: 
# Common y-axis limits
limits <- range(c(A$Distance, B$Distance, C$Distance))

# Projectile type
plot(A$Distance, type = "b", pch = 19,
     xaxt = "n", ylim = limits,
     xlab = "Projectile Type", ylab = "Mean Distance",
     col = "red", lwd = 2)
axis(1, at = 1:2, labels = A$Projectile_Type)

# Hook position
plot(B$Distance, type = "b", pch = 19,
     xaxt = "n", ylim = limits,
     xlab = "Hook Position", ylab = "Mean Distance",
     col = "red", lwd = 2)
axis(1, at = 1:2, labels = B$Hook_position)

# Arm angle
plot(C$Distance, type = "b", pch = 19,
     xaxt = "n", ylim = limits,
     xlab = "Arm Angle", ylab = "Mean Distance",
     col = "red", lwd = 2)
axis(1, at = 1:2, labels = C$Arm_angle)

par(mfrow = c(1, 1))


#Interaction Analysis 
#Interaction Plots: 
# proj type and hook pos Interaction
interaction.plot(df$Projectile_Type,
                 df$Hook_position,
                 df$Distance)
# proj type and arm angle Interaction
interaction.plot(df$Projectile_Type,
                 df$Arm_angle,
                 df$Distance)
# hook pos and arm angle Interaction
interaction.plot(df$Hook_position,
                 df$Arm_angle,
                 df$Distance)
#Calculate Interaction Effects for all int's
means <- aggregate(
  Distance ~ Projectile_Type + Hook_position + Arm_angle,
  data = df,
  FUN = mean
)
print(means)

#assign high and low levels 
A <- ifelse(means$Projectile_Type == "Smooth", 1, -1)
B <- ifelse(means$Hook_position == "#4", 1, -1)
C <- ifelse(means$Arm_angle == 170, 1, -1)

#calculate interaction effects 
AB <- sum(A * B * means$Distance) / 4
AC <- sum(A * C * means$Distance) / 4
BC <- sum(B * C * means$Distance) / 4
ABC <- sum(A * B * C * means$Distance) / 4

#display results clearly
interaction_effects <- data.frame(
  Interaction = c("AB", "AC", "BC", "ABC"),
  Estimated_Effect = c(AB, AC, BC, ABC),
  Absolute_Effect = abs(c(AB, AC, BC, ABC))
)

print(interaction_effects)

#ANOVA
df$Projectile_Type <- as.factor(df$Projectile_Type)
df$Hook_position <- as.factor(df$Hook_position)
df$Arm_angle <- as.factor(df$Arm_angle)
table(df$Projectile_Type,
      df$Hook_position,
      df$Arm_angle)
model <- aov(
  Distance ~ Projectile_Type * Hook_position * Arm_angle,
  data = df
)
summary(model)