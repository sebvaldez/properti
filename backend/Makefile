# Run all targets from this directory: cd backend && make …
.PHONY: dev-backend dev-mobile generate \
	db.prepare db.migrate db.migrate.status db.rollback check-turso-env help

.DEFAULT_GOAL := help

-include .env
export

goose = goose -dir db/migrations turso "$(TURSO_URL)?authToken=$(TURSO_TOKEN)"

help:
	@echo 'Backend Makefile — run from backend/ (repo root has no DB targets).'
	@echo '  make db.migrate          # goose up'
	@echo '  make db.migrate.status   # goose status'
	@echo '  make db.rollback         # goose down'
	@echo '  make generate            # sqlc'
	@echo '  make dev-backend         # air'
	@echo '  make dev-mobile          # expo (../mobile)'

check-turso-env:
	@test -n "$(TURSO_URL)" && test -n "$(TURSO_TOKEN)" || \
	  ( printf '%s\n' '' \
	    'Missing TURSO_URL or TURSO_TOKEN.' \
	    'Copy .env.example to .env in this directory and set both.' >&2; exit 1 )

db.prepare: check-turso-env
	$(goose) up

db.migrate: check-turso-env
	$(goose) up

db.migrate.status: check-turso-env
	$(goose) status

db.rollback: check-turso-env
	$(goose) down

dev-backend:
	air

dev-mobile:
	cd ../mobile && npx expo start

generate:
	sqlc generate
