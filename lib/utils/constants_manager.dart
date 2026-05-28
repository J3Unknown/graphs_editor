import 'dart:async';

class ConstantsManager {

}

enum EdgeDirection{
  none,
  forward,
  backward,
  both
}

class Debouncer {
  final Duration delay;
  Timer? _timer;

  Debouncer({required this.delay});

  void call(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() {
    _timer?.cancel();
  }
}