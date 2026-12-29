/// Shape language of the components, each taken from something at a till.
enum UiStyle {
  tearOff('Tear-off', 'Ragged edge, fresh off the roll'),
  ticket('Stub', 'Notched, one half for you'),
  ledger('Ruled', 'Printed lines, no boxes'),
  keys('Keys', 'Raised buttons and a lit display'),
  stamp('Stamp', 'Double frame, inked by hand'),
  form('Form', 'Punched edges, continuous paper'),
  menuCard('Menu card', 'Gold rules, scooped corners');

  const UiStyle(this.label, this.description);

  final String label;
  final String description;
}
