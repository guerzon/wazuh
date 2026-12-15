# SPDX-License-Identifier: MIT

.PHONY: deps lint test converge verify destroy

deps:
	ansible-galaxy collection install -r requirements.yml

lint:
	yamllint --strict .
	ansible-lint
	zizmor --offline .

test converge verify destroy:
	molecule $@
