# Blood Pressure Report

This project produces a self-contained, printable HTML report from a supported
Beurer/HealthManager blood pressure CSV export.

## Generate the report

Requirements:

- Quarto CLI
- R packages: `data.table`, `ggplot2`, `scales`, and `knitr`

On Linux, configure R to use the Posit Package Manager binary repository that
matches the installed distribution before installing packages. For example:

```r
install.packages(c("data.table", "ggplot2", "scales", "knitr"))
```

Place the exported CSV in `data/`, then run from the project directory:

```sh
quarto render bp_report.qmd --to html
```

The generated report is `bp_report.html`. It is self-contained and includes a
Print report button; it can also be printed with the browser's print command.
To narrow the rolling reporting window, pass `report_start` and/or `report_end`
in `YYYY-MM-DD` format:

```sh
quarto render bp_report.qmd --to html -P report_start:2026-01-01
```

The report covers at most the 12 months ending on the latest reading. Supplied
dates can narrow this period but cannot extend it.

## Input selection and report rules

The report selects the newest supported `.csv` in `data/` by file modification
time. It expects a semicolon-delimited `Blood pressure` table with dated rows
and Date, Time, Sys, Dia, Pulse, and HSD columns. MAP and IHB are optional.
Dates and times must parse as `dd/mm/yyyy` and `HH:MM`.

- HSD `✓` means at rest; HSD `!` means not at rest. Summary analyses use only
  at-rest readings.
- Morning is before noon; Evening is noon through the end of the day.
- The descriptive blood pressure target is Sys 120–129 mmHg and Dia 70–79
  mmHg, inclusive.
- The final readings table covers the last three weeks of the report window.

These summaries are for discussion and are not a diagnosis.

## Project files

- `bp_report.qmd` — source for the current HTML report.
- `bp_report.html` — generated report; contains private health information.
- `data/` — source exports; keep local and private.
- `code.R` — legacy script that reshapes an older 2022 export and writes an
  Excel workbook; it requires `openxlsx`.
- `results/` — legacy generated spreadsheets and PDFs.

Health exports, generated reports, and spreadsheets are ignored by Git to help
prevent accidental publication. Keep the report and its source data private.
