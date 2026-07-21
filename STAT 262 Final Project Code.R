library(rvest)
library(dplyr)
library(ggplot2)
library(plotly)

PGA_stats25 <- read_excel("PGA_stats25.csv.xlsx")

head(PGA_stats25)

golf_top50 <- PGA_stats25 |> arrange(RANK) |>
  slice_head(n = 51)
mu_AVG <- mean(golf_top50$AVG)
sigma_AVG <- sd(golf_top50$AVG)
print(mu_AVG)
print(sigma_AVG)

hist(golf_top50$AVG,
     probability = TRUE,
     main = "Data Distribution of Min AVG",
     xlab = "Minimum AVG",
     ylab = "Density",
     breaks = 20)

mean(golf_top50$AVG)
sd(golf_top50$AVG)
quantile(golf_top50$AVG, c(0.025, 0.975))

# 0.4 + 1/lambda = 0.827098

lambda <- 2.34138008
gamma <- 0.4
x = seq(.4, 3.35, 0.001)
shifted_exp <- data.frame(
  x = x,
  y = lambda*exp(-lambda * (x-gamma))
)

ggplot(shifted_exp, aes(x = x, y = y)) +
  geom_line()



set.seed(1)

B <- 10000
n <- nrow(golf_top50)

mins <- numeric(B)

for(i in 1:B){
  sample_data <- sample(golf_top50$AVG, size = n, replace = TRUE)
  mins[i] <- min(sample_data)
}

hist(mins,
     probability = TRUE,
     main = "Bootstrap Distribution of Min AVG",
     xlab = "Minimum AVG",
     ylab = "Density",
     breaks = 20)

mean(mins)
sd(mins)
quantile(mins, c(0.025, 0.975))
