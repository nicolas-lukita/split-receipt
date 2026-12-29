# Architecture

How the code is built, and why. The folder overview is in the
[README](../README.md#structure).

## State

Three hydrated blocs, provided to the whole app by `BlocInitializer`. Each
saves its state as JSON in the application support directory.

| Bloc | State | Holds |
| --- | --- | --- |
| `SplitBloc` | `Bill` | The bill in progress |
| `HistoryBloc` | `HistoryState` | Printed bills, newest first, and their payments |
| `SettingsBloc` | `SettingsState` | Theme, style and brightness |

`DetailsPage` copies the draft to `HistoryBloc` when the user prints. From
there on, `ResultPage` reads the bill from the history by id. Events are sealed
classes in `event.dart`, a `part` of `bloc.dart`.

## Models

- `Bill` holds only what the user entered. Totals are getters.
- `BillSplit.of(bill)` works out what everyone owes. It is never stored, so it
  cannot disagree with the bill.
- `BillExtras` holds the discount and rates, and turns them into adjustments.

Saved JSON has to stay readable. Give every new field a default in the
constructor, and settings enums an `unknownEnumValue`. Do not rename enum
values or fields without a migration.

## Money

Amounts are `int` in minor units. Rates are `int` in thousandths of a percent.
`helpers/allocation.dart` divides amounts:

- `splitEvenly` for equal parts, with a choice of who gets the first left-over
- `allocate` for weights, by largest remainder

Use these rather than dividing yourself, or shares stop adding up.

## Theme

`buildTheme(theme, style, brightness)` builds the `ThemeData`. `AppTheme`
holds palettes, fonts, the page pattern (`PaperPattern`) and the paper of the
receipt (`ReceiptStock`). `UiStyle` names the shape language. `AppTokens` is
the theme extension for what `ThemeData` cannot express, such as the surface
shape and shadow.

| Widget | Draws |
| --- | --- |
| `AppSurface` | Cards, with the borders from `ticket_border.dart` and `till_borders.dart` |
| `PaperBackdrop` | The pattern behind a page |
| `LeaderRow` | A label, dots and an amount |
| `TotalDisplay` | The running total; a lit display in the Keys style, a red band in themes with `printsInRed` |
| `PrinterHeader` | The home title coming out of a printer, in themes with `printsInRed` |

To add a theme or style, add an enum value and handle it in the switches the
compiler points out. `test/theme/app_theme_test.dart` checks new palettes.

## Receipt

| File | Role |
| --- | --- |
| `receipt.dart` | Content, in the ink and font of the theme's `ReceiptStock` |
| `receipt_paper.dart` | Creases, specks, curl, shadow |
| `torn_edge_clipper.dart` | Ragged ends |
| `receipt_printer.dart` | Printing and tearing animation |

Randomness is seeded with the creation time of the bill. The paper sits in a
reversed scroll view, so that the newest line stays at the printer.

## Tests

`test/` mirrors `lib/`: unit tests for models and helpers, `bloc_test` for
blocs, widget tests for the flow. `integration_test/` runs the whole flow on a
device with real storage. CI runs everything except the integration test.

## Platforms

- Android 7 (API 24) and later, targeting API 36. iOS 15 and later.
- iOS uses the scene life cycle, which the iOS 27 SDK requires.
- The web and desktop folders come from the template and are not maintained.

## Decisions

| Date | Decision | Why |
| --- | --- | --- |
| 2026-12-25 | One `SplitBloc` for both split modes | Two blocs held the same data, and events went to the wrong one |
| 2026-12-25 | Whole minor units for money | Doubles made shares differ from the total |
| 2026-12-25 | Assign people per item on one page | One page per person made it hard to see what was unassigned |
| 2026-12-25 | Block printing while an item is unassigned | Otherwise part of the bill is paid by nobody |
| 2026-12-25 | Separate theme and style | 49 looks from 14 definitions |
| 2026-12-25 | `json_serializable` and `equatable`, no `freezed` | Already in use, and the models are small |
| 2026-12-25 | Fonts bundled as assets | Work offline and need no network request |
| 2026-12-25 | Receipt drawn in code, no images | Sharp at any size, and every receipt differs |
| 2026-12-25 | `material_ui` package | `flutter/material.dart` is deprecated |
| 2026-12-25 | Deploy when the version in `pubspec.yaml` changes | A release is a reviewed change, and the tag prevents a second upload |
| 2026-12-29 | Themes are real kinds of receipts. Replaces Night market, Trattoria, Lagoon and Riso, and the styles Soft and Block | They were palettes without a link to receipts |
| 2026-12-29 | The receipt takes its paper from the theme. Replaces one white receipt for all themes | A carbon copy or guest check is recognized by its paper |
