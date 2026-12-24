# Build ADSL from the CDISC pilot study SDTM data in {pharmaversesdtm}
# Run from the project root:  Rscript scripts/01_build_adsl.R

source("R/derive_adsl.R")

dm <- pharmaversesdtm::dm

adsl <- derive_adsl(dm)

dir.create("outputs", showWarnings = FALSE)
saveRDS(adsl, "outputs/adsl.rds")

message("ADSL built: ", nrow(adsl), " subjects, ",
        sum(adsl$SAFFL == "Y"), " in the safety population.")
print(table(adsl$TRT01A, adsl$AGEGR1, useNA = "ifany"))
