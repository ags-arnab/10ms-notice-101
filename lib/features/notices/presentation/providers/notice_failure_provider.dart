import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_failure_provider.g.dart';

@riverpod
class NoticeFailureNotifier extends _$NoticeFailureNotifier {
  @override
  String? build() => null;

  void report(String id) => state = id;

  void clear() => state = null;
}
