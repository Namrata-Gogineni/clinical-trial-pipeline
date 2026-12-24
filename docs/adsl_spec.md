# ADSL derivation spec

| Variable | Label | Source | Derivation |
|---|---|---|---|
| STUDYID | Study identifier | DM.STUDYID | Copied |
| USUBJID | Unique subject identifier | DM.USUBJID | Copied; must be unique |
| TRT01P | Planned treatment for period 1 | DM.ARM | Copied |
| TRT01A | Actual treatment for period 1 | DM.ACTARM | Copied |
| AGE | Age (years) | DM.AGE | Copied |
| AGEGR1 | Age group 1 | DM.AGE | "<65" if AGE < 65; "65-80" if 65 ≤ AGE ≤ 80; ">80" if AGE > 80; missing if AGE missing |
| SEX | Sex | DM.SEX | Copied |
| RACE | Race | DM.RACE | Copied |
| SAFFL | Safety population flag | DM.ACTARM | "N" if ACTARM is missing, "Screen Failure", "Not Assigned" or "Not Treated"; otherwise "Y" (simplified; full rule also requires a dose in EX) |
