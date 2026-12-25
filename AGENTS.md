# tapodate

This project follows kihon (`~/Documents/kihon`, from `github.com/DorskFR/kihon`). The rules below are specific to this project and override kihon.

## Project

- Sets the date of an offline Tapo C200 camera, and runs other commands on it, through CVE-2021-4045.
- Stack: Python (3.14 in `.python-version`), requests, ruff, mypy, pytest. Dependencies are locked in `requirements.lock` and
  `requirements-dev.lock`.
- Commands: `make setup/pip` (creates `.venv`), `make lint`, `make lint/fix`, `make test`, `make run`, `make docker/build`.
- Release: `version` in `pyproject.toml`, then a GitHub release: its workflow pushes `ghcr.io/dorskfr/tapodate:<tag>` and
  `latest`. CI runs on `main` only, after the merge, so run the checks before.
- Tracker: none of its own.

## Rules

- The only test is a placeholder: a green `make test` says nothing about the exploit.
