# W4W — Repository Engineering Baseline (Part B scaffold)

This folder contains the Part B deliverables from the DCIT 208 client project
instructions. Drop these into the root of your existing ConCave Developers /
W4W repo, matching this structure:

```
your-w4w-repo/
├── Makefile
├── CODEOWNERS
├── backend/
│   ├── requirements.txt        <- your existing file
│   ├── requirements-dev.txt    <- add this (ruff, pytest, httpx)
│   └── tests/
│       └── test_smoke.py       <- placeholder, replace with real tests
├── frontend/
│   └── package.json            <- must expose "lint", "test", "dev", "build" scripts
├── docs/
│   ├── architecture/           <- your ADRs, ERD, diagrams go here
│   └── branch-protection.md
└── .github/
    ├── workflows/ci.yml
    ├── pull_request_template.md
    └── ISSUE_TEMPLATE/
        ├── feature.md
        ├── bug.md
        └── documentation.md
```

## Before this passes CI

1. **Backend**: `pip install -r backend/requirements.txt -r backend/requirements-dev.txt`,
   then fix the import in `backend/tests/test_smoke.py` to point at your real
   `app.main` (or wherever your FastAPI instance lives — intake form / contact
   form router).
2. **Frontend**: make sure `frontend/package.json` has `scripts.lint`,
   `scripts.test`, `scripts.dev`, and `scripts.build` defined — the Makefile
   and CI workflow call `npm run lint` / `npm test` / `npm run dev` / `npm run build`
   rather than a specific tool, so you can use ESLint + Vitest/Jest, whichever
   your team picked.
3. **CODEOWNERS**: replace `@your-team-lead`, `@backend-lead`, `@frontend-lead`
   with real GitHub usernames (or a team handle) from ConCave Developers.
4. **Branch protection**: apply the settings in `docs/branch-protection.md`
   under GitHub repo Settings → Branches (this can't be done via files alone).

## Quick commands

```bash
make setup   # install backend venv + deps, install frontend node_modules
make lint    # ruff (backend) + npm run lint (frontend)
make test    # pytest (backend) + npm test (frontend)
make run-backend    # uvicorn dev server
make run-frontend   # frontend dev server
make build   # production frontend build
make ci      # setup + lint + test, mirrors what GitHub Actions runs
```
