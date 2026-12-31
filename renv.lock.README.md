# Reproducible R dependencies

Do not hand-write `renv.lock`. Generate it from the working R/Bioconductor
environment after installing the versions used for the analysis:

```r
install.packages("renv")
renv::init()
renv::snapshot()
```

Commit the generated `renv.lock` and the project `.Rprofile`/renv settings.
This note intentionally does not claim that dependencies are locked yet.
