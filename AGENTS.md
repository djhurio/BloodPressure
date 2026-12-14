# Project instructions

- Treat `bp_report.qmd` as the source of truth. Do not edit generated
  `bp_report.html` by hand; regenerate it with
  `quarto render bp_report.qmd --to html`.
- Treat `data/`, `results/`, and generated reports or workbooks as private
  health information. Do not copy their contents into source code,
  documentation, logs, or external services.
- The report automatically chooses the newest supported CSV in `data/` by
  modification time. Preserve its format checks and fail clearly for
  unsupported or invalid inputs.
- Preserve report semantics: by default, the rolling 12-month window ends at
  the latest reading (optional date parameters can narrow it); only HSD `✓`
  readings are used for further analyses; HSD `!` is counted as not at rest;
  the target ranges are Sys 120–129 and Dia 70–79 mmHg, inclusive.
- Keep target highlighting, numeric formatting, and print styling consistent
  across tables. Keep the longitudinal trend limited to monthly means and
  individual-reading dots unless requested otherwise.
- Validate report changes with `quarto render bp_report.qmd --to html` and
  inspect relevant tables or plots in the generated HTML.
