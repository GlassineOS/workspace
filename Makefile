PYTHON ?= $(if $(wildcard .venv/bin/python),.venv/bin/python,python3)

.PHONY: check test-env
check:
	$(PYTHON) -m pytest -q tests

# pytest, in .venv (the workspace ignores it; it can always be made again).
test-env:
	python3 -m venv .venv
	.venv/bin/pip install --quiet pytest
