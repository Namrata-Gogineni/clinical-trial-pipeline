#' Derive ADSL (Subject-Level Analysis Dataset) from SDTM DM
#'
#' A first, simplified ADSL built with dplyr so every derivation is visible.
#' Later versions will rebuild this with the {admiral} package.

library(dplyr)

#' Derive the age group used in the CDISC pilot study (AGEGR1)
#'
#' @param age Numeric vector of ages in years.
#' @return Character vector: "<65", "65-80", ">80", or NA for missing age.
derive_agegr1 <- function(age) {
  dplyr::case_when(
    is.na(age) ~ NA_character_,
    age < 65 ~ "<65",
    age <= 80 ~ "65-80",
    TRUE ~ ">80"
  )
}

#' Derive the safety population flag (SAFFL)
#'
#' Simplified rule: a subject is in the safety population if they were
#' assigned to a treatment arm (not a screen failure or not assigned).
#' A full ADSL would also check for at least one dose in SDTM EX.
#'
#' @param actarm Character vector of actual arm (ACTARM).
#' @return "Y" or "N".
derive_saffl <- function(actarm) {
  not_treated <- c("Screen Failure", "Not Assigned", "Not Treated", "")
  ifelse(is.na(actarm) | actarm %in% not_treated, "N", "Y")
}

#' Build ADSL from an SDTM DM dataset
#'
#' @param dm A data frame with SDTM DM variables.
#' @return A data frame with one row per subject.
derive_adsl <- function(dm) {
  required <- c("STUDYID", "USUBJID", "ARM", "ACTARM", "AGE", "SEX", "RACE")
  missing_vars <- setdiff(required, names(dm))
  if (length(missing_vars) > 0) {
    stop("DM is missing required variables: ",
         paste(missing_vars, collapse = ", "))
  }
  if (anyDuplicated(dm$USUBJID) > 0) {
    stop("DM must have one row per subject (duplicate USUBJID found).")
  }

  dm %>%
    transmute(
      STUDYID,
      USUBJID,
      TRT01P = ARM,
      TRT01A = ACTARM,
      AGE,
      AGEGR1 = derive_agegr1(AGE),
      SEX,
      RACE,
      SAFFL = derive_saffl(ACTARM)
    )
}
