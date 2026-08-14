# Contributing to Geometry Dash Wear OS

First of all, thank you for taking the time to contribute. This is a small
project, but every bug report, script improvement, and pull request makes it
better for the next person trying to run Geometry Dash on their watch.

This document explains the workflow, code style, and review process so that
your contribution can be merged quickly.

---

## Table of Contents

1. [Project Philosophy](#project-philosophy)
2. [Ground Rules](#ground-rules)
3. [How to Report a Bug](#how-to-report-a-bug)
4. [How to Suggest a Feature](#how-to-suggest-a-feature)
5. [Development Setup](#development-setup)
6. [Code Style](#code-style)
7. [Testing Your Changes](#testing-your-changes)
8. [Pull Request Process](#pull-request-process)
9. [Maintainer Notes](#maintainer-notes)

---

## Project Philosophy

This repository is a **tutorial plus helper scripts**. The core value is the
documentation: clear, verified, step-by-step instructions that anyone can
follow. The scripts exist to automate the tedious parts (patching and
installing), but the docs are the source of truth.

The second principle is **no binaries**. This repository never ships APK
files or any copyrighted game content. It documents a procedure for software
you already own. Any PR that adds a binary APK or game assets will be
rejected.

The third principle is **verifiability**. Every command in the docs should
actually work. If you change a step, you must verify it (or clearly say you
couldn't and why).

---

## Ground Rules

- Be respectful in issues and pull requests. Personal attacks will not be
  tolerated.
- Do not add APK binaries, game files, or any copyrighted content to the
  repository.
- Do not add telemetry, analytics, or any kind of phone-home behavior.
- Keep the PowerShell scripts compatible with both Windows PowerShell 5.1
  and PowerShell 7+ where practical.
- Do not add emojis to scripts or documentation. The project style is plain
  text.
- Keep documentation in Spanish (the project's primary language) unless a
  section is explicitly marked as English.

---

## How to Report a Bug

Open a new issue using the **Bug report** template. The template will ask
you for:

- Your watch model and Android / Wear OS version.
- Which step failed (prerequisites, diagnosing, obtaining, patching,
  installing, running).
- What you expected to happen.
- What actually happened, including the full error message.
- Relevant console output (adb, apktool, logcat) or screenshots.

The more information you provide upfront, the faster we can reproduce and
fix the issue. Before filing, please search the existing issues to avoid
duplicates.

---

## How to Suggest a Feature

Open a new issue using the **Feature request** template. Explain:

- The problem you are trying to solve.
- How you currently solve it (or fail to).
- Your proposed solution.
- Any alternatives you have considered.

Feature requests are evaluated against the project philosophy above. A
feature that requires shipping a binary APK, or that only works on one
watch model without a documented fallback, is unlikely to be accepted.

---

## Development Setup

You need a Windows machine with PowerShell 7+ and, ideally, a Wear OS watch
to test against. To set up a local clone:

```powershell
git clone https://github.com/Israleche/geometry-dash-wear-os.git
cd geometry-dash-wear-os
```

Open the docs and scripts in your editor of choice. Visual Studio Code with
the PowerShell extension is recommended for syntax highlighting and inline
parsing.

---

## Code Style

- Use PascalCase for function names: `Get-TargetSerial`, not
  `get-target-serial`.
- Use camelCase for local variables: `$target`, not `$Target`.
- Use full parameter names in `param()` blocks. Always include
  `[CmdletBinding()]`.
- Comment every function with a `<#.SYNOPSIS ... #>` block. Document
  parameters and return values where they are not obvious.
- Keep functions under 80 lines where possible.
- Indent with 4 spaces. Do not use tabs.
- Limit lines to 120 characters where possible.
- Use `$ErrorActionPreference = "Stop"` and `try/catch` for error handling.
  Never use an empty `catch {}`.

---

## Testing Your Changes

There is no automated test suite yet. The CI workflow (`validate.yml`)
parses every `scripts/*.ps1` on both PowerShell 5.1 and PowerShell 7 to
catch syntax errors. For behavior, manual testing is the expected workflow:

1. Run `.\scripts\patch-apk.ps1 -ApkPath <your.apk>` and verify it produces
   a signed APK.
2. Run `.\scripts\install-to-watch.ps1 -ApkPath <signed.apk>` and verify the
   game launches and stays alive.
3. If you changed a doc, follow the updated steps end to end and confirm
   they work.

If you cannot test on a real watch, say so in the PR description.

---

## Pull Request Process

1. Fork the repository and create a feature branch:
   ```powershell
   git checkout -b feature/my-change
   ```
2. Make your changes. Commit with clear, descriptive messages:
   ```
   Add support for Galaxy Watch 4 in the install script
   Fix targetSdkVersion regex in patch-apk.ps1
   Clarify the ADB pairing step in docs/05-instalar.md
   ```
3. Push to your fork and open a pull request against `main`.
4. In the PR description, explain:
   - What changed and why.
   - How you tested.
   - Any known limitations or follow-up work.
5. The CI workflow will run a PowerShell syntax check. If it fails, fix the
   issue and push again.
6. A maintainer will review your PR. Be prepared to address feedback or make
   revisions.

Small, focused PRs are easier to review and merge faster. If you have several
unrelated changes, open separate PRs for each.

---

## Maintainer Notes

Maintainers should:

- Triage new issues within a week.
- Label issues with `bug`, `feature`, `question`, or `wontfix` as
  appropriate.
- Close stale issues after 30 days of inactivity.
- Ensure the CI workflow passes before merging any PR.
- Update `CHANGELOG.md` for every merged PR that changes behavior.
- Tag releases with semantic versioning: `v1.0.0`, `v1.0.1`, `v1.1.0`, etc.
- Never force-push to `main`.

When releasing a new version:

1. Add a `CHANGELOG.md` entry under a new version heading.
2. Tag the commit: `git tag v1.x.y && git push --tags`.
3. Create a GitHub Release with the changelog entry as the body.