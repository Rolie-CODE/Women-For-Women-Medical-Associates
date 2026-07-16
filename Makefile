# W4W Project — Root Makefile
# Wraps backend (FastAPI/pip) and frontend (React/npm) commands so any
# team member or CI runner can set up, lint, test, run, and build the
# whole project from a single entry point.

.PHONY: setup setup-backend setup-frontend \
        lint lint-backend lint-frontend \
        test test-backend test-frontend \
        run-backend run-frontend \
        build build-frontend \
        ci

# ---------------------------------------------------------------------------
# Setup
# ---------------------------------------------------------------------------
setup: setup-backend setup-frontend

setup-backend:
	cd backend && python -m venv .venv && \
	. .venv/bin/activate && \
	pip install --upgrade pip && \
	pip install -r requirements.txt -r requirements-dev.txt

setup-frontend:
	cd frontend && npm install

# ---------------------------------------------------------------------------
# Lint
# ---------------------------------------------------------------------------
lint: lint-backend lint-frontend

lint-backend:
	cd backend && . .venv/bin/activate && ruff check .

lint-frontend:
	cd frontend && npm run lint

# ---------------------------------------------------------------------------
# Test
# ---------------------------------------------------------------------------
test: test-backend test-frontend

test-backend:
	cd backend && . .venv/bin/activate && pytest -q

test-frontend:
	cd frontend && npm test -- --run

# ---------------------------------------------------------------------------
# Run (local development servers)
# ---------------------------------------------------------------------------
run-backend:
	cd backend && . .venv/bin/activate && uvicorn app.main:app --reload --port 8000

run-frontend:
	cd frontend && npm run dev

# ---------------------------------------------------------------------------
# Build
# ---------------------------------------------------------------------------
build: build-frontend

build-frontend:
	cd frontend && npm run build

# ---------------------------------------------------------------------------
# Convenience: run the full CI check locally before pushing
# ---------------------------------------------------------------------------
ci: setup lint test
