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
