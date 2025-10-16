import 'dart:async';

class Debouncer {
  final Duration _delay;
  Timer? _timer;

  Debouncer(this._delay);

  void call(void Function() action) {
    _timer?.cancel();
    _timer = Timer(_delay, action);
  }

  void dispose() {
    _timer?.cancel();
  }
}
