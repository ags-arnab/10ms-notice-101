import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'expanded_notice_provider.g.dart';

@riverpod
class ExpandedNoticeNotifier extends _$ExpandedNoticeNotifier {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void open(String id) => state = id;

  void close(String id) {
    if (state == id) state = null;
  }
}
