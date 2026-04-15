#Logan Tom
#GEO 411

data(mtcars)

head(mtcars)

plot(mtcars$wt, mtcars$mpg,
     main = "Fuel Efficenecy vs Car Weight",
     xlab = "Weight(1000 lbs)",
     ylab = " Miles per Gallon (MPG)")

m1 <- lm(mpg ~ wt, data = mtcars)
summary(m1)

plot(m1$fitted.values, resid(m1),
     main = "Residuals: Linear Model",
     xlab = "Fitted Values",
     ylab = "Residuals")
abline(h = 0, col = "red")

m2 <- lm(log(mpg) ~ wt, data = mtcars)
summary(m2)

coef(m2)

summary(m1)$r.squared
summary(m2)$r.squared