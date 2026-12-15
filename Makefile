.PHONY: verify verify-node lean paper
PYTHON ?= python3
NODE ?= node
PDFLATEX ?= pdflatex
export SOURCE_DATE_EPOCH = 1797357600
export FORCE_SOURCE_DATE = 1
export TZ = UTC

# About 7 seconds on one core; standard library only.
verify:
	@mkdir -p build
	@{ $(PYTHON) code/seed_pair_check.py && $(PYTHON) code/kernel_sum_exact.py && \
	   $(PYTHON) code/barrier_enumeration.py && $(PYTHON) code/local_checks.py; } > build/verification.txt
	@cat build/verification.txt
	@diff -u code/checks/expected.txt build/verification.txt
	@echo 'Verification transcript MATCH'

# Optional: the original Node.js checks of the working notes (Node 18 or later).
verify-node:
	@mkdir -p build
	@for f in check-transfer check-prime-quarter check-mixed check-reflection check-redirect; do \
	   "$(NODE)" code/node/$$f.mjs || exit 1; done > build/verification-node.txt
	@cat build/verification-node.txt
	@diff -u code/checks/expected-node.txt build/verification-node.txt
	@echo 'Node transcript MATCH'

# Lean 4 formalization (Lean v4.36.0, Mathlib pinned in lean/lake-manifest.json); needs elan and network access.
lean:
	cd lean && lake exe cache get && lake build PrescribedMax && lake env lean PrescribedMaxAudit.lean

paper:
	@mkdir -p build
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	cp build/main.pdf paper/main.pdf
