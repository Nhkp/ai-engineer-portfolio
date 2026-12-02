.PHONY: check hooks

check:
	bash -n soutenance/exporter.sh
	bash soutenance/exporter.sh --check

hooks:
	@hook=$$(git rev-parse --git-path hooks/pre-commit); \
	if [ ! -e "$$hook" ]; then \
		mkdir -p "$$(dirname "$$hook")" && \
		printf '%s\n' '#!/bin/sh' 'exec make check' > "$$hook" && \
		chmod +x "$$hook"; \
	fi
