import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fail_next_call_provider.g.dart';

@Riverpod(keepAlive: true)
class FailNextCallNotifier extends _$FailNextCallNotifier {
  @override
  bool build() => false;

  void arm() => state = true;

  bool consume() {
    final isArmed = state;
    state = false;
    return isArmed;
  }
}
