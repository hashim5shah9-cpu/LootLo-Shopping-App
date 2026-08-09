enum DeviceType { mobile, tablet, desktop }

class Breakpoints {
  Breakpoints._();

  static const double mobile = 600;
  static const double tablet = 1024;

  static DeviceType of(double width) {
    if (width < mobile) return DeviceType.mobile;
    if (width < tablet) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  static int gridColumns(double width) {
    if (width < mobile) return 2;
    if (width < tablet) return 3;
    if (width < 1440) return 4;
    return 6;
  }

  static double productGridMaxWidth = 1400;

  static double contentPadding(double width) {
    if (width < mobile) return 16;
    if (width < tablet) return 24;
    return 32;
  }

  static double contentMaxWidth = 1400;
}
