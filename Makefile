setup:
	cp -n .env.example .env || true
	docker compose run --rm app make setup

dev:
	docker compose up

test:
	docker compose -p blog-test -f docker-compose.yml up --abort-on-container-exit --exit-code-from app; \
	EXIT_CODE=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$EXIT_CODE

ci:
	docker compose -p blog-test -f docker-compose.yml up --abort-on-container-exit --exit-code-from app; \
	EXIT_CODE=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$EXIT_CODE
