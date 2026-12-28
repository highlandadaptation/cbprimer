# Illinois long-term selection for grain protein, with modern breeding targets overlaid.
# Run Rscript --vanilla grain-protein/maize_protein_axis.R or source in RStudio (needs only ggplot2).
#
# Data: yearly strain means, 1896-2004, % protein on a dry weight basis.
#   Original: University of Illinois, https://www.ideals.illinois.edu/items/3731
#   Copy used: https://github.com/cooplab/popgen-notes (fixed version; downloaded on first run, then reused)
#   If the data are used, acknowledge the University of Illinois at Urbana-Champaign and the
#   Illinois long-term selection experiment for oil and protein in corn.
library(ggplot2)

# Read and write next to this script, whatever the working directory
script <- tryCatch(sys.frame(1)$ofile, error = function(e) NULL)
if (is.null(script)) script <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))[1]
folder <- if (is.na(script)) getwd() else dirname(normalizePath(script))
file_here <- function(name) file.path(folder, name)

csv <- file_here("illinois_LTSE_means_1896_2004.csv")
url <- paste0("https://raw.githubusercontent.com/cooplab/popgen-notes/8c1f59f3aaed2da5e037be6bf032e5505f27d606/Journal_figs/",
              "Quant_gen/Illinois_long_term_selection_corn/timmed_corn_LTS_table.csv")
md5 <- "cacc629e52da47569435915b96acdc9e"
if (!file.exists(csv)) {
  tmp <- tempfile(fileext = ".csv")
  download.file(url, tmp, mode = "wb", quiet = TRUE)
  if (unname(tools::md5sum(tmp)) != md5) stop("Downloaded data differ from the expected file: ", url)
  file.copy(tmp, csv)
}

# Column names repeat in the file: first set = generation number, second set (".1") = mean
raw <- read.csv(csv, na.strings = ".", fileEncoding = "UTF-8-BOM")
d <- rbind(data.frame(year = raw$YR, strain = "IHP", protein = raw$IHP.1),
           data.frame(year = raw$YR, strain = "ILP", protein = raw$ILP.1))
# Fill in absent years as NA so lines break where there are no data
d <- merge(expand.grid(year = 1896:2004, strain = c("IHP", "ILP")), d, all.x = TRUE)
d <- d[order(d$strain, d$year), ]

# ---- Reference values (edit here) ----
teosinte <- c(20, 30)    # reported range
thp      <- c(12, 13)    # THP9-T + THP3-T in Zhengdan958
hybrid   <- 8            # modern hybrids
cerca    <- 4            # CERCA target; band is +/- 0.2 for visibility only

ink <- "#0b0b0b"; ink2 <- "#52514e"; down <- "#2a78d6"; up <- "#eb6834"
xr <- c(1894, 2020); xa <- 2012; xl <- 2022.5; pt <- 9 / .pt
band <- function(y, fill, alpha = 1)
  annotate("rect", xmin = xr[1], xmax = xr[2], ymin = y[1], ymax = y[2], fill = fill, alpha = alpha)
lab <- function(y, s, face = "plain", x = xl, hjust = 0)
  annotate("text", x = x, y = y, label = s, hjust = hjust, size = pt, colour = ink, fontface = face)
arr <- function(to, col)
  annotate("segment", x = xa, xend = xa, y = hybrid, yend = to, colour = col, linewidth = 0.9,
           linejoin = "mitre", arrow = arrow(length = unit(2.2, "mm"), type = "closed"))

p <- ggplot(d, aes(year, protein, group = strain)) +
  band(teosinte, "#e6e5e1") + band(thp, up, 0.45) + band(cerca + c(-0.2, 0.2), down, 0.55) +
  annotate("segment", x = xr[1], xend = xr[2], y = hybrid, yend = hybrid,
           colour = ink2, linewidth = 0.4, linetype = "dashed") +
  geom_line(colour = ink, linewidth = 0.55, na.rm = TRUE) +
  geom_point(colour = ink, size = 0.7, na.rm = TRUE) +
  annotate("point", x = 1896, y = d$protein[d$year == 1896][1], shape = 21, size = 2.6,
           fill = "white", colour = ink, stroke = 0.9) +
  arr(thp[1] - 0.1, up) + arr(cerca + 0.3, down) +
  annotate("point", x = xa, y = hybrid, size = 2.2, colour = ink2) +
  lab(22, "Illinois High Protein", "bold", x = 1930, hjust = 1) +
  lab(5.2, "Illinois Low Protein", "bold", x = 1930, hjust = 1) +
  lab(25.7, "Teosinte") + lab(24.3, "20\u201330%") +
  lab(13.9, "High-protein breeding") + lab(12.5, "THP9-T + THP3-T", "italic") + lab(11.1, "12\u201313%") +
  lab(hybrid, "Modern hybrids, ~8%") + lab(cerca, "CERCA target, ~4%") +
  scale_x_continuous(breaks = seq(1900, 2000, 20), expand = c(0, 0)) +
  scale_y_continuous(breaks = seq(0, 35, 5), expand = c(0, 0)) +
  coord_cartesian(xlim = xr, ylim = c(0, 35), clip = "off") +
  labs(x = "Year of selection experiment", y = "Grain protein concentration (%)") +
  theme_classic(base_size = 9) +
  theme(axis.text = element_text(colour = ink2, size = 9), axis.title = element_text(colour = ink, size = 9),
        axis.line = element_line(colour = "#8a8984", linewidth = 0.4),
        axis.ticks = element_line(colour = "#8a8984", linewidth = 0.4),
        plot.margin = margin(8, 118, 6, 6))

ggsave(file_here("maize_protein_axis.pdf"), p, width = 7.2, height = 4.6, device = cairo_pdf)
ggsave(file_here("maize_protein_axis.png"), p, width = 7.2, height = 4.6, dpi = 300, bg = "white")
