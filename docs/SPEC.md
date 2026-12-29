# Specification

What the app does today. Update this file together with the behavior.

## Flow

```
Home -> Items -> People -> (Assign) -> Details -> Receipt -> Home
```

Assign only appears when splitting by item.

| Screen | Route | What the user does |
| --- | --- | --- |
| Home | `/home` | Picks a split mode, continues a draft, opens one of the 3 newest receipts. Shows a sample receipt while there are none. |
| Items | `/items` | Adds, edits (tap) and removes items, with undo. Picks the currency. Needs at least one item to go on. |
| People | `/people` | Sets 2 to 50 people. Names are optional; the fallback is "Person 2". |
| Assign | `/assign` | Taps who shared each item. Going on requires every item to be assigned; one button shares the rest with everyone. |
| Details | `/details` | Optional bill name, discount, service charge, tax and tip. "Print receipt" saves the bill to the history. |
| Receipt | `/receipts/:id` | Shares the receipt, checks off who has paid, or starts a new bill with the same people. `?print` plays the animation. |
| Receipts | `/history` | Opens a saved receipt, or swipes left to delete it, with undo. |
| Appearance | `/appearance` | Picks theme, style and light, dark or automatic mode. |

## Rules

### Amounts

- Shares always add up to the total, to the smallest unit of the currency.
- Equal split: the total is divided evenly; left-over cents go to the first
  people, one each.
- Split by item: each item is divided evenly between those who shared it.
  Left-over cents start at a different person for each item.
- Extras are calculated in this order:
  1. The discount comes off the subtotal, down to zero at most.
  2. Service charge and tip are a percentage of what remains.
  3. Tax is a percentage of what remains plus the service charge.
- When splitting by item, extras are divided in proportion to what each person
  ordered. In an equal split they are part of the evenly divided total.
- Percentages go from 0 to 100, with up to three decimals.

### Input

- An amount may use a dot or a comma as decimal separator, and separators
  between groups of three digits. It must be positive and below one billion.
- An item without a name is called "Item".

### Currencies

USD, EUR, GBP, SGD, HKD, MYR and AUD with two decimals; TWD, IDR and JPY with
none. Changing the currency keeps the numbers as typed, rounded if needed. It
does not convert them. A new bill starts in the currency of the last one.

### Drafts and history

- The bill in progress survives a restart. Home offers to continue it when it
  has items and has not been printed.
- Printing the same bill again replaces the saved one and keeps the payments
  of people who are still on it.
- A bill is settled when everyone has paid.
- All data stays on the device unless the user shares a receipt.

## Appearance

Every theme is a real kind of receipt, and every style is something found at a
till. Any theme combines with any style. Selecting a theme also selects its
suggested style. The default is Thermal roll with Tear-off, in the system's
mode.

| Theme | Character | Page | Title font | Suggested style |
| --- | --- | --- | --- | --- |
| Thermal roll | Black and red print on white | Red end-of-roll stripes, over a faint back print of the app name | IBM Plex Mono | Tear-off |
| Carbon copy | Yellow sheet, blue print; the carbon sheet in dark mode | Plain | Courier Prime | Stub |
| Guest check | Green order pad of a diner | Red margin line | DM Serif Display | Ruled |
| Cash register | Putty plastic, red total key | Plain | Barlow Condensed | Keys |
| Take-away | Brown paper bag, stamped in red | Paper fibres | Archivo Black | Stamp |
| Dot matrix | Violet ribbon on continuous paper | Tinted bars | VT323 | Form |
| Fine dining | Ivory card, gold rules, burgundy ink; a leather bill folder in dark mode | Damask | Cormorant SC | Menu card |

| Style | Shape |
| --- | --- |
| Tear-off | Cards with a ragged lower edge |
| Stub | Notched cards, small corners |
| Ruled | No boxes, ruled lines |
| Keys | Raised keys, and the total on a lit display |
| Stamp | Double frame |
| Form | Punched strips and perforations on both sides |
| Menu card | Scooped corners and a fine double rule |

Thermal roll prints in two colors: the running total is a red band, and the
home page opens with a printer that feeds out the title. With reduced motion
the title is there at once.

In every style, dots lead from an item to its price, amounts use the font of
the receipt, and a perforation closes the app bar.

Body text is Barlow everywhere. On background and surface, text reaches a
contrast of 7:1, and muted text and highlights reach 4.5:1.

The app icon is a receipt torn into two shares, with a red total on oat. It
does not change with the theme. iOS shows it on black in dark mode; Android has
no icon for dark mode. On Android 13 and later it follows the colors of
the system when themed icons are on.

## Receipt

- Paper, ink and font come from the theme, such as blue Courier on yellow for
  Carbon copy, and are the same in light and dark mode. A shared picture uses
  the theme that is selected at that moment.
- Ragged at both ends, with creases, specks and a slight curl. The same bill
  is always torn and creased in the same way.
- Lists the items, subtotal and extras, the total, and what each person pays
  with the items behind it.
- Marks people who have paid, and gets a red SETTLED stamp when all have.
- The barcode is decoration and cannot be scanned.

Animation: the paper feeds upwards out of a printer line by line, for 1.4 to
4.2 seconds depending on its length. It is then pulled from one side, torn off
and swings back while the printer slides away. Haptics follow the lines and
the tear. A tap skips it, and it does not play when the system asks for
reduced motion or when a saved receipt is opened.

Sharing sends a PNG of the receipt together with the amounts as text.
