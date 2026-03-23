class SliderUtils {
  static double valueToPercent(double value, double max) {
    return (value / max).clamp(0.0, 1.0);
  }

  static String formatValue(double value) {
    return value.round().toString();
  }
}