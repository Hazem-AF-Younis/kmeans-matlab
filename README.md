# k-means clustering in MATLAB

Two semesters of independent study (EE 4990) at UW–Platteville, Fall 2018 and Spring 2019, with Dr. Hynek Boril in the Pioneer Speech Signal Processing Lab. A first look at machine learning: generating random feature data, fitting and plotting a multivariate normal density, and writing a k-means classifier from scratch, as groundwork for telling male and female voices apart.

## Fall 2018: two-feature classifier

![Samples sorted into two clusters](docs/clusters.jpg)

| File | What it is |
|---|---|
| `kmeans_clustering.m` | Main script: random data, multivariate normal PDF, k-means clustering and plots |
| `two_D_rand.m`, `ONE_D_randHistFit.m`, `mesh.m` | Smaller scripts for scatter plots, histogram fits and surface plots |
| `docs/` | Final report and figures |

As the report notes, the clustering code only partly worked at the end of the semester (not every point is plotted); generalizing it to more clusters was the next step.

## Spring 2019: any number of dimensions and clusters

![Final iteration with four clusters; each x marks a centroid](docs/clusters-4-final-iteration.png)

The second semester rewrote the classifier so the user chooses the number of points, dimensions, clusters and iterations at run time. Every iteration computes the Euclidean distance from each point to each centroid in all dimensions, reassigns points, recomputes the centroids, and redraws the plot (the first two dimensions are shown), so you can watch the clusters settle.

| File | What it is |
|---|---|
| [`spring-2019/kmeans_nd.m`](spring-2019/kmeans_nd.m) | Interactive k-means for arbitrary dimensions and clusters (the plot colors up to four clusters) |
| [`spring-2019/report.pdf`](spring-2019/report.pdf) | Final report |

The iteration count is still fixed by the user; the report names a convergence-based stopping rule as the next step. The report also describes a lab colleague's project, Kyle Krueger's language modeling and word prediction work, which I was introduced to that semester; that poster is his.

More projects: [hazem-af-younis.github.io/projects](https://hazem-af-younis.github.io/projects/)
