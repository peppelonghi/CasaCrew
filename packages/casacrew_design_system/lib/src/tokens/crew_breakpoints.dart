/// Responsive layout breakpoints and shell dimensions for Casa Crew Glass.
class CrewBreakpoints {
  const CrewBreakpoints._();

  /// Width threshold below which compact navigation (`CrewBottomNav`) is used.
  static const double compactMax = 600.0;

  /// Width of the floating sidebar (`CrewSidebar`) on medium/expanded layouts.
  static const double sidebarWidth = 232.0;

  /// Default width for `CrewDialog` and `CrewToast` containers.
  static const double dialogWidth = 360.0;

  /// Width of a `CrewMediaCard` in a horizontal gallery (e.g. template picker).
  static const double mediaCardWidth = 184.0;
}
