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

  plot_dir <- file.path("output/plots", name)
  dir.create(plot_dir, recursive = TRUE, showWarnings = FALSE)
  unlink(file.path(plot_dir, "*.png"))
  png(file.path(plot_dir, "%02d.png"), width = 10, height = 7, units = "in", res = 150)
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

figs <- c(
  "age dist.png"                     = "visualising/01.png",
  "chart.png"                        = "visualising/02.png",
  "goaldist.png"                     = "visualising/03.png",
  "avgGoalsBypos.png"                = "visualising/04.png",
  "goalsVSminutesPlayed.png"         = "visualising/05.png",
  "avgAssistBypos.png"               = "visualising/06.png",
  "top10scorers.png"                 = "visualising/07.png",
  "goalsVSassists.png"               = "visualising/08.png",
  "COUNTRIES.png"                    = "visualising/09.png",
  "top10teams.png"                   = "visualising/10.png",
  "passingAcc.png"                   = "visualising/11.png",
  "topSpeedBox.png"                  = "Anova/01.png",
  "image.png"                        = "Anova/03.png",
  "Screenshot 2026-12-20 204329.png" = "regression/01.png",
  "goalsVSminutesRegression.png"     = "regression/02.png",
  "wcss.png"                         = "k-meanClustring/01.png",
  "kmeans.png"                       = "k-meanClustring/02.png",
  "kmeansPairs.png"                  = "k-meanClustring/03.png",
  "silhouette.png"                   = "k-meanClustring/04.png"
)

dir.create("figs", showWarnings = FALSE)
for (fig in names(figs)) {
  src <- file.path("output/plots", figs[[fig]])
  if (!file.exists(src)) stop("missing plot ", src, " for figs/", fig)
  file.copy(src, file.path("figs", fig), overwrite = TRUE)
}

cat("\nAll scripts finished. Logs in output/logs, plots in output/plots, report figures in figs/.\n")
