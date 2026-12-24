mock_provider "github" {}

variables {
  repositories = {
    ".github" = { description = "Profile" }
    "eyepiece-pc" = {
      description    = "PC app"
      topics         = ["tinkerglass-mod"]
      default_branch = "develop"
      is_template    = true
      template       = { owner = "example", repository = "starter" }
    }
    "tinkerglass-kernel" = { description = "Kernel", visibility = "private", allow_auto_merge = false }
    "tinkerglass-mods"   = { description = "Mod reviews" }
  }
}

run "shared_repository_labels" {
  command = plan

  assert {
    condition = alltrue([
      for repo in keys(var.repositories) :
      alltrue([
        for key, label in local.shared_labels :
        github_issue_label.managed["${repo}/${key}"].name == label.name &&
        github_issue_label.managed["${repo}/${key}"].color == label.color &&
        github_issue_label.managed["${repo}/${key}"].description == label.description
      ])
    ])
    error_message = "Every repository must receive the shared labels and metadata."
  }
  assert {
    condition     = !contains(keys(local.shared_labels), "bug") && !contains(keys(local.shared_labels), "documentation") && !contains(keys(local.shared_labels), "enhancement")
    error_message = "Legacy aliases must not coexist with their canonical labels."
  }
  assert {
    condition     = contains(keys(github_issue_label.managed), "eyepiece-pc/type:bug") && contains(keys(github_issue_label.managed), "eyepiece-pc/type:docs") && contains(keys(github_issue_label.managed), "eyepiece-pc/type:feature")
    error_message = "Canonical labels must be present in repositories that had legacy aliases."
  }
  assert {
    condition = alltrue(flatten([
      for repo in keys(var.repositories) : [
        for old, new in { "hw:goggles-2" = "hw:g2", "hw:goggles-3" = "hw:g3", "hw:goggles-n3" = "hw:n3" } :
        contains(keys(github_issue_label.managed), "${repo}/${new}") &&
        !contains(keys(github_issue_label.managed), "${repo}/${old}")
      ]
    ]))
    error_message = "Hardware labels must use their new names in every repository."
  }
  assert {
    condition = alltrue([
      for key, label in local.mod_review_labels :
      github_issue_label.managed["tinkerglass-mods/${key}"].name == label.name &&
      github_issue_label.managed["tinkerglass-mods/${key}"].color == label.color &&
      github_issue_label.managed["tinkerglass-mods/${key}"].description == label.description &&
      alltrue([
        for repo in keys(var.repositories) :
        repo == "tinkerglass-mods" || !contains(keys(github_issue_label.managed), "${repo}/${key}")
      ])
    ])
    error_message = "Mod review labels must exist only in tinkerglass-mods with their declared metadata."
  }
  assert {
    condition     = alltrue([for repo in keys(var.repositories) : !contains(keys(github_issue_label.managed), "${repo}/mod:core")])
    error_message = "The retired mod:core label must not be managed."
  }
  assert {
    condition     = github_repository_ruleset.reviews[".github"].rules[0].pull_request[0].required_approving_review_count == 1
    error_message = "The public repository preset must require one approval."
  }
  assert {
    condition     = github_repository.managed[".github"].has_issues && github_repository.managed[".github"].allow_auto_merge && !github_repository.managed[".github"].has_wiki
    error_message = "Repository settings must use the preset when not overridden."
  }
  assert {
    condition     = github_repository.managed[".github"].description == "Profile" && github_repository.managed[".github"].visibility == "public" && github_repository.managed[".github"].default_branch == "main" && !github_repository.managed[".github"].is_template
    error_message = "Repository metadata must use the declared description and defaults."
  }
  assert {
    condition     = github_repository.managed["eyepiece-pc"].description == "PC app" && github_repository.managed["eyepiece-pc"].default_branch == "develop" && github_repository.managed["eyepiece-pc"].is_template && contains(github_repository.managed["eyepiece-pc"].topics, "tinkerglass-mod") && github_repository.managed["eyepiece-pc"].template[0].owner == "example" && github_repository.managed["eyepiece-pc"].template[0].repository == "starter"
    error_message = "Repository metadata must honor explicit settings and template provenance."
  }
  assert {
    condition     = !contains(keys(github_repository_ruleset.protection), "tinkerglass-kernel") && !contains(keys(github_repository_ruleset.reviews), "tinkerglass-kernel")
    error_message = "Private repositories must not receive unsupported rulesets on GitHub Free."
  }
  assert {
    condition     = !github_repository.managed["tinkerglass-kernel"].allow_auto_merge
    error_message = "Repository exceptions must preserve disabled auto-merge."
  }
}

run "new_repository_shared_labels" {
  command = plan
  variables {
    repositories = {
      "new-repository" = { description = "New repository" }
    }
  }
  assert {
    condition     = length(github_issue_label.managed) == length(local.shared_labels) && !contains(keys(github_issue_label.managed), "new-repository/review:attested")
    error_message = "New repositories must receive the shared label catalog."
  }
}

run "preserve_unsupported_reference_reviews" {
  command = plan
  variables {
    repositories = {
      ".github" = {
        description                       = "Profile"
        review_has_unsupported_parameters = true
        manage_reviews                    = false
        has_issues                        = false
      }
    }
  }
  assert {
    condition     = length(github_repository_ruleset.reviews) == 0 && !github_repository.managed[".github"].has_issues
    error_message = "Repository exceptions must preserve unsupported review rules and disabled issues."
  }
}

run "custom_review_count" {
  command = plan
  variables {
    repositories = {
      ".github" = {
        description                     = "Profile"
        required_approving_review_count = 2
      }
    }
  }
  assert {
    condition     = github_repository_ruleset.reviews[".github"].rules[0].pull_request[0].required_approving_review_count == 2
    error_message = "Repository settings must honor a custom review count."
  }
}

run "reject_unsupported_review_update" {
  command = plan
  variables {
    repositories = {
      ".github" = {
        description                       = "Profile"
        review_has_unsupported_parameters = true
      }
    }
  }
  expect_failures = [github_repository_ruleset.reviews[".github"]]
}
