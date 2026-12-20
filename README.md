# AI-Assisted Breast Cancer Survival Analysis

**[Open the rendered report on Posit Connect Cloud](https://01a29127-1279-2530-ccda-2b3a4118dc13.share.connect.posit.cloud/)**

The rendered report uses the supplied SPSS breast cancer data. The original dataset and all row-level exports from it are excluded from this repository. The lecturer can request the supplied data from the group through the appropriate private channel.

## Group members

| Name | Matric number |
|---|---|
| Dr. Aidil Hasibuan bin Abd Rahman | 24203204 |
| Dr. Amalina binti Anuar | 24203205 |
| Dr. Yazreen Najihah binti Mohd Nor | 24203206 |
| Dr. Madiihah binti Mohamad Nasriff | 24203199 |

## Reproduce the analysis

Install Quarto and R with packages `survival`, `knitr` and `rmarkdown`. Run the following in the repository root in a working copy:

```sh
Rscript R/simulate.R
Rscript R/verify.R
quarto render report.qmd
```

The public run uses `data/synthetic.csv`, a seeded simulation sharing the analysis schema. Its results differ from the published report. The [data dictionary](data/dictionary.md) describes each field. To reproduce the submitted results with authorised access, run `python R/import_sav.py /path/to/input.sav /private/path/breast.csv` with pyreadstat installed. Set `BREAST_ANALYSIS_CSV` to the absolute path of that CSV, then run the verification and render commands. The original file and derived CSV belong outside the repository.

The report contains both appendices. The selected prompt text is in [the prompt record](appendices/ai-prompts.md).
