# Backend commands live in backend/Makefile only.
.PHONY: help
.DEFAULT_GOAL := help

help:
	@echo "No targets here. From repo root run:"
	@echo "  cd backend && make help"

%:
	@echo >&2 "Run from backend/:  cd backend && make $@"; exit 1
