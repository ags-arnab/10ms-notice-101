import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/providers/expanded_notice_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filtered_notices_provider.g.dart';

@riverpod
AsyncValue<List<Notice>> filteredNotices(Ref ref) {
  final filter = ref.watch(noticeFilterProvider);
  final expandedId = ref.watch(expandedNoticeProvider);

  return ref
      .watch(noticesProvider)
      .whenData(
        (notices) => switch (filter) {
          .all => notices,
          .unread => [
            for (final notice in notices)
              if (!notice.isRead || notice.id == expandedId) notice,
          ],
          .exams || .classes || .general => [
            for (final notice in notices)
              if (notice.category == filter.category) notice,
          ],
        },
      );
}
