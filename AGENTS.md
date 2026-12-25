# Instructions for AI agents

Split Bills is a Flutter app for Android and iOS that splits a bill and prints
the result as a paper receipt.

## Read first

| File | Holds |
| --- | --- |
| [docs/SPEC.md](docs/SPEC.md) | What the app does: screens, rules, themes, receipt |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | How the code is built, and why |
| [docs/PROGRESS.md](docs/PROGRESS.md) | The plan, what is done, what is open |
| [docs/RELEASING.md](docs/RELEASING.md) | Google Play deploys and their secrets |

## Keep the documents up to date

**Whenever you change something, update these documents in the same branch.**
The next session relies on them. Before you finish, check each row:

| You changed | Update |
| --- | --- |
| Behavior, a screen, a calculation, a theme or the receipt | `docs/SPEC.md` |
| Structure, a bloc, a dependency, a convention, or a technical choice | `docs/ARCHITECTURE.md` |
| Anything a reader of the history would want to know | The change log in `docs/PROGRESS.md` |
| Finished, added or dropped work | The status and open items in `docs/PROGRESS.md` |
| Workflows, signing or secrets | `docs/RELEASING.md` |
| Setup, commands or the feature list | `README.md` |

- Correct or remove what is no longer true; do not only add to it.
- Record why a decision was made, and mark a reversed decision as replaced.
- Write only what you checked in the code. If a document and the code
  disagree, the code is right: fix the document.

## Rules

- This repository is public. Never commit or document passwords, keystores,
  `android/key.properties`, service account keys or private account details.
- Use the Flutter version in `.fvmrc`, through `fvm flutter` and `fvm dart`.
- Import `package:material_ui/material_ui.dart`, not the deprecated
  `package:flutter/material.dart`.
- Amounts are `int` minor units. Never use a double to store money.
- Use bloc for state that outlives a widget.
- Take colors and shapes from the theme and `AppTokens`. Only the receipt has
  colors of its own.
- Work in small PRs, stacked when they depend on each other, with
  conventional commit messages (`feat:`, `fix:`, `refactor:` ...).
- Do not credit AI tools in commits or PR descriptions.

## Before you finish

```sh
fvm dart run build_runner build   # after changing a JSON model
fvm dart format lib test integration_test
fvm flutter analyze
fvm flutter test
fvm flutter test integration_test -d <device>   # after changing the flow
```
