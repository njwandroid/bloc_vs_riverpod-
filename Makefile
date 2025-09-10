# Makefile for bloc_email_demo

# Usage examples:
#   make setup
#   make devices
#   make run DEVICE_ID=<device_id>
#   make test-name NAME="Counter increments smoke test"

DEVICE_ID ?=
TEST ?=
NAME ?=

.PHONY: help setup devices run analyze format test test-file test-name \
	build-apk build-ios build-web build-macos build-windows build-linux \
	clean upgrade doctor

help:
	@echo "Common targets:"
	@echo "  setup         - Install dependencies (flutter pub get)"
	@echo "  devices       - List available devices"
	@echo "  run           - Run on a specific device (requires DEVICE_ID)"
	@echo "  analyze       - Static analysis"
	@echo "  format        - Format code in-place"
	@echo "  test          - Run all tests"
	@echo "  test-file     - Run a single test file (TEST=...)"
	@echo "  test-name     - Run tests filtered by name (NAME=...)"
	@echo "  build-*       - Build release for a platform (apk, ios, web, macos, windows, linux)"
	@echo "  doctor        - flutter doctor -v"
	@echo "  upgrade       - flutter pub upgrade --major-versions"

setup:
	flutter pub get

devices:
	flutter devices

run:
	@if [ -z "$(DEVICE_ID)" ]; then \
		echo "ERROR: DEVICE_ID is required. Find one with: make devices"; \
		exit 2; \
	fi
	flutter run -d $(DEVICE_ID)

analyze:
	flutter analyze

format:
	dart format -o write .

test:
	flutter test

test-file:
	@if [ -z "$(TEST)" ]; then \
		echo "ERROR: TEST is required, e.g. TEST=test/widget_test.dart"; \
		exit 2; \
	fi
	flutter test $(TEST)

test-name:
	@if [ -z "$(NAME)" ]; then \
		echo "ERROR: NAME is required, e.g. NAME=\"Counter increments smoke test\""; \
		exit 2; \
	fi
	flutter test --plain-name "$(NAME)"

build-apk:
	flutter build apk --release

build-ios:
	flutter build ios --release

build-web:
	flutter build web --release

build-macos:
	flutter build macos --release

build-windows:
	flutter build windows --release

build-linux:
	flutter build linux --release

clean:
	flutter clean

upgrade:
	flutter pub upgrade --major-versions

doctor:
	flutter doctor -v

