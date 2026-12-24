source(testthat::test_path("..", "..", "R", "derive_adsl.R"))

mock_dm <- data.frame(
  STUDYID = "CDISCPILOT01",
  USUBJID = c("01-701-1015", "01-701-1023", "01-701-1028", "01-701-1033"),
  ARM     = c("Placebo", "Xanomeline High Dose", "Screen Failure", "Placebo"),
  ACTARM  = c("Placebo", "Xanomeline High Dose", "Screen Failure", "Placebo"),
  AGE     = c(63, 65, 81, NA),
  SEX     = c("F", "M", "M", "F"),
  RACE    = "WHITE",
  stringsAsFactors = FALSE
)

test_that("age groups follow the pilot study cut-offs, including boundaries", {
  expect_equal(derive_agegr1(c(64, 65, 80, 81, NA)),
               c("<65", "65-80", "65-80", ">80", NA))
})

test_that("screen failures are excluded from the safety population", {
  expect_equal(derive_saffl(c("Placebo", "Screen Failure", NA)),
               c("Y", "N", "N"))
})

test_that("ADSL has one row per subject and the expected variables", {
  adsl <- derive_adsl(mock_dm)
  expect_equal(nrow(adsl), nrow(mock_dm))
  expect_false(any(duplicated(adsl$USUBJID)))
  expect_true(all(c("TRT01P", "TRT01A", "AGEGR1", "SAFFL") %in% names(adsl)))
})

test_that("derive_adsl stops on duplicate subjects", {
  expect_error(derive_adsl(rbind(mock_dm, mock_dm[1, ])), "duplicate USUBJID")
})

test_that("derive_adsl stops when a required variable is missing", {
  expect_error(derive_adsl(mock_dm[, names(mock_dm) != "AGE"]), "AGE")
})
