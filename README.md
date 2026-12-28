# Figure 2 · Maize dispersal

**[Figure 2](figure2/).** Geography of maize domestication and geographic spread. Modified from [Ross-Ibarra and Piperno 2020](https://doi.org/10.6084/m9.figshare.12781307.v1).

The [figure2 directory](figure2/) contains the [R script](figure2/maize_sites.R), its inputs, and the finished figure in [PNG](figure2/Maize-sites-labels.png) and [PDF](figure2/Maize-sites-labels.pdf) formats.

Site locations and dates come from [Maize Moving](https://doi.org/10.6084/m9.figshare.12781307.v1).

## Reproduce Figure 2

With R and the `png` package installed, run this command from the repository root.

```sh
Rscript --vanilla figure2/maize_sites.R
```

The script uses local inputs and writes both formats to `figure2/`.

# Maize uses

[Maize uses in the U.S., 2015-2024](maize-uses/). Data from [USDA Economic Research Service Feed Grains Yearbook data, 2026](https://www.ers.usda.gov/data-products/feed-grains-database/feed-grains-yearbook-tables).

# Grain protein · Illinois long-term selection and breeding targets

The [grain-protein directory](grain-protein/) contains the [R script](grain-protein/maize_protein_axis.R), its [input data](grain-protein/illinois_LTSE_means_1896_2004.csv), and the finished figure in [PNG](grain-protein/maize_protein_axis.png) and [PDF](grain-protein/maize_protein_axis.pdf) formats.

The figure shows yearly mean grain protein in the Illinois High Protein and Low Protein strains, 1896–2004, with present-day breeding targets and teosinte overlaid.

## Reproduce the grain protein figure

With R and the `ggplot2` package installed, run this command from the repository root.

```sh
Rscript --vanilla grain-protein/maize_protein_axis.R
```

The script uses the local data file and writes both formats to `grain-protein/`.

## Sources for the grain protein figure

| Element | Value | Source |
|---|---|---|
| Illinois High and Low Protein | Yearly means, % protein, dry weight basis | [University of Illinois data file, 1896–2004](https://www.ideals.illinois.edu/items/3731), from the copy in [cooplab/popgen-notes](https://github.com/cooplab/popgen-notes/tree/master/Journal_figs/Quant_gen/Illinois_long_term_selection_corn) |
| CERCA target and modern hybrids | ~4% and ~8% | [USDA-ARS CERCA project 444337](https://www.ars.usda.gov/research/project?accnNo=444337) |
| High-protein breeding, *THP9-T* + *THP3-T* | 12–13%, from 8.5% in the hybrid Zhengdan958 | [Chinese Academy of Sciences news release, 2026](https://www.eurekalert.org/news-releases/1131205) |
| Teosinte | 20–30% | [Chinese Academy of Sciences news release, 2022](https://www.eurekalert.org/news-releases/971327) |

The CERCA, hybrid, *THP* and teosinte sources seen did not state a moisture basis, so comparison with the dry-weight Illinois data is approximate. The thickness of the CERCA band is for visibility only and is not a range.
