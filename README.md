# Figure 2 · Maize dispersal

The [figure2 directory](figure2/) contains the [R script](figure2/maize_sites.R), its inputs, and the finished figure in [PNG](figure2/Maize-sites-labels.png) and [PDF](figure2/Maize-sites-labels.pdf) formats.

Site locations and dates come from [Maize Moving](https://figshare.com/articles/figure/Maize_Moving/12781307).

## Reproduce Figure 2

With R and the `png` package installed, run this command from the repository root.

```sh
Rscript --vanilla figure2/maize_sites.R
```

The script uses local inputs and writes both formats to `figure2/`.
