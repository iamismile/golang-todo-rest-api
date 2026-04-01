# Include variables from the .env file
include .env

count ?= 1

# ==================================================================================== #
# HELPERS
# ==================================================================================== #

## help: Show available commands
.PHONY: help
help:
	@echo "Usage:"
	@sed -n "s/^##//p" ${MAKEFILE_LIST} | column -t -s ":" | sed -e "s/^/ /"

.PHONY: confirm
confirm:
	@echo -n "Are you sure? [y/N] " && read ans && [ $${ans:-N} = y ]


# ==================================================================================== #
# Development
# ==================================================================================== #

## db/migrations/new: create a new database migration (use name=migration_name)
.PHONY: db/migrations/new
db/migrations/new:
	@echo "Creating migration files for ${name}..."
	migrate create -ext sql -dir migrations -seq ${name}

## db/migrations/up: Apply all up database migrations
.PHONY: db/migrations/up
db/migrations/up: confirm
	@echo "Running migrations..."
	migrate -path migrations -database ${DATABASE_URL} up

## db/migrations/down: Roll back migrations (default count=1, use count=n)
.PHONY: db/migrations/down
db/migrations/down: confirm
	@echo "Rolling back $(count) migration(s)..."
	migrate -path migrations -database ${DATABASE_URL} down $(count)
