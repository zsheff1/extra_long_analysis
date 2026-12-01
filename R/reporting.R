report_correlation <- function(test, sigfigs = 3) {
  test <- test |>
    broom::tidy() |>
    janitor::clean_names()

  df <- round(unname(test$parameter), digits = 2)
  r <- signif(unname(test$estimate), digits = sigfigs)
  p <- test$p_value
  ci_5 <- signif(test$conf_low, digits = sigfigs)
  ci_95 <- signif(test$conf_high, digits = sigfigs)

  if (p < 0.001) {
    p <- 0.001
    p_operator <- "<"
  } else {
    p <- signif(p, digits = sigfigs)
    p_operator <- "="
  }

  stringr::str_c(
    stringr::str_c("r(", df, ") = ", r),
    stringr::str_c("p", p_operator, p, sep = " "),
    stringr::str_c("95% CI [", ci_5, ", ", ci_95, "]"),
    sep = ", "
  )
}

report_t_test <- function(test, sigfigs = 3) {
  test <- test |>
    broom::tidy() |>
    janitor::clean_names()

  df <- round(unname(test$parameter), digits = 2)
  t <- signif(unname(test$statistic), digits = sigfigs)
  p <- test$p_value
  ci_5 <- signif(test$conf_low, digits = sigfigs)
  ci_95 <- signif(test$conf_high, digits = sigfigs)

  if (p < 0.001) {
    p <- 0.001
    p_operator <- "<"
  } else {
    p <- signif(p, digits = sigfigs)
    p_operator <- "="
  }

  stringr::str_c(
    stringr::str_c("t(", df, ") = ", t),
    stringr::str_c("p", p_operator, p, sep = " "),
    stringr::str_c("95% CI [", ci_5, ", ", ci_95, "]"),
    sep = ", "
  )
}

report_aic <- function(models) {
  models |>
    tibble::enframe(name = "identifier", value = "model") |>
    dplyr::mutate(
      formula = purrr::map_chr(model, \(x) deparse1(stats::formula(x$gam))),
      df = purrr::map_dbl(model, \(x) attr(stats::logLik(x$lme), "df")),
      aic = purrr::map_dbl(model, \(x) stats::AIC(x$lme)),
      delta_aic = aic - min(aic)
    ) |>
    dplyr::select(-model) |>
    dplyr::arrange(delta_aic)
}

report_lme <- function(test, term) {
  x <- test |>
    broom.mixed::tidy(effect = "fixed", conf.int = TRUE) |>
    janitor::clean_names() |>
    dplyr::filter(term == .env$term)

  sprintf(
    "β = %.3f, 95%% CI [%.3f, %.3f], %s",
    x$estimate,
    x$conf_low,
    x$conf_high,
    ifelse(
      x$p_value < 0.001,
      "p < .001",
      sprintf("p = %.3f", x$p_value)
    )
  )
}

demo_summarize <- function(raw, group) {
  raw |>
    dplyr::mutate(
      race = forcats::fct_other(race, keep = c("White", "Black"))
    ) |>
    dplyr::summarize(
      n_sub = dplyr::n_distinct(bblid),
      n_ses = dplyr::n_distinct(scanid),
      age_mean = mean(age, na.rm = TRUE),
      age_sd = sd(age, na.rm = TRUE),
      male_n = sum(sex == "Male"),
      female_n = sum(sex == "Female"),
      dx_td_n = sum(dx_3 == "TD", na.rm = TRUE),
      dx_ps_n = sum(dx_3 == "PS", na.rm = TRUE),
      dx_op_n = sum(dx_3 == "OP", na.rm = TRUE),
      trauma_mean = mean(trauma, na.rm = TRUE),
      trauma_sd = sd(trauma, na.rm = TRUE),
      ses_mean = mean(ses, na.rm = TRUE),
      ses_sd = sd(ses, na.rm = TRUE),
      race_w_n = sum(race == "White", na.rm = TRUE),
      race_b_n = sum(race == "Black", na.rm = TRUE),
      race_o_n = sum(race == "Other", na.rm = TRUE),
    ) |>
    dplyr::mutate(
      participants = as.character(n_sub),
      sessions = as.character(n_ses),
      age = sprintf("%.2f (%.2f)", age_mean, age_sd),
      male = sprintf("%d (%.2f%%)", male_n, (male_n * 100 / n_ses)),
      female = sprintf("%d (%.2f%%)", female_n, (female_n * 100 / n_ses)),
      TD = sprintf("%d (%.2f%%)", dx_td_n, (dx_td_n * 100 / n_ses)),
      PS = sprintf("%d (%.2f%%)", dx_ps_n, (dx_ps_n * 100 / n_ses)),
      OP = sprintf("%d (%.2f%%)", dx_op_n, (dx_op_n * 100 / n_ses)),
      trauma = sprintf("%.2f (%.2f)", trauma_mean, trauma_sd),
      ses = sprintf("%.2f (%.2f)", ses_mean, ses_sd),
      White = sprintf("%d (%.2f%%)", race_w_n, (race_w_n * 100 / n_ses)),
      Black = sprintf("%d (%.2f%%)", race_b_n, (race_b_n * 100 / n_ses)),
      Other = sprintf("%d (%.2f%%)", race_o_n, (race_o_n * 100 / n_ses))
    ) |>
    dplyr::select(
      age, participants, sessions, male, female, TD, PS, OP, trauma, ses, White,
      Black, Other
    ) |>
    tidyr::pivot_longer(
      cols = tidyselect::everything(),
      names_to = "char",
      values_to = group
    )
}
