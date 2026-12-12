import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'unread_count_provider.g.dart';

@riverpod
int? unreadCount(Ref ref) {
  final notices =
      ref.watch(noticesProvider).unwrapPrevious().value ?? const <Notice>[];
  final unread = notices.where((notice) => !notice.isRead);

  return unread.isEmpty ? null : unread.length;
}
