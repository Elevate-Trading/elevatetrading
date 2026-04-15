.ONESHELL:
.PHONY: test run run_coverage report_coverage development-diff-cover uninstall build install setup deploy down

DYDX ?= 0
ENV_FILE := setup/environment.yml
ifeq ($(DYDX),1)
  ENV_FILE := setup/environment_dydx.yml
endif

test:
	coverage run -m pytest \
 	--ignore="test/mock" \
 	--ignore="test/elevatetrading/connector/exchange/ndax/" \
 	--ignore="test/elevatetrading/connector/derivative/dydx_v4_perpetual/" \
 	--ignore="test/elevatetrading/remote_iface/" \
 	--ignore="test/connector/utilities/oms_connector/" \
 	--ignore="test/elevatetrading/strategy/amm_arb/" \
 	--ignore="test/elevatetrading/strategy/cross_exchange_market_making/" \

run_coverage: test
	coverage report
	coverage html

report_coverage:
	coverage report
	coverage html

development-diff-cover:
	coverage xml
	diff-cover --compare-branch=origin/development coverage.xml

build:
	git clean -xdf && make clean && docker build -t elevatetrading/elevatetrading${TAG} -f Dockerfile .


uninstall:
	conda env remove -n elevatetrading -y

install:
	@if ! command -v conda >/dev/null 2>&1; then \
		echo "Error: Conda is not found in PATH. Please install Conda or add it to your PATH."; \
		exit 1; \
	fi
	@mkdir -p logs
	@echo "Using env file: $(ENV_FILE)"
	@if conda env list | awk '{print $$1}' | grep -qx elevatetrading; then \
		conda env update -n elevatetrading -f "$(ENV_FILE)"; \
	else \
		conda env create -n elevatetrading -f "$(ENV_FILE)"; \
	fi
	@if [ "$$(uname)" = "Darwin" ]; then \
		conda install -n elevatetrading -y appnope; \
	fi
	@conda run -n elevatetrading conda develop .
	@conda run -n elevatetrading python -m pip install --no-deps -r setup/pip_packages.txt > logs/pip_install.log 2>&1
	@conda run -n elevatetrading pre-commit install
	@if [ "$$(uname)" = "Linux" ] && command -v dpkg >/dev/null 2>&1; then \
		if ! dpkg -s build-essential >/dev/null 2>&1; then \
			echo "build-essential not found, installing..."; \
			sudo apt-get update && sudo apt-get upgrade -y && sudo apt-get install -y build-essential; \
		fi; \
	fi
	@conda run -n elevatetrading --no-capture-output python setup.py build_ext --inplace

run:
	conda run -n elevatetrading --no-capture-output ./bin/elevatetrading_quickstart.py $(ARGS)

setup:
	@read -r -p "Include Gateway? [y/N] " ans; \
	if [ "$$ans" = "y" ] || [ "$$ans" = "Y" ]; then \
		echo "COMPOSE_PROFILES=gateway" > .compose.env; \
		echo "Gateway will be included."; \
	else \
		echo "COMPOSE_PROFILES=" > .compose.env; \
		echo "Gateway will NOT be included."; \
	fi

deploy:
	@set -a; . ./.compose.env 2>/dev/null || true; set +a; \
	docker compose up -d

down:
	docker compose --profile gateway down
