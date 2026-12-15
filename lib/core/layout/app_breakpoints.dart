/// The widths the layout switches on. Nothing else in the app compares against
/// a raw number, so moving a breakpoint is a one-line change here.
class AppBreakpoints {
  const AppBreakpoints._();

  /// Below this width the page is a phone.
  static const double phone = 600;

  /// At or above this width the page is a desktop. Between phone and tablet is
  /// a tablet.
  static const double tablet = 1024;

  /// Where a section stops stacking: the header shows its nav, the hero sits
  /// beside the photo, the shelf becomes a row, and the detail, roles and
  /// download rows go two-column.
  static const double stacked = 820;

  /// The hero headline only takes its largest size past this width.
  static const double wideHero = 1100;

  /// Nothing on the page grows wider than this, however wide the window is.
  static const double contentMaxWidth = 1280;
}
