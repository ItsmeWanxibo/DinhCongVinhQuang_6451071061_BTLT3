class CounterModel {
  int count;

  CounterModel({this.count = 0});

  void increment() {
    count++;
  }

  String get displayText => 'Tap count: $count';
}