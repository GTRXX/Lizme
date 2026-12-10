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
\preformatted{install.packages(c("TeachingDemos", "mvnormtest", "matrixcalc", "plot3D"))

library(MASS)           # mvrnorm
library(TeachingDemos)  # z.test, sigma.test
library(mvnormtest)     # mshapiro.test
library(matrixcalc)     # is.positive.definite

load("CI_data.RData")   # dataE2 ... dataE9
load("T_data.RData")    # dataE13x1 ... dataE22x2}
}
\section{1. MM3: 7 parametric tests (formulas and R functions)}{

ALWAYS WRITE EVERY POINT 0), 1), 2) ... 6) - FREE POINTS.

\subsection{1. Mean (known sigma)}{
Assumption: \eqn{X \sim N(m, \sigma)}{X:N(m, sigma)}, sigma known.

\deqn{Z = \frac{\bar{X} - m_0}{\sigma}\sqrt{n}}{Z = (x_mean - m0) / sigma * sqrt(n)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R:
\preformatted{z <- (x_mean - m0) / sigma * sqrt(n)
z.test(x_mean, mu = m0, stdev = sigma, alternative = "two.sided", n = n)}
}

\subsection{2. Mean (large sample)}{
Assumption: \eqn{n > 30}{n > 30}, unknown \eqn{\sigma}{sigma}.

\deqn{Z = \frac{\bar{X} - m_0}{S}\sqrt{n}}{Z = (x_mean - m0) / S * sqrt(n)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R:
\preformatted{z <- (mean(data) - m0) / sd(data) * sqrt(n)
t.test(data, mu = m0, alternative = "two.sided")}
}

\subsection{3. Mean (small sample)}{
Assumption: \eqn{X \sim N(m, \sigma)}{X:N(m, sigma)}, \eqn{n \le 30}{n <= 30}.

\deqn{T = \frac{\bar{X} - m_0}{\hat{S}}\sqrt{n}}{T = (x_mean - m0) / S_hat * sqrt(n)}

Distribution: Student's t, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{t <- (mean(data) - m0) / sd(data) * sqrt(n)
shapiro.test(data)
t.test(data, mu = m0, alternative = "less")}
}

\subsection{4. Proportion}{
Assumption: \eqn{n > 100}{n > 100}.

\deqn{Z = \frac{\frac{m}{n} - p_0}{\sqrt{\frac{p_0 q_0}{n}}}}{Z = (m/n - p0) / sqrt(p0 * q0 / n),  q0 = 1 - p0}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R:
\preformatted{q0 <- 1 - p0
z <- (m/n - p0) / sqrt(p0 * q0 / n)
prop.test(m, n, p = p0, alternative = "two.sided")}
}

\subsection{5. Variance / SD}{
Assumption: \eqn{X \sim N(m, \sigma)}{X:N(m, sigma)}.

\deqn{\chi^2 = \frac{(n-1)\hat{S}^2}{\sigma_0^2}}{Chisq = (n - 1) * S_hat^2 / sigma_0^2}

Distribution: \eqn{\chi^2}{chi^2}, \eqn{df = n - 1}{df = n - 1}.

R:
\preformatted{sigma0sq <- 0.06^2
Chisq <- (n - 1) * var(data) / sigma0sq
shapiro.test(data)
sigma.test(data, sigmasq = sigma0sq, alternative = "greater")}
}

\subsection{6. Correlation (X, Y)}{
Assumption: bivariate normality of X and Y.

\deqn{T = \frac{r}{\sqrt{1 - r^2}}\sqrt{n - 2}}{T = r / sqrt(1 - r^2) * sqrt(n - 2)}

where \code{n <- nrow(data)}.

Distribution: Student's t, \eqn{df = n - 2}{df = n - 2}.

R:
\preformatted{r <- cor(data[, 1], data[, 2])
t <- r / sqrt(1 - r^2) * sqrt(n - 2)
mshapiro.test(t(data))   # variables in rows (not in columns)
cor.test(data[, 1], data[, 2], alternative = "two.sided")}
}

\subsection{7. Two means (known sigma1, sigma2)}{
\eqn{H_0: m_1 = m_2}{H0: m1 = m2}.

Assumption: \eqn{X_1 \sim N(m_1, \sigma_1)}{X1:N(m1, sigma1)}; \eqn{X_2 \sim N(m_2, \sigma_2)}{X2:N(m2, sigma2)}, known \eqn{\sigma_1, \sigma_2}{sigma1, sigma2}.

\deqn{Z = \frac{\bar{X}_1 - \bar{X}_2}{\sqrt{\frac{\sigma_1^2}{n_1} + \frac{\sigma_2^2}{n_2}}}}{Z = (x_mean1 - x_mean2) / sqrt(sigma1^2 / n1 + sigma2^2 / n2)}

Distribution: \eqn{N(0,1)}{N(0,1)}.

R: no built-in function - compute by hand:
\preformatted{z <- (x_mean1 - x_mean2) / sqrt(sigma1^2/n1 + sigma2^2/n2)}
}
}

\section{2. Rejection regions and p-value in R}{
Rejection region K and p-value depending on the alternative hypothesis H1
(examples for the normal distribution; for t use \code{qt(..., n - 1)} /
\code{pt(..., n - 1)}).

\subsection{Table}{
\tabular{llll}{
  \bold{H1} \tab \bold{alternative} \tab \bold{Rejection region K} \tab \bold{p-value} \cr
  m =/= m0 (two tails) \tab \code{"two.sided"} \tab (-inf, -z_alfa] u [z_alfa, inf), z_alfa = \code{qnorm(1 - alfa/2)} \tab \code{2 * pnorm(abs(z), lower.tail = FALSE)} \cr
  m > m0 (upper tail) \tab \code{"greater"} \tab [z_alfa, inf), z_alfa = \code{qnorm(1 - alfa)} \tab \code{1 - pnorm(z)} \cr
  m < m0 (lower tail) \tab \code{"less"} \tab (-inf, z_alfa], z_alfa = \code{qnorm(alfa)} (negative) \tab \code{pnorm(z)} \cr
}
}

\subsection{How I find the critical value}{
\preformatted{# alfa = 0,1, H1 =/= -> area inside = 0,9, each tail = 0,05
# F(z_alfa) = 0,9 + 0,05 = 0,95
qnorm(0.95)        # 1,64  -> K = (-inf, -1,64] u [1,64, inf)

# alfa = 0,1, H1 <  -> F(-z_alfa) = 0,1
qnorm(0.1)         # -1,28 -> K = (-inf, -1,28]

# alfa = 0,05, H1 > (chi-square, upper tail)
qchisq(0.05, n - 1, lower.tail = FALSE)   # K = [23.685, inf)}

Common values: \code{qnorm(0.9)} = 1.28, \code{qnorm(0.95)} = 1.645,
\code{qnorm(0.975)} = 1.96, \code{qnorm(0.99)} = 2.326, \code{qnorm(0.995)} = 2.576.
}

\subsection{Distribution functions in R}{
\itemize{
  \item for Z: \code{qnorm()} / \code{pnorm()}
  \item for T: \code{qt(..., n - 1)} / \code{pt(..., n - 1)} (correlation: \code{n - 2})
  \item for Chisq: \code{qchisq(..., n - 1)} / \code{pchisq(..., n - 1)}
  \item for F: \code{qf(..., n1 - 1, n2 - 1)} / \code{pf(..., n1 - 1, n2 - 1)}
}
}
}

\section{3. Interpreting the result (professor's wording)}{

\preformatted{#    p <= alfa == H1
#    p >  alfa == H0}

\subsection{If p <= alfa (statistic falls in the rejection region) -> H1}{
\emph{"We reject the null hypothesis. We claim with probability 1 - alfa = 0,9
that the alternative hypothesis is true i. e. that the unknown mean is LOWER
than 20mm."}
}

\subsection{If p > alfa (statistic does NOT fall in the rejection region) -> H0}{
\emph{"We may presume that the null hypothesis is true. We may presume that
the unknown mean is equal 1,6."}

\bold{Do not state any probability here!}
}

\subsection{Shapiro test (normality)}{
\preformatted{# H0: F(x) = Fn(x)     (X is normally distributed)
# H1: ~ H0             (X is not normally distributed)
# p > alfa -> We may presume that null hypothesis is true, we may presume
#             that variable is normally distributed. Hence, we use the
#             parametric test.}
}
}

\section{4A. MM2: Bivariate Normal}{
On the diagonal of the matrix put the \bold{variances} (sd^2!); off the
diagonal put the \bold{covariance} Cov(X1,X2) = rho * sd1 * sd2:

\deqn{\Sigma = \left[\begin{array}{cc} \sigma_1^2 & \rho\sigma_1\sigma_2 \\ \rho\sigma_1\sigma_2 & \sigma_2^2 \end{array}\right]}{Sigma = [ sd1^2, rho*sd1*sd2 ; rho*sd1*sd2, sd2^2 ]}

\subsection{Code}{
\preformatted{library(MASS)

# variance - standard deviations squared == 1^2, 3^2
# covariance - 0.5 = Cov(X1,X2)/1*3 == 1,5
Sigma <- matrix(c(1, 1.5, 1.5, 9), nrow = 2, ncol = 2)

set.seed(111)                       # DIRECTLY before mvrnorm!
XY <- mvrnorm(n = 500, mu = c(100, 50), Sigma = Sigma)
XY[1:3, ]

hist(XY[, 1])
hist(XY[, 2])
plot(XY)}
}

\subsection{Trivariate - check positive-definiteness first}{
\preformatted{Sigma3 <- matrix(c(4, 2, 1,
                   2, 9, 3,
                   1, 3, 16), nrow = 3, ncol = 3)
library(matrixcalc)
is.positive.definite(Sigma3)        # must be TRUE

set.seed(111)
XYZ <- mvrnorm(n = 500, mu = c(10, 20, 30), Sigma = Sigma3)
hist(XYZ[, 1]); hist(XYZ[, 2]); hist(XYZ[, 3])
library(plot3D)
scatter3D(XYZ[, 1], XYZ[, 2], XYZ[, 3], theta = 30)}
}
}

\section{4B. MM2: Univariate Shifted Gamma}{
Given: mean \code{y_mu}, variance \code{y_sig2} (= sd^2!),
third standardized moment (skewness) \code{y_as}.

\deqn{k = \frac{4}{as^2}, \quad \theta = \sqrt{\frac{\sigma^2}{k}}, \quad EX = k \theta}{k = 4 / y_as^2,   Teta = sqrt(y_sig2 / k),   EX = k * Teta}

\subsection{Code}{
\preformatted{set.seed(111)
n <- 500  # Number of observations.

y_mu <- 100
y_sig2 <- 1^2     # variance = sd^2
y_as <- 0.5

k <- 4 / (y_as^2)              # From skewness = 2 / sqrt(k).
Teta <- sqrt(y_sig2 / k)       # From variance = k * theta^2.
EX <- k * Teta                 # Mean of the unshifted gamma variable.

y <- rgamma(n, shape = k, scale = Teta) - EX + y_mu
y[1:3]
hist(y)}
}
}

\section{4C. MM2: Gaussian Copula + Shifted Gamma (2D)}{

\subsection{Steps}{
\enumerate{
  \item \bold{Parameters:} \code{set.seed(111)} ONCE at the start; means, variances
    (sd^2!), skewness and \code{rho_xy}.
  \item \bold{Correlation matrix + 2D standard normal:}
    \code{M_kor}, \code{AB <- mvrnorm(n = n, mu = c(0, 0), Sigma = M_kor)}
  \item \bold{Map to [0, 1]:} \code{U <- pnorm(AB)}
  \item \bold{Map to shifted gamma with qgamma:} \code{U[, 1]} for x,
    \code{U[, 2]} for y, then histograms + scatterplot.
}
}

\subsection{Code}{
\preformatted{library(MASS)

set.seed(111)
n <- 500

x_mu <- 100
y_mu <- 50

x_sig2 <- 1^2   # variance = sd^2
y_sig2 <- 3^2

x_as <- 0.5
y_as <- 1

rho_xy <- 0.5

M_kor <- matrix(c(1, rho_xy, rho_xy, 1), nrow = 2, ncol = 2)
AB <- mvrnorm(n = n, mu = c(0, 0), Sigma = M_kor)
U <- pnorm(AB)

k_x <- 4 / (x_as^2)
Teta_x <- sqrt(x_sig2 / k_x)
EX <- k_x * Teta_x
x <- qgamma(U[, 1], shape = k_x, scale = Teta_x) - EX + x_mu

k_y <- 4 / (y_as^2)
Teta_y <- sqrt(y_sig2 / k_y)
EY <- k_y * Teta_y
y <- qgamma(U[, 2], shape = k_y, scale = Teta_y) - EY + y_mu

x[1:3]   # 99.44891 100.07673  99.17701
y[1:3]   # 52.49840  47.67617  50.29182
hist(x)
hist(y)
plot(x, y)}
}
}

\section{5. Exam pitfalls (checklist)}{
\itemize{
  \item \bold{set.seed(111) directly before the generation} you report - not
    before \code{var(mvrnorm(...))} and then a second \code{mvrnorm} without seed.
  \item \bold{sd vs variance:} \code{rnorm(n, mean, SD)}; in \code{Sigma}, \code{y_sig2},
    \code{sigma0sq} and \code{sigmasq =} you need the VARIANCE (sd^2).
  \item \bold{Right tail:} use EITHER \code{1 - pt(t, n - 1)} OR
    \code{pt(t, n - 1, lower.tail = FALSE)} - never both together.
  \item \bold{Two tails:} \code{2 * pnorm(abs(z), lower.tail = FALSE)} - with
    \code{abs()} it works for negative z too.
  \item \bold{Correlation (E8):} \code{n <- nrow(data)} (not \code{length}), df = n - 2,
    and \code{mshapiro.test(t(data))} - variables in rows.
  \item \bold{Gamma:} \code{rgamma()} for one variable, \code{qgamma(U[, 1], ...)} in
    the copula; always write \code{scale = Teta}.
  \item \bold{var.test:} the LARGER sample variance goes first (F > 1).
  \item \bold{Interpretation:} probability 1 - alfa (alfa = 0,01 -> 0,99, not 0,95!);
    after \code{t.test} write about the mean, not about normality.
  \item \bold{Do not overwrite R functions:} do not name variables \code{var},
    \code{mean}, \code{sd} or \code{t} if you still need them (e.g. \code{t(data)}).
}
}

\section{6. Worked examples by task type}{

\subsection{Packages (start of the script)}{
\preformatted{library(MASS)
library(TeachingDemos)
library(mvnormtest)
load("CI_data.RData")
load("T_data.RData")}
}

\subsection{1. One mean, known sigma (Z-test, E1)}{
\preformatted{#0) assumption = X:N(m, sigma), sigma known
#1) H0: m = 12; H1: m =/= 12
#2) alfa = 0,01
#3) Z = (x_mean - m0)/sigma * sqrt(n)
#4) two-tailed, each tail = 0,005 -> F(z_alfa) = 0,99 + 0,005 = 0,995

x_mean <- 11
m0 <- 12
sigma <- 0.5
n <- 100

qnorm(0.995)
    # K = (-inf, -2,576] u [2,576, inf)

#5)
z <- (x_mean - m0) / sigma * sqrt(n)
z
    # z = -20

#6) z falls into rejection region; We reject null hypothesis. We claim with
#   probability 1 - alfa = 0,99 that the unknown mean is NOT EQUAL 12 ounces

#b) p-value = area of both tails
2 * pnorm(abs(z), lower.tail = FALSE)
    # p = 5.5e-89 < alfa == H1

#c)
z.test(x_mean, mu = m0, stdev = sigma, alternative = "two.sided", n = n)}
}

\subsection{2. One mean, unknown sigma (t-test, E17)}{
\preformatted{#0) assumptions = X:N(m, sigma)
#1) H0: m = 490; H1: m > 490
#2) alfa = 0,1
#3) T = ((mean(x) - m0)/S^)*sqrt(n)
#4) upper tail, F(t_alfa) = 1 - 0,1 = 0,9

n <- length(dataE17)
qt(0.9, n - 1)
    # K = [1,363, inf)

#5)
x_mean <- mean(dataE17)
m0 <- 490
t <- (x_mean - m0) / sd(dataE17) * sqrt(n)
t
    # t = -3,75

#6) t doesnt fall in rejection region; We may presume that null hypothesis
#   is true. We may presume that the unknown mean is equal 490F.

#b) area of right tail = p-value
1 - pt(t, n - 1)
    # p = 0,998 > alfa == H0

#c)
shapiro.test(dataE17)    # p = 0,888 > alfa -> normal
t.test(dataE17, alternative = "greater", mu = 490)}
}

\subsection{3. One proportion / fraction (Z-test, E7)}{
\preformatted{#0) assumption: n = 1000 > 100
#1) H0: p = 0.1; H1: p =/= 0.1
#2) alfa = 0,05
#3) Z = (m/n - p_0)/sqrt[(p_0*q_0)/n]
#4) two-tailed, F(Z_alfa) = 0.95 + 0.025 = 0.975

qnorm(0.975)
    # K = (-inf., -1.96] u [1.96, inf.)

#5)
p0 <- 0.1
q0 <- 1 - p0
n <- 1000
m <- 110
z <- (m/n - p0) / sqrt(p0 * q0 / n)
z
    # z = 1.05

#6) z doesn't fall into rejection region. We may presume that null
#   hypothesis is true. We may presume that the unknown fraction equals 0.1.

#b)
2 * pnorm(abs(z), lower.tail = FALSE)
    # p = 0.2918 > alfa == H0

#c)
prop.test(m, n, p = 0.1, alternative = "two.sided")
    # p = 0.3166 (different statistic - slightly different p, OK)}
}

\subsection{4. Variance / standard deviation (chi-squared, E5)}{
\preformatted{#0) assumption: X:N(m, sigma)
#1) H0: sigma^2 = (0,06)^2; H1: sigma^2 > (0,06)^2
#2) alfa = 0,05
#3) X^2 = (n-1)*S_hat^2/sigma_0^2
#4) upper tail

n <- length(dataE5)
qchisq(0.05, n - 1, lower.tail = FALSE)
    # K = [23.685, inf.)

#5)
sigma0sq <- 0.06^2
Chisq <- (n - 1) * var(dataE5) / sigma0sq
Chisq
    # X^2 = 16.88887

#6) X^2 doesn't belong into rejection region. We may presume that the
#   unknown variance equals 0.0036 (sd equals 0.06)

#b)
pchisq(Chisq, n - 1, lower.tail = FALSE)
    # p = 0.262 > alfa == H0

#c)
shapiro.test(dataE5)     # p = 0.5372 -> normal
sigma.test(dataE5, sigmasq = 0.0036, alternative = "greater")}
}

\subsection{5. Significance of correlation (t-test, E8)}{
\preformatted{#0) assumptions: bivariate normality of X and Y
#1) H0: cor = 0; H1: cor =/= 0
#2) alfa = 0.01
#3) T = [r/sqrt(1-r^2)]*sqrt(n-2)
#4) two-tailed, F(t_alfa) = 0.99 + 0.005 = 0.995

n <- nrow(dataE8)
qt(0.995, n - 2)
    # K = (-inf., -2.878] u [2.878, inf.)

#5)
r <- cor(dataE8[, 1], dataE8[, 2])
t <- r / sqrt(1 - r^2) * sqrt(n - 2)
t
    # t = 3.643

#6) t falls into rejection region. We reject the null hypothesis and claim
#   with probability 0.99 that the unknown correlation coefficient is
#   significant.

#b)
2 * pt(abs(t), n - 2, lower.tail = FALSE)
    # p = 0.00186 < alfa == H1

#c)
mshapiro.test(t(dataE8))   # variables in rows
cor.test(dataE8[, 1], dataE8[, 2], alternative = "two.sided")}
}

\subsection{6. Two means and two variances (E13, E14, E15)}{
\preformatted{# Variant A: large samples (n1 > 30, n2 > 30) - Z, E14
#0) assumptions: finite variances, n1 > 30, n2 > 30
#1) H0: m1 = m2; H1: m1 < m2   (income before < income after)
#2) alfa = 0.1
#3) Z = (x_mean1 - x_mean2)/sqrt(S_1^2/n1 + S_2^2/n2)
#4) lower tail
qnorm(0.1)
    # K = (-inf, -1.28]
#5)
n1 <- length(dataE14x1)
n2 <- length(dataE14x2)
S_square_1 <- var(dataE14x1) * (n1 - 1) / n1   # S^2, not S_hat^2
S_square_2 <- var(dataE14x2) * (n2 - 1) / n2
z <- (mean(dataE14x1) - mean(dataE14x2)) / sqrt(S_square_1/n1 + S_square_2/n2)
z
    # z = -4.686 -> falls into K
#b) area of left tail = p-value
pnorm(z)
    # p = 1.39e-06 < alfa == H1

# Variant B: R functions (E13, alfa = 0.1)
shapiro.test(dataE13x1)          # p = 0.586 -> normal
shapiro.test(dataE13x2)          # p = 0.796 -> normal

var(dataE13x1)                   # 46401.88
var(dataE13x2)                   # 54614.48  <- larger sample variance FIRST
var.test(dataE13x2, dataE13x1, ratio = 1, alternative = "greater")
    # p = 0.362 > alfa -> equal variances -> var.equal = TRUE

#H0: m_after = m_before; H1: m_after > m_before
t.test(dataE13x2, dataE13x1, alternative = "greater", var.equal = TRUE)
    # p = 0.0492 < alfa == H1 - the campaign increased the mean income

# Equality of variances (E15)
#H0: sigma_1^2 = sigma_2^2; H1: sigma_1^2 > sigma_2^2
var.test(dataE15x1, dataE15x2, ratio = 1, alternative = "greater")}
}

\subsection{7. MM2: Bivariate normal (Homework2 Ex. 2)}{
\preformatted{Sigma <- matrix(c(1, 1.5, 1.5, 9), nrow = 2, ncol = 2)

set.seed(111)
XY <- mvrnorm(n = 500, mu = c(100, 50), Sigma = Sigma)
XY[1:3, ]
#          [,1]     [,2]
# [1,]  98.95595 50.91725
# [2,] 100.56917 48.87328
# [3,]  98.93656 49.22847

hist(XY[, 1])
hist(XY[, 2])
plot(XY)}
}

\subsection{8. MM2: Shifted gamma (Homework2 Ex. 3)}{
\preformatted{set.seed(111)
n <- 500

y_mu <- 100
y_sig2 <- 1
y_as <- 0.5

k <- 4 / (y_as^2)
Teta <- sqrt(y_sig2 / k)
EX <- k * Teta

y <- rgamma(n, shape = k, scale = Teta) - EX + y_mu
y[1:3]     # 100.10997  99.55631  99.67475
hist(y)}
}

\subsection{9. MM2: Gaussian copula + shifted gamma (Homework2 Ex. 4)}{
See section 4C - full code with checked results
(x: 99.44891 100.07673 99.17701, y: 52.49840 47.67617 50.29182).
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
