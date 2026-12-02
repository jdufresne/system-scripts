.PHONY: all
all: /usr/bin/ansible-playbook
	$< --verbose playbook.yaml

/usr/bin/ansible-playbook:
	sudo dnf -y install ansible

node_modules: package.json
	npm install

.PHONY: format
format: node_modules
	npx --no -- prettier --write .

.PHONY: lint
lint:
	ansible-lint

SHELL_FILES := $(shell find -name \*.sh -print)
SHELL_FILES += \
	bootstrap \
	roles/system/files/scripts/install-zoom

.PHONY: shellcheck
shellcheck:
	shellcheck --enable all $(SHELL_FILES)
