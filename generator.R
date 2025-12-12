#
# ============================================
# Generator danych do projektu zaliczeniowego
# Podstawy programowania w metodach ilościowych
# Regresja liniowa i logistyczna
# ============================================

# unikalny seed dla każdego użytkownika
uid <- Sys.info()[["user"]]
seed <- sum(utf8ToInt(uid)) %% 10000
set.seed(seed)

n <- 180

wiek <- sample(20:65, n, replace = TRUE)
edukacja <- round(rnorm(n, 14, 2))
dochod <- round(exp(rnorm(n, 8, 0.4)))
stres <- round(runif(n, 1, 10))

aktywnosc <- pmax(
  0,
  round(rnorm(n, 5 - 0.3 * stres, 1.5), 1)
)

decyzja <- rbinom(
  n,
  1,
  plogis(
    -1.5 +
      0.05 * edukacja -
      0.04 * stres +
      0.000015 * dochod
  )
)

dane <- data.frame(
  wiek,
  edukacja,
  dochod,
  stres,
  aktywnosc,
  decyzja
)

rm(uid, seed, n)
