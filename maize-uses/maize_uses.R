# Run Rscript --vanilla maize-uses/maize_uses.R or source in RStudio.
# Install once with install.packages(c("png", "ragg")).
script <- tryCatch(sys.frame(1)$ofile, error = function(e) NULL)
if (is.null(script)) script <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))[1]
folder <- if (is.na(script)) getwd() else dirname(normalizePath(script))
file_here <- function(name) file.path(folder, name)

# Top to bottom. These values control both the labels and the cut positions.
uses <- c("Human Consumption" = 9.6, Export = 15.5, Fuel = 36.6, Feed = 38.1)
food <- c("Alcohol for Beverages" = 1, "Cereals and Food" = 1.5, Starch = 1.6,
          "Glucose and Dextrose" = 2.4, "High-Fructose Corn Syrup" = 3)
stopifnot(all(uses > 0), all(food > 0))
# Account for rounding by scaling the five food shares to the first main share.
shares <- c(food * uses[1] / sum(food), uses[-1])
image <- png::readPNG(file_here("ear.png"))
alpha <- image[, , 4]
ear <- as.raster(image)
area <- c(0, cumsum(rowSums(alpha)))
targets <- cumsum(shares)[1:7] * max(area) / sum(shares)
cuts <- c(0, approx(area, 0:nrow(alpha), targets, ties = mean)$y, nrow(alpha))
scale_y <- 755 / nrow(alpha)
left <- 477 - ncol(alpha) * scale_y / 2

draw <- function() {
  par(mar = rep(0, 4), xaxs = "i", yaxs = "i", family = "Helvetica", lend = "round")
  plot.new()
  plot.window(c(0, 1040), c(850, 0))
  label <- function(x, y, value, size, bold = FALSE, right = FALSE)
    text(x, y, value, adj = c(right, 0.5), cex = size / 12, font = 1 + bold, col = "#211F17")
  for (i in seq_along(shares)) {
    # Narrow gaps within food, wider gaps between the four main uses.
    top <- 18 + min(i - 1, 4) * 3 + max(i - 5, 0) * 16
    lo <- cuts[i]; hi <- cuts[i + 1]
    clip(0, 1040, top + scale_y * hi, top + scale_y * lo)
    rasterImage(ear[(floor(lo) + 1):ceiling(hi), ], left, top + scale_y * ceiling(hi),
                left + ncol(alpha) * scale_y, top + scale_y * floor(lo))
    clip(0, 1040, 850, 0)
    if (i > 5) next
    mid <- (lo + hi) / 2
    y <- 32 + 32 * (i - 1)
    label(246, y, names(food)[i], 18, right = TRUE)
    label(307, y, paste0(food[i], "%"), 19, TRUE, TRUE)
    edge <- left + scale_y * min(which(alpha[round(mid), ] > .5))
    lines(c(318, 340, edge - 5), c(y, y, top + scale_y * mid), col = "#79613C", lwd = 1.4)
  }
  boundaries <- cuts[c(1, 6:9)]
  for (i in seq_along(uses)) {
    mid <- mean(boundaries[i + 0:1])
    y <- c(24, 46, 62, 78)[i] + scale_y * mid
    edge <- left + scale_y * max(which(alpha[round(mid), ] > .5))
    segments(edge + 8, y, 629, y, col = "#79613C", lwd = 2)
    label(644, y, paste0(uses[i], "%"), 30, TRUE)
    label(748, y, names(uses)[i], 26)
  }
}

ragg::agg_png(file_here("maize-uses.png"), 3120, 2550, res = 216, background = "transparent")
draw(); dev.off()
pdf(file_here("maize-uses.pdf"), width = 1040/72, height = 850/72, useDingbats = FALSE)
draw(); dev.off()
