
.PHONY: install test start stop restart logs status health

PYTHON := python3

install:
	$(PYTHON) -m pip install langchain langchain-core langchain-ollama requests python-dotenv fastapi uvicorn pytest httpx

test:
	$(PYTHON) -m pytest -v

start:
	bash scripts/start-ai.sh

stop:
	docker compose down

restart:
	docker compose restart

logs:
	docker compose logs -f

status:
	docker compose ps

health:
	curl -f http://localhost:8001/health
