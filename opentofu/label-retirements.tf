# Remove this migration after its deletions have been applied.

resource "github_issue_label" "retiring" {
  for_each = toset([])

  repository = each.key
  name       = each.key
  color      = "000000"
}

moved {
  from = github_issue_label.managed[".github/missing-release"]
  to   = github_issue_label.retiring[".github/missing-release"]
}

moved {
  from = github_issue_label.managed[".github/mod:core"]
  to   = github_issue_label.retiring[".github/mod:core"]
}

moved {
  from = github_issue_label.managed[".github/review:ai"]
  to   = github_issue_label.retiring[".github/review:ai"]
}

moved {
  from = github_issue_label.managed[".github/review:ai-approve"]
  to   = github_issue_label.retiring[".github/review:ai-approve"]
}

moved {
  from = github_issue_label.managed[".github/review:ai-changes"]
  to   = github_issue_label.retiring[".github/review:ai-changes"]
}

moved {
  from = github_issue_label.managed[".github/review:ai-reject"]
  to   = github_issue_label.retiring[".github/review:ai-reject"]
}

moved {
  from = github_issue_label.managed[".github/review:attested"]
  to   = github_issue_label.retiring[".github/review:attested"]
}

moved {
  from = github_issue_label.managed[".github/review:checks-failed"]
  to   = github_issue_label.retiring[".github/review:checks-failed"]
}

moved {
  from = github_issue_label.managed[".github/review:checks-passed"]
  to   = github_issue_label.retiring[".github/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/missing-release"]
  to   = github_issue_label.retiring["eyepiece-pc/missing-release"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/mod:core"]
  to   = github_issue_label.retiring["eyepiece-pc/mod:core"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/review:ai"]
  to   = github_issue_label.retiring["eyepiece-pc/review:ai"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/review:ai-approve"]
  to   = github_issue_label.retiring["eyepiece-pc/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/review:ai-changes"]
  to   = github_issue_label.retiring["eyepiece-pc/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/review:ai-reject"]
  to   = github_issue_label.retiring["eyepiece-pc/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/review:attested"]
  to   = github_issue_label.retiring["eyepiece-pc/review:attested"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/review:checks-failed"]
  to   = github_issue_label.retiring["eyepiece-pc/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["eyepiece-pc/review:checks-passed"]
  to   = github_issue_label.retiring["eyepiece-pc/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-kernel/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-kernel/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-kernel/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-kernel/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-kernel/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-kernel/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-kernel/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-kernel/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-kernel/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-kernel/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-aircraft-list/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-aircraft-list/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-analog/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-analog/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-background/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-background/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-crashtest/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-crashtest/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-doom/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-doom/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-lua/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-lua/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-network/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-network/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-osd-fonts/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-osd-fonts/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-pcdisplay/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-pcdisplay/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-qol/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-qol/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-realview-wide/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-realview-wide/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-screencast/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-screencast/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-sounds/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-sounds/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-template/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-template/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/missing-release"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/review:ai"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/review:attested"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mod-themes/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass-mod-themes/review:checks-passed"]
}

moved {
  from = github_issue_label.managed["tinkerglass-mods/mod:core"]
  to   = github_issue_label.retiring["tinkerglass-mods/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass/missing-release"]
  to   = github_issue_label.retiring["tinkerglass/missing-release"]
}

moved {
  from = github_issue_label.managed["tinkerglass/mod:core"]
  to   = github_issue_label.retiring["tinkerglass/mod:core"]
}

moved {
  from = github_issue_label.managed["tinkerglass/review:ai"]
  to   = github_issue_label.retiring["tinkerglass/review:ai"]
}

moved {
  from = github_issue_label.managed["tinkerglass/review:ai-approve"]
  to   = github_issue_label.retiring["tinkerglass/review:ai-approve"]
}

moved {
  from = github_issue_label.managed["tinkerglass/review:ai-changes"]
  to   = github_issue_label.retiring["tinkerglass/review:ai-changes"]
}

moved {
  from = github_issue_label.managed["tinkerglass/review:ai-reject"]
  to   = github_issue_label.retiring["tinkerglass/review:ai-reject"]
}

moved {
  from = github_issue_label.managed["tinkerglass/review:attested"]
  to   = github_issue_label.retiring["tinkerglass/review:attested"]
}

moved {
  from = github_issue_label.managed["tinkerglass/review:checks-failed"]
  to   = github_issue_label.retiring["tinkerglass/review:checks-failed"]
}

moved {
  from = github_issue_label.managed["tinkerglass/review:checks-passed"]
  to   = github_issue_label.retiring["tinkerglass/review:checks-passed"]
}
