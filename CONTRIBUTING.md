# Contributing to tinkerglass

Thanks for helping. This applies to every repository in tinkerglass-org; a repository's own
README or AGENTS.md adds what is specific to it.

## Where things live

- [tinkerglass](https://github.com/tinkerglass-org/tinkerglass): the core: `tgd`, the web app,
  the goggles' console, the control protocol and the `tg` tool.
- `tinkerglass-mod-*`: one repository per mod. New mods start from
  [tinkerglass-mod-template](https://github.com/tinkerglass-org/tinkerglass-mod-template).
- [eyepiece-pc](https://github.com/tinkerglass-org/eyepiece-pc): the PC side of PC Display.

## Issues

- **Bugs:** use the bug form. The goggles model, firmware and the app's "Download report" file
  usually decide whether we can fix it.
- **Not sure which repository?** Report it in tinkerglass; we move it.
- **Larger changes and new mods:** open a proposal first and agree on the approach before
  writing the PR.
- **Questions:** [Discord](https://discord.gg/VDQUHDF6An), not issues.

## Pull requests

- One topic per pull request; say what changes and why, and link the issue with `Closes #123`.
- Title and commit subjects: `<area>: <action>`, imperative, lowercase area
  (`analog: keep the picture at the edge of range`).
- A branch in an org repository (not a fork) is named `users/<username>/<feature>`.
- Say where you tested: which goggles and firmware, or that it ran on the host only.
- CI must pass. A maintainer merges.

## Labels

| Label | Meaning |
|---|---|
| `type:bug`, `type:feature`, `type:proposal`, `type:docs`, `type:chore` | what kind of issue or PR |
| `status:needs-info` | waiting on the reporter |
| `status:needs-changes` | waiting on PR author (fixes, rework, or rebase) |
| `status:needs-device-test` | ready, needs a test on goggles |
| `status:blocked` | waits on another issue, PR or upstream |
| `hw:goggles-3`, `hw:goggles-n3` | specific to one goggles model |
| `area:*` | part of the core (tinkerglass only) |
| `good first issue`, `help wanted` | good places to start |

## Safety

The goggles have no recovery mode. Read
[docs/safety.md](https://github.com/tinkerglass-org/tinkerglass/blob/main/docs/safety.md)
before changing anything that boots, installs or writes outside `/data`.
