/// Shape language of the components: corners, borders and depth.
enum UiStyle {
  ticket('Ticket', 'Notched stubs'),
  soft('Soft', 'Round and floating'),
  block('Block', 'Thick lines, hard shadows'),
  ledger('Ledger', 'Ruled lines, no boxes');

  const UiStyle(this.label, this.description);

  final String label;
  final String description;
}
