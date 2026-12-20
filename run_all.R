# this script is completely vibecoded btw

scripts <- c(
  "importing.R",
  "cleaningNpreprocessing.R",
  "spiltting Data.R",
  "visualising.R",
  "T-testing.R",
  "Anova.R",
  "regression.R",
  "k-meanClustring.R"
)

dir.create("output/logs", recursive = TRUE, showWarnings = FALSE)
dir.create("output/plots", recursive = TRUE, showWarnings = FALSE)

for (script in scripts) {
  name <- tools::file_path_sans_ext(script)
  cat("Running", script, "... ")

  pdf(file.path("output/plots", paste0(name, ".pdf")), width = 10, height = 7)
  log_con <- file(file.path("output/logs", paste0(name, ".txt")), open = "wt")
  sink(log_con)
  sink(log_con, type = "message")

  ok <- tryCatch({
    source(file.path("src", script), echo = TRUE, max.deparse.length = Inf, local = globalenv())
    TRUE
  }, error = function(e) {
    message("ERROR: ", conditionMessage(e))
    FALSE
  }, finally = {
    sink(type = "message")
    sink()
    close(log_con)
    dev.off()
  })

  if (!ok) stop(script, " failed; see output/logs/", name, ".txt")
  cat("done\n")
}

cat("\nAll scripts finished. Logs in output/logs, plots in output/plots.\n")
