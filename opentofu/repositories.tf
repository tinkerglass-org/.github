variable "repositories" {
  description = "Explicit repository inventory. Private repositories do not receive rulesets on GitHub Free."
  type = map(object({
    description    = string
    visibility     = optional(string, "public")
    topics         = optional(set(string), [])
    is_template    = optional(bool, false)
    default_branch = optional(string, "main")
    template = optional(object({
      owner                = string
      repository           = string
      include_all_branches = optional(bool, false)
    }))
    review_has_unsupported_parameters = optional(bool, false)
    has_issues                        = optional(bool, true)
    has_discussions                   = optional(bool, false)
    has_projects                      = optional(bool, false)
    has_wiki                          = optional(bool, false)
    allow_merge_commit                = optional(bool, true)
    allow_squash_merge                = optional(bool, true)
    allow_rebase_merge                = optional(bool, false)
    allow_auto_merge                  = optional(bool, true)
    allow_update_branch               = optional(bool, false)
    delete_branch_on_merge            = optional(bool, true)
    web_commit_signoff_required       = optional(bool, false)
    manage_reviews                    = optional(bool, true)
    required_approving_review_count   = optional(number, 1)
  }))
  default = {
    ".github" = {
      description = "Organization profile"
    }
    "eyepiece-pc" = {
      description = "PC side of eyepiece: stream the PC screen to DJI Goggles 3 over USB, head tracking back"
    }
    "tinkerglass" = {
      description                       = "Mod platform for DJI Goggles 3: on-device runtime, mods, static web installer and dev CLI"
      review_has_unsupported_parameters = true
      manage_reviews                    = false
    }
    "tinkerglass-kernel" = {
      description      = "Build kernel modules compatible with the stock kernel of the DJI Goggles 3"
      visibility       = "private"
      allow_auto_merge = false
    }
    "tinkerglass-mod-aircraft-list" = {
      description = "Hide aircraft you don't fly from the goggles' Select Aircraft list."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-analog" = {
      description = "Analog 5.8 GHz video, received by the goggles' own radio."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-background" = {
      description = "A calm background for the home screen, drawn on the goggles, or your own picture."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-crashtest" = {
      description = "Crashes or hangs on purpose to test the fallbacks (bench only)."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-doom" = {
      description = "Native Doom on the DJI Goggles 3. Head aim, stick movement, shareware episode included. A tinkerglass mod."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-lua" = {
      description = "Implement your own mods with Lua scripts on the Goggles"
      topics      = ["tinkerglass-mod"]
      template = {
        owner      = "tinkerglass-org"
        repository = "tinkerglass-mod-template"
      }
    }
    "tinkerglass-mod-network" = {
      description = "The goggles on a network: their own Wi-Fi hotspot, or a Wi-Fi network they join."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-osd-fonts" = {
      description = "Choose the typefaces of the OSD: the flight controller's overlay (Betaflight / INAV) and the goggles' own readouts."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-pcdisplay" = {
      description = "Use the goggles as a PC monitor over USB, with head tracking."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-qol" = {
      description = "Quality of Life tweaks for DJI Goggles 3 — a tinkerglass mod."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-realview-wide" = {
      description = "Wider Real View for DJI Goggles 3 — a tinkerglass mod"
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-screencast" = {
      description = "Watch the drone's video on a PC over USB or the network."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-sounds" = {
      description = "Choose how the goggles' button clicks sound (soft clicks, chimes, bubbles, wood or a quiet tick) and how loud the buzzer is."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mod-template" = {
      description = "Starting point for new mods: a setting, a libc hook, a menu entry and a row on Home."
      topics      = ["tinkerglass-mod"]
      is_template = true
    }
    "tinkerglass-mod-themes" = {
      description = "Matching color palettes and looks for the tinkerglass console and DJI menus."
      topics      = ["tinkerglass-mod"]
    }
    "tinkerglass-mods" = {
      description = "A repo to manage the mod review and attestation process"
    }
  }

  validation {
    condition     = length(var.repositories) > 0
    error_message = "Repository inventory must not be empty."
  }
}

resource "github_repository" "managed" {
  for_each = var.repositories

  name                        = each.key
  description                 = each.value.description
  visibility                  = each.value.visibility
  topics                      = each.value.topics
  is_template                 = each.value.is_template
  default_branch              = each.value.default_branch
  has_issues                  = each.value.has_issues
  has_discussions             = each.value.has_discussions
  has_projects                = each.value.has_projects
  has_wiki                    = each.value.has_wiki
  allow_merge_commit          = each.value.allow_merge_commit
  allow_squash_merge          = each.value.allow_squash_merge
  allow_rebase_merge          = each.value.allow_rebase_merge
  allow_auto_merge            = each.value.allow_auto_merge
  allow_update_branch         = each.value.allow_update_branch
  delete_branch_on_merge      = each.value.delete_branch_on_merge
  web_commit_signoff_required = each.value.web_commit_signoff_required

  merge_commit_title          = "MERGE_MESSAGE"
  merge_commit_message        = "PR_TITLE"
  squash_merge_commit_title   = "COMMIT_OR_PR_TITLE"
  squash_merge_commit_message = "COMMIT_MESSAGES"

  dynamic "template" {
    for_each = each.value.template == null ? [] : [each.value.template]
    content {
      owner                = template.value.owner
      repository           = template.value.repository
      include_all_branches = template.value.include_all_branches
    }
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes = [
      homepage_url, private, archived, pages, security_and_analysis, vulnerability_alerts,
      ignore_vulnerability_alerts_during_read,
      allow_forking, fork, source_owner, source_repo,
    ]
  }
}

resource "github_repository_ruleset" "protection" {
  for_each = {
    for name, repo in var.repositories : name => repo if repo.visibility == "public"
  }

  repository  = github_repository.managed[each.key].name
  name        = "main protection"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    non_fast_forward = true
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository_ruleset" "reviews" {
  for_each = {
    for name, repo in var.repositories : name => repo
    if repo.visibility == "public" && repo.manage_reviews
  }

  repository  = github_repository.managed[each.key].name
  name        = "PR Reviews"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  bypass_actors {
    actor_type  = "OrganizationAdmin"
    bypass_mode = "always"
  }

  rules {
    pull_request {
      allowed_merge_methods           = ["merge"]
      required_approving_review_count = each.value.required_approving_review_count
    }
  }

  lifecycle {
    prevent_destroy = true
    precondition {
      condition     = !each.value.review_has_unsupported_parameters
      error_message = "Existing PR Reviews has provider-unsupported requirements. Set manage_reviews = false to preserve it."
    }
  }
}
