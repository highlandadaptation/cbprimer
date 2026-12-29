# Maize dispersal

**[Figure 2](figure2/).** Geography of maize domestication and geographic spread. Modified from [Ross-Ibarra and Piperno 2020](https://doi.org/10.6084/m9.figshare.12781307.v1).

The [figure2 directory](figure2/) contains the [R script](figure2/maize_sites.R), its inputs, and the finished figure in [PNG](figure2/Maize-sites-labels.png) and [PDF](figure2/Maize-sites-labels.pdf) formats.

Site locations and dates come from [Maize Moving](https://doi.org/10.6084/m9.figshare.12781307.v1).

### Reproduce figure

With R and the `png` package installed, run this command from the repository root.

```sh
Rscript --vanilla figure2/maize_sites.R
```

The script uses local inputs and writes both formats to `figure2/`.

# Maize uses

[Maize uses in the U.S., 2015-2024](maize-uses/). Data from [USDA Economic Research Service Feed Grains Yearbook data, 2026](https://www.ers.usda.gov/data-products/feed-grains-database/feed-grains-yearbook-tables).

# Grain protein · Illinois long-term selection and breeding targets

The [grain-protein directory](grain-protein/) contains the [R script](grain-protein/maize_protein_axis.R) and the finished figure in [PNG](grain-protein/maize_protein_axis.png) and [PDF](grain-protein/maize_protein_axis.pdf) formats.

![Line plot of yearly mean grain protein in the Illinois High and Low Protein maize strains, 1896 to 2004, with bands for teosinte, high-protein breeding, and the CERCA target](grain-protein/maize_protein_axis.png)

**[Grain protein in maize: a century of selection and two opposing goals](grain-protein/).** Mean grain protein in the Illinois High Protein and Low Protein strains, 1896–2004, both derived from one founder population (open circle, 10.9%). Gaps are years without data; the Low Protein series ends in 1994. Arrows show two breeding directions from modern hybrids (~8%, dashed line): down to the CERCA target (~4%, blue) and up to the 12–13% reported for a hybrid carrying teosinte *THP9* and *THP3* alleles (orange). Grey band, range for 11 teosinte (*parviglumis*) accessions (29.6–34.3%). Illinois and teosinte values are on a dry-weight basis; other values are approximate. Data from the [University of Illinois long-term selection experiment for oil and protein in corn](https://www.ideals.illinois.edu/items/3731), University of Illinois at Urbana-Champaign; CERCA target and hybrid value from [USDA-ARS](https://www.ars.usda.gov/research/project?accnNo=444337); high-protein hybrid from [Huang et al. 2026](https://doi.org/10.1038/s41586-026-10575-8); teosinte range converted to dry weight from [Flint-Garcia et al. 2009](https://doi.org/10.1007/s00122-009-1115-1).

### Reproduce figure

With R and the `ggplot2` package installed, run this command from the repository root.

```sh
Rscript --vanilla grain-protein/maize_protein_axis.R
```

The script reads `GENMNS&GEN.txt` from the [University of Illinois](https://www.ideals.illinois.edu/items/3731), saved as `grain-protein/GENMNS_GEN.txt` (not included in this repository), and writes both formats to `grain-protein/`.

### Sources for the grain protein figure

| Element | Value | Source |
|---|---|---|
| Illinois High and Low Protein | Yearly means, % protein, dry weight basis | [University of Illinois data file, 1896–2004](https://www.ideals.illinois.edu/items/3731) |
| CERCA target and modern hybrids | ~4% and ~8% | [USDA-ARS CERCA project 444337](https://www.ars.usda.gov/research/project?accnNo=444337) |
| High-protein breeding, *THP9-T* + *THP3-T* | 12–13%, from 8.5% in the hybrid Zhengdan958 | [Huang et al. 2026](https://doi.org/10.1038/s41586-026-10575-8); value from the [news release](https://www.eurekalert.org/news-releases/1131205) |
| Teosinte | 29.6–34.3%, dry weight basis (26.49–30.72% as published, converted using the moisture of each accession) | [Flint-Garcia et al. 2009](https://doi.org/10.1007/s00122-009-1115-1), Table 1, 11 *parviglumis* accessions |

The CERCA, hybrid and *THP* sources seen did not state a moisture basis, so comparison with the dry-weight Illinois and teosinte data is approximate. The thickness of the CERCA band is for visibility only and is not a range.
