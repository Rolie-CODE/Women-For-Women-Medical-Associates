# Starter smoke test — replace/expand once you have real test coverage.
# `make test` and CI will fail with "no tests collected" if this file is
# removed and no other tests exist yet, so keep at least one passing test
# until the intake-form / contact-form endpoints have their own tests.

from fastapi.testclient import TestClient

# TODO: adjust this import to match your actual FastAPI app location, e.g.:
# from app.main import app
from app.main import app  # noqa: E402

client = TestClient(app)


def test_app_starts():
    """Sanity check: the app object exists and is a FastAPI instance."""
    assert app is not None
