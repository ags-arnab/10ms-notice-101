import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_undo_provider.g.dart';

final class NoticeReadChange {
  const NoticeReadChange(this.id, {required this.isRead});

  final String id;
  final bool isRead;
}

@riverpod
class NoticeUndoNotifier extends _$NoticeUndoNotifier {
  @override
  NoticeReadChange? build() => null;

  void offer(NoticeReadChange change) => state = change;

  void clear() => state = null;
}
