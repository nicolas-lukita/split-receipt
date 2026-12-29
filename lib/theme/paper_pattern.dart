/// What is printed on the paper behind a page.
enum PaperPattern {
  plain,

  /// The red stripes that warn that the roll is about to end, over the faint
  /// print on the back of the paper.
  rollEnd,

  /// The red margin line of an order pad.
  margin,

  /// Loose fibres in wrapping paper.
  fibres,

  /// The tinted bars of continuous printer paper.
  bars,

  /// The woven ornament of a damask tablecloth.
  damask,
}
