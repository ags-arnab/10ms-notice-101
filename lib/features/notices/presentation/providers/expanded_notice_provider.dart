import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'expanded_notice_provider.g.dart';

@riverpod
class ExpandedNoticeNotifier extends _$ExpandedNoticeNotifier {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;
}
