\name{Lizme}
\alias{Lizme}
\alias{Lizme-package}
\alias{lizme}
\alias{mock}
\alias{solutions}
\alias{rozwiazania}
\alias{MM2}
\alias{MM3}
\alias{kolokwium}
\alias{sciaga}
\alias{testy}
\alias{test1}
\alias{test2}
\alias{test3}
\alias{test4}
\alias{test5}
\alias{test6}
\alias{srednia}
\alias{proporcja}
\alias{wariancja}
\alias{korelacja}
\alias{pvalue}
\alias{obszary}
\alias{obszar}
\alias{alternative}
\alias{interpretacja}
\alias{wniosek}
\alias{normalny2d}
\alias{bivariate}
\alias{covmat}
\alias{shiftgamma}
\alias{shifted}
\alias{TSM}
\alias{kopula}
\alias{copula}
\alias{pulapki}
\alias{checklista}
\alias{tests}
\alias{pitfalls}
\alias{setup}
\alias{rejection}
\alias{interpretation}
\encoding{UTF-8}
\title{Lizme}
\description{
\preformatted{install.packages(c("TeachingDemos", "mvnormtest", "scatterplot3d"))

library(MASS)
library(TeachingDemos)
library(mvnormtest)}
}
\section{1. MM3: 7 parametric tests (formulas and R functions)}{

\subsection{1. Mean (known sigma)}{
Assumption: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}.

\deqn{Z = \frac{\bar{x} - \mu_0}{\sigma}\sqrt{n}}{Z = (xbar - mu0) / sigma * sqrt(n)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: no built-in function (compute by hand in R).
}

\subsection{2. Mean (large sample)}{
Assumption: \eqn{n > 30}{n > 30}, unknown \eqn{\sigma}{sigma}.

\deqn{Z = \frac{\bar{x} - \mu_0}{S}\sqrt{n}}{Z = (xbar - mu0) / S * sqrt(n)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: \code{t.test(x, mu = m0, alternative = ...)}
}

\subsection{3. Mean (small sample)}{
Assumption: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}, \eqn{n \le 30}{n <= 30}.

\deqn{t = \frac{\bar{x} - \mu_0}{S}\sqrt{n}}{t = (xbar - mu0) / S * sqrt(n)}

Distribution: Student's t, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{shapiro.test(x)
t.test(x, mu = m0, alternative = ...)}
}

\subsection{4. Proportion}{
Assumption: \eqn{n > 100}{n > 100}.

\deqn{Z = \frac{\frac{m}{n} - p_0}{\sqrt{\frac{p_0(1-p_0)}{n}}}}{Z = (m/n - p0) / sqrt(p0 * (1 - p0) / n)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: \code{prop.test(m, n, p = p0, alternative = ...)}
}

\subsection{5. Variance / SD}{
Assumption: \eqn{X \sim N(\mu, \sigma)}{X ~ N(mu, sigma)}.

\deqn{\chi^2 = \frac{(n-1)S^2}{\sigma_0^2}}{chi^2 = (n - 1) * S^2 / sigma0^2}

Distribution: \eqn{\chi^2}{chi^2}, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{shapiro.test(x)
library(TeachingDemos)
sigma.test(x, sigma = s0, alternative = ...)}
}

\subsection{6. Correlation (X, Y)}{
Assumption: bivariate normality.

\deqn{t = \frac{r}{\sqrt{1 - r^2}}\sqrt{n - 2}}{t = r / sqrt(1 - r^2) * sqrt(n - 2)}

where \code{n <- nrow(data)}.

Distribution: Student's t, \eqn{df = n - 2}{df = n - 2}.

R:
\preformatted{library(mvnormtest)
mshapiro.test(t(data))
cor.test(data[,1], data[,2], alternative = ...)}
}
\subsection{7. Two means (known sigma1, sigma2)}{
\eqn{H_0: m_1 = m_2}{H0: m1 = m2}.

Assumption: \eqn{X_1 \sim N(m_1, \sigma_1)}{X1 ~ N(m1, sigma1)}; \eqn{X_2 \sim N(m_2, \sigma_2)}{X2 ~ N(m2, sigma2)}, known \eqn{\sigma_1, \sigma_2}{sigma1, sigma2}.

\deqn{Z = \frac{\bar{X}_1 - \bar{X}_2}{\sqrt{\frac{\sigma_1^2}{n_1} + \frac{\sigma_2^2}{n_2}}}}{Z = (X1bar - X2bar) / sqrt(sigma1^2 / n1 + sigma2^2 / n2)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: no built-in function (compute by hand in R).
}
}

\section{2. Rejection regions and p-value in R}{
Rejection region and p-value formula depending on the alternative hypothesis
\eqn{H_1}{H1}.

\subsection{Table}{
\tabular{llll}{
  \bold{Hypothesis H1} \tab \bold{alternative} \tab \bold{Rejection region} \tab \bold{p_value} \cr
  Two-sided (!=) \tab \code{"two.sided"} \tab (-Inf; -q(1-alpha/2)) U (q(1-alpha/2); +Inf) \tab \code{2 * (1 - p(abs(stat)))} \cr
  Right-sided (>) \tab \code{"greater"} \tab (q(1-alpha); +Inf) \tab \code{1 - p(stat)} \cr
  Left-sided (<) \tab \code{"less"} \tab (-Inf; q(alpha)) \tab \code{p(stat)} \cr
}
}

\subsection{Distribution functions in R}{
\itemize{
  \item for Z: \code{qnorm()} / \code{pnorm()}
  \item for t: \code{qt(..., df)} / \code{pt(..., df)}
  \item for chi-squared: \code{qchisq(..., n-1)} / \code{pchisq(..., n-1)}
}
}
}

\section{3. Interpreting the result (professor's wording)}{

\subsection{If p-value < alpha (statistic falls in the rejection region)}{
\emph{"We reject the null hypothesis and claim with probability (1 - alpha)
that the alternative hypothesis is true."}
}

\subsection{If p-value >= alpha (statistic does NOT fall in the rejection region)}{
\emph{"We may presume that the null hypothesis is true."}

\bold{Do not state any probability!}
}
}

\section{4A. MM2: Bivariate Normal}{
On the diagonal of the covariance matrix put the \bold{variances}
(\eqn{\sigma_1^2, \sigma_2^2}{sigma1^2, sigma2^2}); off the diagonal put the
\bold{covariance} \eqn{Cov(X,Y) = \rho \sigma_1 \sigma_2}{Cov(X,Y) = rho * sigma1 * sigma2}:

\deqn{\Sigma = \left[\begin{array}{cc} \sigma_1^2 & \rho\sigma_1\sigma_2 \\ \rho\sigma_1\sigma_2 & \sigma_2^2 \end{array}\right]}{Sigma = [ sigma1^2, rho*sigma1*sigma2 ; rho*sigma1*sigma2, sigma2^2 ]}

\subsection{Code}{
\preformatted{library(MASS)
set.seed(111)
mu <- c(m1, m2)
covmat <- cbind(c(sd1^2, rho*sd1*sd2), c(rho*sd1*sd2, sd2^2))
z <- mvrnorm(500, mu, covmat)}
}
}

\section{4B. MM2: Univariate Shifted Gamma}{
Given: mean \eqn{\mu}{mu}, standard deviation \eqn{\sigma}{sigma},
third standardized moment (skewness) TSM.

\deqn{k = \frac{4}{TSM^2}, \quad \theta = \frac{\sigma}{\sqrt{k}}, \quad shift = \mu - k \theta}{k = 4 / TSM^2,   theta = sigma / sqrt(k),   shift = mu - k * theta}

\subsection{Code}{
\preformatted{set.seed(111)
k <- 4 / (TSM^2)          # shape parameter
theta <- sd / sqrt(k)     # scale parameter
shift <- m - k * theta    # shift
x <- rgamma(500, shape = k, scale = theta) + shift}
}
}

\section{4C. MM2: Gaussian Copula + Shifted Gamma (2D), 4 simple steps}{

\subsection{Steps}{
\enumerate{
  \item \bold{Parameters:} call \code{set.seed(111)} once at the start. Compute
    \code{covmat} and the parameters \code{k1, theta1, shift1} and
    \code{k2, theta2, shift2} (formulas from 4B).
  \item \bold{Draw from the 2D normal:} \code{z <- mvrnorm(500, mu, covmat)}
  \item \bold{Map to [0, 1] with pnorm:}
\preformatted{u1 <- pnorm(z[,1], m1, sd1)
u2 <- pnorm(z[,2], m2, sd2)}
  \item \bold{Map to Shifted Gamma with qgamma + plots:}
\preformatted{x1 <- qgamma(u1, shape = k1, scale = theta1) + shift1
x2 <- qgamma(u2, shape = k2, scale = theta2) + shift2
hist(x1); hist(x2); plot(x1, x2)}
}
}
}

\section{5. Five exam pitfalls (checklist)}{
\itemize{
  \item \bold{Do not overwrite R functions:} do not name variables \code{var} or
    \code{mean} (use e.g. \code{s2}, \code{m_p}, \code{mu}).
  \item \bold{Right tail:} never combine \code{1 -} with \code{lower.tail = FALSE}
    (just use \code{1 - p...(...)}).
  \item \bold{Correlation (E8):} always \code{n <- nrow(data)} (not \code{length}),
    remember \eqn{\sqrt{1 - r^2}}{sqrt(1 - r^2)} and the transpose \code{t(data)}
    in \code{mshapiro.test(t(data))}.
  \item \bold{Gamma distribution:} in \code{rgamma()} and \code{qgamma()} always
    write \code{scale = theta} explicitly.
  \item \bold{Significance level alpha:} before writing the rejection region, check
    the current \code{alfa} in the console (especially for 0.01 and 0.1).
}
}

\section{6. Worked examples by task type}{

\subsection{Packages (start of the script)}{
\preformatted{library(MASS)
library(TeachingDemos)
library(mvnormtest)}
}

\subsection{1. One mean, known SD / large sample (Z-test, e.g. E1)}{
\preformatted{# Assumptions: X:N(m, std) [or n > 30]
# H0: mean = 12
# H1: mean =/= 12
# Rejection region: (-inf; -2.576) u (2.576; inf)
alfa <- 0.01
m_t <- 12
m_p <- 11
n <- 100
stdev <- 0.5

qnorm(1 - alfa/2)
Z <- ((m_p - m_t) / stdev) * sqrt(n)
Z
p_value <- 2 * (1 - pnorm(abs(Z)))
p_value}
}

\subsection{2. One mean, small sample, unknown SD (t-test, e.g. E17)}{
\preformatted{# Assumptions: X:N(m, std)
# H0: mean = 490
# H1: mean > 490
# Rejection region: (qt(1 - alfa, n - 1); inf)
data <- dataE17
n <- length(data)
alfa <- 0.05
m_t <- 490
m_p <- mean(data)
s <- sd(data)

qt(1 - alfa, n - 1)
t_stat <- ((m_p - m_t) / s) * sqrt(n)
t_stat
p_value <- 1 - pt(t_stat, n - 1)
p_value

# c)
shapiro.test(data)
t.test(data, alternative = "greater", mu = 490)}
}

\subsection{3. One proportion / fraction (Z-test, e.g. E7)}{
\preformatted{# Assumptions: n > 100
# H0: p = 0.1
# H1: p =/= 0.1
# Rejection region: (-inf; -1.96) u (1.96; inf)
alfa <- 0.05
n <- 1000
m <- 110
p0 <- 0.1
q0 <- 1 - p0

qnorm(1 - alfa/2)
Z <- ((m / n) - p0) / sqrt((p0 * q0) / n)
Z
p_value <- 2 * (1 - pnorm(abs(Z)))
p_value

# c)
prop.test(110, 1000, p = 0.1, alternative = "two.sided", conf.level = 0.95)}
}

\subsection{4. Variance / standard deviation (chi-squared, e.g. E5)}{
\preformatted{# Assumptions: X:N(m, std)
# H0: var = var0
# H1: var > var0
# Rejection region: (23.685; inf)
data <- dataE5
n <- length(data)
alfa <- 0.05
var0 <- 0.06^2
s2 <- var(data)

qchisq(1 - alfa, n - 1)
X2 <- ((n - 1) * s2) / var0
X2
p_value <- 1 - pchisq(X2, n - 1)
p_value

# c)
shapiro.test(data)
sigma.test(data, sigma = 0.06, alternative = "greater")}
}

\subsection{5. Significance of correlation (t-test, e.g. E8)}{
\preformatted{# Assumptions: bivariate normality of X and Y
# H0: r = 0
# H1: r =/= 0
# Rejection region: (-inf; -2.878) u (2.878; inf)
data <- dataE8
n <- nrow(data)
alfa <- 0.01

qt(1 - alfa/2, n - 2)
r <- cor(data[,1], data[,2])
t_stat <- (r / sqrt(1 - r^2)) * sqrt(n - 2)
t_stat
p_value <- 2 * (1 - pt(abs(t_stat), n - 2))
p_value

# c)
mshapiro.test(t(data))
cor.test(data[,1], data[,2], alternative = "two.sided")}
}

\subsection{6. Two means (Z-test / t-test)}{
\preformatted{# Assumptions: normality of X1, X2 + equal/unequal variances (or n1 > 30, n2 > 30)
# H0: mean1 = mean2
# H1: mean1 =/= mean2
alfa <- 0.05
n1 <- length(x1)
n2 <- length(x2)
m1 <- mean(x1)
m2 <- mean(x2)

# Variant A: large samples (n1 > 30, n2 > 30)
S2_1 <- var(x1) * (n1 - 1) / n1
S2_2 <- var(x2) * (n2 - 1) / n2
qnorm(1 - alfa/2)
Z <- (m1 - m2) / sqrt(S2_1/n1 + S2_2/n2)
p_value <- 2 * (1 - pnorm(abs(Z)))

# Variant B: small samples + equal variances
qt(1 - alfa/2, n1 + n2 - 2)
s2_p <- ((n1 - 1) * var(x1) + (n2 - 1) * var(x2)) / (n1 + n2 - 2)
t_stat <- (m1 - m2) / sqrt(s2_p * (1/n1 + 1/n2))
p_value <- 2 * (1 - pt(abs(t_stat), n1 + n2 - 2))

# c)
shapiro.test(x1)
shapiro.test(x2)
var.test(x1, x2, alternative = "two.sided")
t.test(x1, x2, alternative = "two.sided", var.equal = TRUE)  # or FALSE}
}

\subsection{7. MM2: Bivariate normal (EX2)}{
\preformatted{set.seed(111)
mu <- c(100, 50)
covmat <- cbind(c(1, 1.5), c(1.5, 9))
data <- mvrnorm(500, mu, covmat)

hist(data[,1], main = "Marginal distribution of X", xlab = "X")
hist(data[,2], main = "Marginal distribution of Y", xlab = "Y")
plot(data, main = "Scatterplot", xlab = "X", ylab = "Y")}
}

\subsection{8. MM2: Shifted gamma (EX3)}{
\preformatted{set.seed(111)
TSM <- 0.5
sdev <- 1
m <- 100

alfa <- 4 / TSM^2
beta <- sdev / sqrt(alfa)
shift <- m - alfa * beta
x <- rgamma(500, shape = alfa, scale = beta) + shift}
}

\subsection{9. MM2: Gaussian copula + shifted gamma (EX4)}{
\preformatted{set.seed(111)
mu <- c(100, 50)
mean1 <- 100
mean2 <- 50
sd1 <- 1
sd2 <- 3
covmat <- cbind(c(1, 1.5), c(1.5, 9))

alfa1 <- 4 / 0.5^2
beta1 <- sd1 / sqrt(alfa1)
shift1 <- mean1 - alfa1 * beta1

alfa2 <- 4 / 1^2
beta2 <- sd2 / sqrt(alfa2)
shift2 <- mean2 - alfa2 * beta2

z <- mvrnorm(500, mu, covmat)
u1 <- pnorm(z[,1], mean1, sd1)
u2 <- pnorm(z[,2], mean2, sd2)

x1 <- qgamma(u1, shape = alfa1, scale = beta1) + shift1
x2 <- qgamma(u2, shape = alfa2, scale = beta2) + shift2

hist(x1)
hist(x2)
plot(x1, x2)}
}
}


\section{7. Mock exam - solutions (10 December 2026)}{
\preformatted{############################################################################
#  MULTIVARIATE METHODS – MOCK EXAM – SOLUTIONS
#  (all numbers below were checked by running this file in R)
############################################################################

setwd("/Users/wiktorcierpisz/University/UE Katowice/Multivariate Methods/MOC exam 10th of December 2026")
load("CI_data.RData")
load("T_data.RData")

library(MASS)
library(matrixcalc)
library(TeachingDemos)


# PART A. GENERATING RANDOM VARIABLES ---------------------------------------

## A1 ----------------------------------------------------------------------
# rnorm(n, mean, SD)  ->  the 3rd argument is the STANDARD DEVIATION.
# variance 9  ->  sd = sqrt(9) = 3
set.seed(111)
rnorm(3, 50, 3)
# [1] 50.70566 49.00779 49.06513


## A2 ----------------------------------------------------------------------
# Var(X1) = 2^2 = 4,  Var(X2) = 4^2 = 16
# Cov(X1,X2) = rho * sd1 * sd2 = -0.25 * 2 * 4 = -2
Sigma <- matrix(c(4, -2,
                  -2, 16), nrow = 2, ncol = 2)

set.seed(111)                                  # seed DIRECTLY before mvrnorm!
XY <- mvrnorm(n = 300, mu = c(5, 10), Sigma = Sigma)
XY[1:3, ]
#          [,1]      [,2]
# [1,] 4.576907 10.894151
# [2,] 4.526029  8.569311
# [3,] 5.578516  8.818335
hist(XY[, 1])
hist(XY[, 2])
plot(XY)


## A3 ----------------------------------------------------------------------
# skewness = 2/sqrt(k)  ->  k = 4/skew^2
# variance = k*theta^2  ->  theta = sqrt(var/k)   (var = sd^2 = 4 !)
set.seed(111)
n    <- 200
y_mu <- 50
y_sig2 <- 2^2
y_as <- 1

k    <- 4 / y_as^2
Teta <- sqrt(y_sig2 / k)
EX   <- k * Teta
y <- rgamma(n, shape = k, scale = Teta) - EX + y_mu
y[1:3]
# [1] 49.95389 48.90860 49.12496
hist(y)


## A4 ----------------------------------------------------------------------
set.seed(111)
n <- 300
rho_xy <- 0.3
M_kor <- matrix(c(1, rho_xy, rho_xy, 1), nrow = 2, ncol = 2)
AB <- mvrnorm(n = n, mu = c(0, 0), Sigma = M_kor)
U  <- pnorm(AB)

# x: mean 10, variance 4, skewness 1
k_x <- 4 / 1^2
Teta_x <- sqrt(4 / k_x)
EX <- k_x * Teta_x
x <- qgamma(U[, 1], shape = k_x, scale = Teta_x) - EX + 10

# y: mean 20, variance 1, skewness 2
k_y <- 4 / 2^2
Teta_y <- sqrt(1 / k_y)
EY <- k_y * Teta_y
y <- qgamma(U[, 2], shape = k_y, scale = Teta_y) - EY + 20

x[1:3]   # [1] 9.875307 8.831127 9.424201
y[1:3]   # [1] 19.93670 19.65285 19.44013
hist(x)
hist(y)
plot(x, y)
# NOTE: rgamma() for one variable (A3), but qgamma(U[,i], ...) in the copula (A4)!


## A5 ----------------------------------------------------------------------
A <- matrix(c(4, 2, 3,
              2, 1, 1,
              3, 1, 9), nrow = 3, ncol = 3)
B <- matrix(c(9, 3, 1,
              3, 4, 2,
              1, 2, 16), nrow = 3, ncol = 3)
is.positive.definite(A)   # FALSE
is.positive.definite(B)   # TRUE
det(A[1:2, 1:2])          # 0  -> 2nd leading minor is NOT > 0
# A is NOT positive-definite (minors: 4, 0, -1) -> cannot be used in mvrnorm.
# B is positive-definite (all leading principal minors > 0) -> OK.


# PART B. PARAMETRIC TESTS --------------------------------------------------

## B1 – mean, known sigma ---------------------------------------------------
x_mean <- 103; m0 <- 100; sigma <- 10; n <- 25

# a) REJECTION REGION
# 0) Assumptions: X:N(m, sigma), sigma known
# 1) H0: m = 100     H1: m > 100
# 2) alpha = 0.05
# 3) Z = (X_mean - m0)/sigma * sqrt(n)
# 4) upper-tailed region: F(z_alpha) = 1 - 0.05 = 0.95
qnorm(0.95)                                  # 1.644854
#    K = [1.645, inf)
# 5)
z <- (x_mean - m0) / sigma * sqrt(n)
z                                            # 1.5
# 6) z = 1.5 does NOT fall in K.
#    We may presume that the null hypothesis is true, i.e. that the
#    unknown mean equals 100 ml.

# b) P-VALUE  (points 0-4 the same, z = 1.5)
# 5) H1: > -> area of the RIGHT tail
1 - pnorm(z)                                 # 0.0668072
# 6) p = 0.0668 > alpha = 0.05 -> H0. We may presume that the unknown
#    mean equals 100 ml.

# c) R FUNCTION
z.test(x_mean, mu = m0, stdev = sigma, alternative = "greater", n = n)
# p-value = 0.06681 > 0.05 -> H0 (same conclusion)


## B2 – mean, unknown sigma (dataE4) ---------------------------------------
# a) REJECTION REGION
# 0) Assumptions: X:N(m, sigma)
# 1) H0: m = 1.6     H1: m < 1.6
# 2) alpha = 0.01
# 3) T = (X_mean - m0)/S_hat * sqrt(n),  n-1 df
# 4) lower-tailed region, area alpha = 0.01
n <- length(dataE4)                          # 81
qt(0.01, n - 1)                              # -2.373868
#    K = (-inf, -2.374]
# 5)
t <- (mean(dataE4) - 1.6) / sd(dataE4) * sqrt(n)
t                                            # -6.011874
# 6) t falls in K -> we reject H0 and claim with probability 0.99 that
#    the unknown mean change is smaller than 1.6\%.
#  (n = 81 > 30, so the Z statistic (page 1, eq. 2) could also be used.)

# b) P-VALUE
# 5) H1: < -> area of the LEFT tail
pt(t, n - 1)                                 # 2.596506e-08
# 6) p < alpha -> H1 (same interpretation as above)

# c) TEST ASSUMPTIONS + R FUNCTION
shapiro.test(dataE4)
# H0: X is normally distributed   H1: ~H0    alpha = 0.01
# p = 0.3752 > 0.01 -> H0: we may presume that X is normally distributed,
# so the parametric test can be used.
t.test(dataE4, mu = 1.6, alternative = "less")
# p = 2.597e-08 < 0.01 -> H1: we claim with probability 0.99 that the
# unknown mean is smaller than 1.6\%.


## B3 – variance (dataE6) ---------------------------------------------------
# a) REJECTION REGION
# 0) Assumptions: X:N(m, sigma)
# 1) H0: sigma^2 = 0.06^2 = 0.0036     H1: sigma^2 > 0.0036
# 2) alpha = 0.05
# 3) Chi^2 = (n-1)*S_hat^2 / sigma0^2,  n-1 df
# 4) upper-tailed region
n <- length(dataE6)                          # 64
qchisq(0.05, n - 1, lower.tail = FALSE)      # 82.52873
#    K = [82.529, inf)
# 5)
Chisq <- (n - 1) * var(dataE6) / 0.0036
Chisq                                        # 96.34257
# 6) Chi^2 falls in K -> we reject H0 and claim with probability 0.95 that
#    the unknown variance is greater than 0.0036 (sd greater than 0.06 s).

# b) P-VALUE
pchisq(Chisq, n - 1, lower.tail = FALSE)     # 0.004362337
# 6) p < 0.05 -> H1 (same interpretation)

# c)
shapiro.test(dataE6)   # p = 0.227 > 0.05 -> normality OK
sigma.test(dataE6, sigmasq = 0.0036, alternative = "greater")
# p = 0.004362 < 0.05 -> H1
#  (n = 64 > 30 -> the Z approximation Z = sqrt(2*Chi^2) - sqrt(2n-3)
#   from the formula sheet could also be used.)


## B4 – fraction -------------------------------------------------------------
m <- 52; n <- 400; p0 <- 0.1; q0 <- 1 - p0
# a)
# 0) Assumption: n = 400 > 100
# 1) H0: p = 0.1     H1: p > 0.1
# 2) alpha = 0.05
# 3) Z = (m/n - p0) / sqrt(p0*q0/n)
# 4) upper-tailed region
qnorm(0.95)                                  # 1.644854 -> K = [1.645, inf)
# 5)
z <- (m/n - p0) / sqrt(p0 * q0 / n)
z                                            # 2
# 6) z falls in K -> we reject H0 and claim with probability 0.95 that
#    the unknown fraction of returns is greater than 10\%.

# b)
1 - pnorm(z)                                 # 0.02275013 < 0.05 -> H1

# c)
prop.test(m, n, p = 0.1, alternative = "greater")
# p = 0.02764 < 0.05 -> H1
# (prop.test uses a different statistic (with continuity correction),
#  so its p-value is slightly different from b) – that is OK!)


## B5 – two means, known sigmas (page 2, eq. 1) -----------------------------
# 0) X1:N(m1, sigma1), X2:N(m2, sigma2), sigmas known
# 1) H0: m1 = m2     H1: m1 != m2
# 2) alpha = 0.05
# 3) Z = (X1_mean - X2_mean) / sqrt(sigma1^2/n1 + sigma2^2/n2)
# 4) two-tailed: F(z_alpha) = 0.95 + 0.025 = 0.975
qnorm(0.975)                                 # 1.959964
#    K = (-inf, -1.96] U [1.96, inf)
# 5)
z <- (52 - 49) / sqrt(6^2/40 + 8^2/50)
z                                            # 2.031856
# 6) z falls in K -> we reject H0 and claim with probability 0.95 that the
#    mean weights in the two factories are different.
# b) two tails:
2 * pnorm(-abs(z))                           # 0.0421682 < 0.05 -> H1


## B6 – two means, R functions (dataE13x1, dataE13x2) -----------------------
# Normality of X1:  H0: X1 normal, H1: ~H0, alpha = 0.1
shapiro.test(dataE13x1)    # p = 0.5861 > 0.1 -> normal
# Normality of X2:
shapiro.test(dataE13x2)    # p = 0.7963 > 0.1 -> normal

# Equality of variances – LARGER sample variance goes FIRST:
var(dataE13x1)             # 46401.88
var(dataE13x2)             # 54614.48  <- larger, so x2 is "1"
var.test(dataE13x2, dataE13x1, alternative = "greater")
# H0: sigma2^2 = sigma1^2   H1: sigma2^2 > sigma1^2   alpha = 0.1
# p = 0.3622 > 0.1 -> we may presume the variances are equal
# -> use var.equal = TRUE

# Test of means:
# H0: m_after = m_before     H1: m_after > m_before     alpha = 0.1
t.test(dataE13x2, dataE13x1, alternative = "greater", var.equal = TRUE)
# p = 0.04918 < 0.1 -> H1: we claim with probability 0.9 that the mean
# daily income after the campaign is greater (the campaign worked).


## B7 – two fractions (page 3, eq. 2) ---------------------------------------
m1 <- 475; n1 <- 1000   # before
m2 <- 305; n2 <- 1000   # after
# 0) n1, n2 > 100
# 1) H0: p1 = p2     H1: p1 > p2   (share dropped = before > after)
# 2) alpha = 0.01
# 3) Z = (m1/n1 - m2/n2) / sqrt(p*q/n),
#    p = (m1+m2)/(n1+n2), q = 1-p, n = n1*n2/(n1+n2)
# 4)
qnorm(0.99)                                  # 2.326348 -> K = [2.326, inf)
# 5)
p  <- (m1 + m2) / (n1 + n2)
q  <- 1 - p
nn <- n1 * n2 / (n1 + n2)
z  <- (m1/n1 - m2/n2) / sqrt(p * q / nn)
z                                            # 7.793575
# 6) z in K -> reject H0; with probability 0.99 the share dropped.
1 - pnorm(z)                                 # 3.22e-15 -> H1
prop.test(c(m1, m2), c(n1, n2), alternative = "greater")   # p = 4.68e-15 -> H1
}
}
