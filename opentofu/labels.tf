locals {
  shared_labels = {
    for label in [
      # Default labels
      { name = "accessibility", color = "f143ab", description = "Barrier affecting people with disabilities" },
      { name = "duplicate", color = "cfd3d7", description = "This issue or pull request already exists" },
      { name = "good first issue", color = "7057ff", description = "A good start for new contributors" },
      { name = "help wanted", color = "008672", description = "Extra attention is needed" },
      { name = "invalid", color = "e4e669", description = "This doesn't seem right" },
      { name = "question", color = "d876e3", description = "Further information is requested" },
      { name = "wontfix", color = "ffffff", description = "This will not be worked on" },

      # Types
      { name = "type:bug", color = "d73a4a", description = "Something is broken" },
      { name = "type:feature", color = "a2eeef", description = "A new capability" },
      { name = "type:proposal", color = "c5def5", description = "An idea to agree on before a PR" },
      { name = "type:docs", color = "0075ca", description = "Documentation only" },
      { name = "type:chore", color = "ededed", description = "Build, CI, refactoring, dependencies" },

      # Status
      { name = "status:needs-info", color = "fbca04", description = "Waiting on the reporter" },
      { name = "status:needs-changes", color = "d93f0b", description = "Waiting on PR author for fixes, rework, or rebase" },
      { name = "status:needs-device-test", color = "f9d0c4", description = "Ready, needs a test on goggles" },
      { name = "status:blocked", color = "b60205", description = "Waits on another issue, PR or upstream" },
      { name = "status:move-to-mod-repo", color = "e99695", description = "Needs migration to a standalone tinkerglass-mod-* repository" },

      # Hardware
      { name = "hw:g2", color = "5319e7", description = "Specific to the DJI Goggles 2" },
      { name = "hw:g3", color = "5319e7", description = "Specific to the DJI Goggles 3" },
      { name = "hw:n3", color = "5319e7", description = "Specific to the DJI Goggles N3" },
      { name = "hw:o4", color = "5319e7", description = "Specific to the DJI O4 Air Units" },

      # Areas
      { name = "integration", color = "3d1ac0", description = "Integration with other systems or components" },
      { name = "rpc", color = "013f50", description = "Remote procedure call functionality" },
      { name = "goggles ui", color = "5dbd32", description = "The tinkerglass ui in the Goggles" },
      { name = "web ui", color = "758363", description = "The Web UI of tinkerglass" },
    ] :
    lower(label.name) => label
  }

  mod_review_labels = {
    for label in [
      { name = "review:ai", color = "1d76db", description = "Run the AI-assisted mod review" },
      { name = "review:checks-passed", color = "0e8a16", description = "Mod review pre-checks passed" },
      { name = "review:checks-failed", color = "b60205", description = "Mod review pre-checks failed" },
      { name = "review:ai-approve", color = "0e8a16", description = "AI review found nothing blocking" },
      { name = "review:ai-changes", color = "fbca04", description = "AI review wants changes" },
      { name = "review:ai-reject", color = "b60205", description = "AI review found malicious or brick-risk code" },
      { name = "review:attested", color = "0e8a16", description = "A maintainer attested the release" },
      { name = "missing-release", color = "472321", description = "No tagged release is present" },
    ] :
    lower(label.name) => label
  }

  labels = merge([
    for repository in keys(var.repositories) : {
      for key, label in merge(local.shared_labels, repository == "tinkerglass-mods" ? local.mod_review_labels : {}) : "${repository}/${key}" => {
        repository  = repository
        name        = label.name
        color       = label.color
        description = label.description
      }
    }
  ]...)
}

resource "github_issue_label" "managed" {
  for_each = local.labels

  repository  = github_repository.managed[each.value.repository].name
  name        = each.value.name
  color       = each.value.color
  description = each.value.description

  lifecycle {
    prevent_destroy = true
  }
}
