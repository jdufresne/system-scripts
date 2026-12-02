.PHONY: all
all: /usr/bin/ansible-playbook
	$< --verbose playbook.yaml

/usr/bin/ansible-playbook:
	sudo dnf -y install ansible

UV_RUN := uv run --locked --only-group lint

node_modules: package.json
	npm install

.PHONY: format
format: node_modules
	npx --no -- prettier --write .
	$(UV_RUN) pyproject-fmt pyproject.toml || \
		$(UV_RUN) pyproject-fmt --check --no-print-diff pyproject.toml

.PHONY: lint
lint:
	$(UV_RUN) ansible-lint
	$(UV_RUN) pyproject-fmt --check pyproject.toml

SHELL_FILES := $(shell git ls-files '*.sh')
SHELL_FILES += \
	bootstrap \
	roles/system/files/scripts/install-zoom

.PHONY: shellcheck
shellcheck:
	shellcheck --enable all $(SHELL_FILES)
