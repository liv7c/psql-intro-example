DB_NAME ?= bookshelf
DB_USER ?= postgres

.PHONY: up down clean psql shell

up:
	docker compose up -d
down:
	docker compose down
clean:
	docker compose down -v
psql:
	docker compose exec db psql -h 127.0.0.1 -U $(DB_USER) -d $(DB_NAME)
shell:
	docker compose exec -e PGUSER=postgres -e PGDATABASE=bookshelf db sh