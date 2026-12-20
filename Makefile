# SPDX-License-Identifier: MIT

export PATH := $(CURDIR)/.venv/bin:$(PATH)

.PHONY: deps lint test converge verify destroy

.venv/bin/activate: requirements.lock.txt
	rm -rf .venv
	python3 -m venv .venv
	pip install -r requirements.lock.txt
	@touch $@

lint: .venv/bin/activate
	yamllint --strict .
	ansible-lint
	zizmor --offline .

test converge verify destroy: .venv/bin/activate
	molecule $@
