/// Responsive layout breakpoints and shell dimensions for Casa Crew Glass.
class CrewBreakpoints {
  const CrewBreakpoints._();

  /// Width threshold below which compact navigation (`CrewBottomNav`) is used.
  static const double compactMax = 600.0;

  /// Width of the floating sidebar (`CrewSidebar`) on medium/expanded layouts.
  static const double sidebarWidth = 232.0;

  /// Default width for `CrewDialog` and `CrewToast` containers.
  static const double dialogWidth = 360.0;

  /// Width of a `CrewPanelDialog` (e.g. the Platinotto chat on wide screens).
  static const double panelDialogWidth = 480.0;

  /// Maximum height of a `CrewPanelDialog`.
  static const double panelDialogMaxHeight = 720.0;

  /// Width of a `CrewMediaCard` in a horizontal gallery (e.g. template picker).
  static const double mediaCardWidth = 184.0;

  /// Maximum width of a page's content column on wide screens.
  static const double contentMaxWidth = 970.0;

  /// Width of the primary action beside a page header on wide screens.
  static const double headerActionWidth = 180.0;

  /// Maximum width of the graphic preview panel (Studio, Post).
  static const double previewMaxWidth = 680.0;

  /// Maximum width of a detail page (e.g. draft detail) on wide screens.
  static const double detailMaxWidth = 1080.0;

  /// Width of a side panel next to a list on wide screens.
  static const double sidePanelWidth = 360.0;

  /// Height of a photo preview under an upload field.
  static const double photoPreviewHeight = 180.0;
}
