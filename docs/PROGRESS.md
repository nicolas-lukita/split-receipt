# Progress

The plan, its status and the change log. Update this file with every change.

## Goals

From the overhaul request of 2026-12-25:

1. Support current Android and iOS
2. Improve the code quality
3. Deploy to Google Play automatically
4. Offer several themes and UI styles to choose from
5. Make the result look and move like a real paper receipt
6. Add useful features, such as a history
7. Follow best practices, with bloc for global state
8. Deliver stacked PRs with clean commits
9. Test on simulators

## Status

Last updated: 2026-12-29. PRs 1 to 10 are merged, and 0.1.0+4 is on the
internal track of Google Play. Not merged yet: `feat/app-icon` with the new
icon, whose colors are still being chosen, and on top of it
`feat/receipt-themes`.

| # | Branch | Content |
| --- | --- | --- |
| 1 | `chore/platform-upgrade` | Flutter 3.50.4, AGP 9, iOS scene life cycle, signing outside the repo |
| 2 | `refactor/architecture` | One bloc, exact amounts, rebuilt pages, tests |
| 3 | `feat/themes` | Five themes, four styles, appearance page |
| 4 | `feat/paper-receipt` | Paper receipt with printing animation |
| 5 | `feat/bill-details` | Currency, discount, service charge, tax, tip |
| 6 | `feat/history` | History, payments, drafts, split again |
| 7 | `feat/share-receipt` | Share as picture and text |
| 8 | `ci/play-store-deploy` | CI, Play deploy, integration test |
| 9 | `docs/project-reference` | These documents |
| 10 | `fix/sheet-safe-area` | Sheets keep to the safe area, neutral bill name |

Checked on 2026-12-25: 88 unit and widget tests; the integration test on iOS
27.2 and Android 16 (Android before a last fix to chip colors); a signed
Android bundle and an unsigned iOS release build.

## Open

- [ ] Merge the new app icon, and raise the version to release it
- [ ] Upload `assets/app_icon/play_store.png` to the store listing
- [ ] Choose the colors of the app icon for light mode
- [ ] Merge the receipt themes

### Ideas, not planned

- Scan a paper receipt with the camera
- Item quantities
- Uneven shares, such as two thirds of a bottle
- Translations; all text is English and inline
- Automatic iOS deploys

## Change log

Newest first. Add a dated entry for every change.

### 2026-12-29: receipt themes

- **Added:** themes Carbon copy, Guest check, Cash register, Take-away, Dot
  matrix and Fine dining; styles Tear-off, Keys, Stamp, Form and Menu card; page patterns, dot leaders, a
  lit total display, and receipts on the paper of the theme
- **Changed:** Thermal is now Thermal roll, with Tear-off as its style; Ticket
  is shown as Stub and Ledger as Ruled. Thermal roll got a printer on the
  home page, a back print and a red total, as black on white alone was dull
- **Removed:** themes Night market, Trattoria, Lagoon and Riso; styles Soft and
  Block. Who used one gets the default.

### 2026-12-29: app icon

- **Changed:** new app icon, a receipt torn into two shares on oat, and on black
  in dark mode on iOS
- **Added:** adaptive and themed icons on Android. The icon is drawn by a
  script; see [assets/app_icon](../assets/app_icon/README.md).
- **Removed:** the exports of the placeholder icon

### 2026-12-25: safe area and bill name

- **Fixed:** the sheet for editing an item filled the screen and ran under the
  status bar. It now fits its content, and all sheets keep to the safe area.
- **Changed:** "Name of the place" is now "Bill name", since a bill can be for
  anything

### 2026-12-25: overhaul, 0.1.0+4

- **Added:** themes and styles, paper receipt and animation, currencies,
  discount, service charge, tax, tip, history, payments, drafts, split again,
  sharing, CI, Play deploys, integration test, documentation
- **Changed:** Flutter 3.50.4 and current packages; iOS 15 is the minimum;
  people are named on one page and items assigned on another; saved data moved
  from the temporary to the application support directory. Bills in progress
  from 0.0.3 are not carried over.
- **Fixed:** removing an item in custom mode did nothing; an incomplete price
  threw an exception; shares could differ from the total; `Assets/` did not
  match its lowercase references on Linux; chips flashed in the wrong color
  while being selected; running on iOS left changes to the pod lockfile
