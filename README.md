# .github

The organization profile (profile/README.md).

## GitHub settings

The local checkout is named `tinkerglass-github`; its GitHub repository is
`tinkerglass-org/.github`.

`.github/workflows/opentofu.yml` runs OpenTofu 1.13.13 with the GitHub-maintained
`integrations/github` provider, pinned to 6.13.0 and its dependency lockfile.
`opentofu/repositories.tf` declares the repositories; `opentofu/labels.tf` declares their labels.
Changes to either inventory require a reviewed configuration change. GitHub Free does not
enforce private-repository branch protection, so rulesets target public repositories only.
The inventory includes private repository names and labels: this repository is public.

### Preset and scope

`opentofu/repositories.tf` uses `tinkerglass-org/tinkerglass` as its preset:

- Issues enabled; wiki, projects and discussions disabled.
- Merge commits and squash merges enabled, rebase merges disabled.
- Auto-merge and merged-branch deletion enabled; update-branch suggestions and web signoff disabled.
- Default merge commit title/message: `MERGE_MESSAGE` / `PR_TITLE`.
  Squash title/message: `COMMIT_OR_PR_TITLE` / `COMMIT_MESSAGES`.
- Default branch protected against deletion and force pushes, without bypass.
- One approving PR review, organization-admin bypass, merge commits only in the review rule.
  The rule therefore restricts squash merging despite the repository-level toggle.

Repository entries in `opentofu/repositories.tf` contain exceptions. Auto-merge remains disabled
for the private kernel repository because GitHub did not enable it. The reference repository's
existing `PR Reviews` rule remains unmanaged: it additionally requires approval for
unattributed changes, which this provider does not expose. The preset reproduces the supported
review requirements elsewhere, not this unsupported setting.

The existing matching protection ruleset is managed in state. Other rulesets and classic
branch protection remain untouched, including `build` and `container-tests` on the reference
repository. CI checks are deliberately not copied to unrelated repositories.
Repository descriptions, topics, visibility, template status and default branches are managed
per repository. Visibility defaults to public; declare private repositories explicitly.
Template sources are used only when creating repositories, not to change existing contents.
The pinned provider's deprecated `default_branch` field manages existing branches without
additional state imports; a different target branch must already exist. Migrate to
`github_branch_default` when upgrading the provider. Homepage, Pages and security settings
remain outside the managed preset.

### Labels

OpenTofu replaces the old reusable `label-sync.yml` workflow. `opentofu/labels.tf` defines shared
labels for every managed repository; `review:*` and `missing-release` are specific to
`tinkerglass-mods`. Repository-local `.github/labels.yml` files are not read.

The initial consolidation renamed `bug` to `type:bug`, `enhancement` to `type:feature`, and
`documentation` to `type:docs` in place, preserving issue, pull request and discussion
assignments. If an alias and its target both exist in a repository, stop and migrate their
assignments separately rather than deleting either label.

`opentofu/label-renames.tf` moves the existing hardware labels in state so OpenTofu renames
them in place, preserving assignments. After applying it, remove that file and verify the
next plan.

GitHub creates default labels in new repositories. Import any existing labels before managing
them, and reconcile organization default labels separately; OpenTofu does not remove unmanaged
labels. Review label renames and automation that refers to their names.

The one-time `opentofu/label-retirements.tf` migration deletes `mod:core` everywhere and
mod-review labels outside `tinkerglass-mods`, including their assignments. After applying it,
remove that file and verify the next plan.

Repositories, rulesets and labels have `prevent_destroy`. Removing their declarations fails
planning rather than deleting resources. Retiring a resource requires an explicit reviewed
state-removal migration. Import existing repositories, labels or rulesets before managing them.

### Oracle Object Storage backend

Provision a private bucket with versioning enabled, and a dedicated Customer Secret Key
restricted by OCI IAM to the bucket. Grant object read/create/update/delete and the bucket
inspection/list permissions needed by the S3-compatible API. Do not configure retention
rules that prevent deletion of temporary lock objects.

The workflow uses these `opentofu` environment secrets:

| Secret | Purpose |
| --- | --- |
| `OPENTOFU_ACCESS_KEY_ID` | Oracle S3-compatible access key |
| `OPENTOFU_SECRET_ACCESS_KEY` | Oracle S3-compatible secret key |
| `OPENTOFU_APP_PRIVATE_KEY` | GitHub App PEM private key |

And these `opentofu` environment variables:

| Variable | Purpose |
| --- | --- |
| `OPENTOFU_BUCKET` | Existing state bucket name |
| `OPENTOFU_REGION` | Oracle region |
| `OPENTOFU_ENDPOINT` | Oracle S3-compatible path-style endpoint |
| `OPENTOFU_APP_CLIENT_ID` | GitHub App client ID |

Storage credentials and endpoint are supplied through `AWS_ACCESS_KEY_ID`,
`AWS_SECRET_ACCESS_KEY`, `AWS_REGION` and `AWS_ENDPOINT_URL_S3`. State uses
`github/terraform.tfstate` and native S3 lockfiles. AWS credential/region validation is
disabled because this is Oracle, not AWS; Oracle encrypts objects at rest.
Before initialization, a probe verifies that a second conditional write to the same test
object fails with HTTP 412. Unsupported or ignored conditional writes stop the workflow;
there is no unlocked fallback. The probe deletes only its own test object.

### GitHub App and rollout

1. Create a dedicated GitHub App owned by the organization, installed on **all repositories**
   so new repositories are included. Grant repository **Administration: write**,
   **Contents: write**, **Issues: write**, and implicit **Metadata: read**.
   The provider requires Contents write even to read some merge settings. No organization
   administration permission or branch-rule bypass is needed.
2. Set `OPENTOFU_APP_CLIENT_ID` and `OPENTOFU_APP_PRIVATE_KEY` above.
3. Allow only `main` and `refs/pull/*/merge` in the `opentofu` environment's deployment branch
   rules. Configure required reviewers as needed. Protect this repository's default branch and
   review workflow/configuration changes carefully: the App administers the whole organization.
4. Review the current plan before merging this workflow: a push to `main` applies changes
   automatically.

All pull requests run formatting, provider validation and mocked tests without secrets or state.
Same-repository pull requests also plan using the `opentofu` environment; only trusted authors
may push branches to this repository because PR workflow and configuration code can access its
credentials and state. Fork PRs validate but do not plan. Reviewers must review all code before
approving an environment job; approval gates the whole job, not an already-generated plan.

Pushes to `main` generate and apply a fresh plan, not the PR plan; state may have changed.
Manual runs default to plan-only; enable `apply` to apply. Scheduled runs report drift as a
failed run without correcting it. Runs for an outdated `main` commit fail instead of applying
stale configuration. Review notifications and run manually to reconcile.

State-using jobs share a concurrency queue; backend locks also protect against other clients.
Plans and state are never uploaded as Actions artifacts or committed to git. Workflow logs are
public and plan output may expose repository metadata; do not put secrets in managed settings.
If apply partially fails, the backend retains completed changes; fix the error and re-plan.
Do not force-unlock while another run might still be active.

### Validation

```sh
node --test scripts/check-state-lock.test.mjs
bash -n scripts/check-state-lock.sh
tofu fmt -check -recursive opentofu
tofu -chdir=opentofu init -backend=false -lockfile=readonly
tofu -chdir=opentofu validate
tofu -chdir=opentofu test
```

Tests use a mocked GitHub provider and never apply changes to GitHub. GitHub App authentication
still requires the first trusted Actions run. Plans and state may contain private repository
metadata.

## Codeberg mirror

`.github/workflows/codeberg-mirror.yml` mirrors every public repository of the organization
to Codeberg every 15 minutes with `scripts/codeberg-mirror.py`: branches and tags (removed
ones are pruned), labels, issues, pull requests (as issues), comments and releases. GitHub
stays the source of truth; the Codeberg copies are overwritten. Setup (secrets and variables)
is at the top of the workflow.
