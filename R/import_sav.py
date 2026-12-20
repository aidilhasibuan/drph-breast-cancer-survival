"""Export only analysis variables to a private CSV outside the repository."""
import argparse
from pathlib import Path

import pyreadstat

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("sav")
parser.add_argument("csv")
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
output = Path(args.csv).resolve()
if output.is_relative_to(root):
    parser.error("Choose an output path outside the repository.")
columns = ["time", "status", "ln_yesno", "age", "pathsize"]
data, metadata = pyreadstat.read_sav(args.sav, usecols=columns)
if metadata.variable_value_labels.get("status") != {0: "Censored", 1: "Died"}:
    parser.error("Unexpected status coding. Review the SPSS value labels.")
data[columns].to_csv(output, index=False)
