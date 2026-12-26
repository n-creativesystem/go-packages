.PHONY: unit-test-module
unit-test-module:
	@echo "Running tests for all Go modules under lib/"
	@failed=""; \
	for modfile in $$(find lib -name 'go.mod' | sort); do \
		dir=$$(dirname "$$modfile"); \
		echo "=== Testing $$dir ==="; \
		(cd "$$dir" && go test -covermode atomic -coverprofile=covprofile ./...) || failed="$$failed $$dir"; \
	done; \
	if [ -n "$$failed" ]; then \
		echo "FAILED modules:$$failed" >&2; \
		exit 1; \
	fi
