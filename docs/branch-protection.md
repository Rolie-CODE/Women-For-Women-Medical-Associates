# Branch Protection Rules — `main`

These are GitHub repo *settings*, not files, but are documented here as
evidence for the DCIT 208 deliverable. Configure under
**Settings → Branches → Branch protection rules** for `main`:

1. **Require a pull request before merging** — direct pushes to `main` are
   disabled for everyone, including admins (recommended: check
   "Do not allow bypassing the above settings").
2. **Require approvals** — at least 1 reviewer (2 recommended once the team
   grows) must approve before merge.
3. **Require status checks to pass before merging** — select the `backend`
   and `frontend` jobs from the CI workflow (`.github/workflows/ci.yml`).
4. **Require branches to be up to date before merging.**
5. **Require review from Code Owners** — enforces the `CODEOWNERS` file for
   protected paths (Makefile, CI workflow, dependency files, architecture docs).
6. **Restrict force pushes and deletions** on `main`.

## Expectation

No feature work is committed directly to `main`. All changes flow through a
feature branch → pull request → CI pass → review → merge. This gives the
team traceability (via the PR/issue link), a CI gate before code lands in
`main`, and an audit trail for the client-facing W4W system.
