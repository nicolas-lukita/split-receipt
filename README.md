# Split Bills

Split a bill between friends and print the result as a paper receipt. For
Android 7 and iOS 15 or later.

- **Two ways to split:** equally, or by who had what
- **Exact amounts:** discount, service charge, tax and tip, and shares that
  always add up to the total
- **Paper receipt:** printed line by line, torn off, and shared as a picture
- **History:** kept on the device, with who has paid
- **Your look:** seven themes based on real receipts that combine with seven
  component styles, in light and dark

## Development

The Flutter version is pinned in `.fvmrc`. With [FVM](https://fvm.app/):

```sh
fvm install
fvm flutter pub get
fvm flutter run
```

| Task | Command |
| --- | --- |
| Generate JSON code | `fvm dart run build_runner build` |
| Unit and widget tests | `fvm flutter test` |
| Whole flow on a device | `fvm flutter test integration_test -d <device>` |
| Analyze | `fvm flutter analyze` |

## Structure

```
lib/
├── blocs/          one folder per bloc: split (draft), history, settings
├── components/     widgets used by several pages, including the receipt
├── helpers/        money, allocation, sharing
├── initializers/   widgets that wrap the app: blocs, then router
├── models/         Bill and its parts, and BillSplit, which works out shares
├── pages/          one folder per page, with its own components
└── theme/          palettes, styles and the Material theme built from them
```

Amounts are stored in whole minor units (cents), never as a double. Blocs
persist themselves through `hydrated_bloc`; nothing leaves the device unless
the user shares it.

To add a theme or a style, add a value to `AppTheme` or `UiStyle`. The tests
check its text contrast.

## Documentation

- [Specification](docs/SPEC.md): what the app does
- [Architecture](docs/ARCHITECTURE.md): how it is built, and why
- [Progress](docs/PROGRESS.md): plan, status and change log
- [Agent instructions](AGENTS.md): for AI assistants, which must keep these
  documents up to date

## Releasing

See [docs/RELEASING.md](docs/RELEASING.md).

## Privacy

[Privacy policy](https://www.freeprivacypolicy.com/live/7695de33-b930-48c5-a3fb-3e7564452510)
