#!/usr/bin/env Rscript
# Demo for the hair_multiomics repository.
# Summarizes GSTP1 RPM in the mouse bulk RNA-seq validation data
# (3 Ctrl, 3 Gstp1-knockdown, 3 Gstp1-overexpression samples).
# Requires only base R. Run from the repository root:
#   Rscript demo/run_demo.R

data_file <- file.path("HairGraying _multiomics", "05GSTP1_validation", "data", "mouseGstp1_RPM.csv")

if (!file.exists(data_file)) {
  stop("Demo data not found: ", data_file,
       "\nRun this script from the repository root (hair_multiomics/).")
}

d <- read.csv(data_file, stringsAsFactors = FALSE)
d$Group <- factor(d$Group, levels = c("Ctrl", "KD", "OE"))

res <- data.frame(
  Group = levels(d$Group),
  n = as.integer(table(d$Group)),
  mean_RPM = as.numeric(tapply(d$RPM, d$Group, mean)),
  sd_RPM = as.numeric(tapply(d$RPM, d$Group, sd))
)
res$mean_RPM <- round(res$mean_RPM, 3)
res$sd_RPM <- round(res$sd_RPM, 3)

cat("GSTP1 RPM summary (mouse bulk RNA-seq validation data)\n")
print(res, row.names = FALSE)

fc_oe <- mean(d$RPM[d$Group == "OE"]) / mean(d$RPM[d$Group == "Ctrl"])
fc_kd <- mean(d$RPM[d$Group == "KD"]) / mean(d$RPM[d$Group == "Ctrl"])
cat(sprintf("\nFold change vs Ctrl: KD = %.2f, OE = %.1f\n", fc_kd, fc_oe))
