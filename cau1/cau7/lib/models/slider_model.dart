class SliderModel {
  double _value;
  final double min;
  final double max;
  final double trackWidth;
  final double thumbSize;

  SliderModel({
    double initialValue = 0,
    this.min = 0,
    this.max = 100,
    required this.trackWidth,
    this.thumbSize = 28,
  }) : _value = initialValue;

  double get value => _value;

  double get thumbX =>
      (_value / max) * (trackWidth - thumbSize);

  int get displayValue => _value.round();

  void updateFromDx(double dx) {
    final clampedDx = dx.clamp(0.0, trackWidth - thumbSize);
    _value = (clampedDx / (trackWidth - thumbSize)) * max;
    _value = _value.clamp(min, max);
  }
}