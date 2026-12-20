# .github

The organization profile (profile/README.md).

## Codeberg mirror

`.github/workflows/codeberg-mirror.yml` mirrors every public repository of the organization
to Codeberg every 15 minutes with `scripts/codeberg-mirror.py`: branches and tags (removed
ones are pruned), labels, issues, pull requests (as issues), comments and releases. GitHub
stays the source of truth; the Codeberg copies are overwritten. Setup (secrets and variables)
is at the top of the workflow.
