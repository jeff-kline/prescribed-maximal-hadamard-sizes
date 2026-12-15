# Clean-extraction reproduction

Date: 15 December 2026. Candidate commit `6d4226e` (full hash in git), extracted with `git archive 6d4226e | tar -x` into an empty scratch directory with no `build/` folder.

| Step | Command | Result |
| --- | --- | --- |
| Isolated interpreter | `python3 -m venv .venv` (bootstrap only); `sys.prefix != sys.base_prefix` | True (Python 3.9.6) |
| Default verification, no Node | `make -s verify PYTHON=.venv/bin/python` | `Verification transcript MATCH`, 6.6 s wall time on one core |
| Paper, first build in a fresh tree | `make -s paper` | exit 0; `paper/main.pdf` SHA-256 `c637f92507cfd9d3f1580bca57e4daeb00538b570b899b84f5662c19ef68daa4`, equal to the hash in VERIFICATION.md (pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021/MacPorts 2021.58693_2)) |
| Optional Node checks | `make -s verify-node NODE=<Node v24.24.0>` | `Node transcript MATCH` |
| Manifest | `shasum -a 256 -c MANIFEST.sha256` | all 203 entries OK |

Corrupted-input controls were run in the working tree before the freeze; they are recorded in the ledger: a bit flip in a seed-array row fails `kernel_sum_exact.py`, and an `-O` run is refused by every script.

## Replay of commit 4a51e7d (after the third prose amendment)

Clean `git archive 4a51e7d` extraction, fresh venv, no `build/` folder.

| Step | Result |
| --- | --- |
| `make -s verify PYTHON=.venv/bin/python` | `Verification transcript MATCH` |
| `make -s paper` | exit 0; `paper/main.pdf` SHA-256 `47265de0d48ea7c27e29f0a970f369acef098c52b5664c9552e62a7b170abb80`, equal to VERIFICATION.md |
| `make -s verify-node` | `Node transcript MATCH` |
| `shasum -a 256 -c MANIFEST.sha256` | all 219 entries OK |

The hash `c637f925…` in the table above belongs to the earlier commit 6d4226e.

Note (15 December 2026): the commits 6d4226e and 4a51e7d named above belong to the working history, which was later squashed into one root commit. The replayed trees match the published tree apart from audit records; see `audit/ledger.md`.
