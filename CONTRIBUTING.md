# Contributing and local development

## Before changing analysis code

1. Start from a clean checkout and work on a feature branch.
2. Keep the GSE336901 raw-count analysis separate from the GSE267442 TPM exploration.
3. Do not commit credentials, personal data, R session workspaces, IDE state, temporary files or unreviewed third-party assets.
4. Prefer functions with explicit arguments and return values over scripts that depend on objects in the global R environment.
5. Document input formats, sample identifiers, contrast direction and output paths.

## Run checks

```bash
Rscript tests/run_tests.R
Rscript scripts/validate_project_inputs.R
```

The DESeq2 integration runner additionally requires DESeq2:

```bash
Rscript scripts/run_deseq2.R
```

## Pull requests

- Explain the scientific or engineering reason for the change.
- Include tests for both valid and invalid inputs.
- Record changes to data sources, methods, package versions and output schemas.
- Do not report a workflow stage as complete unless it has been run from a clean checkout and its outputs inspected.
- Preserve meaningful Git history; do not manufacture commits, issues or reviews to influence repository scoring.
