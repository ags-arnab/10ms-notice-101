import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_filter_provider.g.dart';

@riverpod
class NoticeFilterNotifier extends _$NoticeFilterNotifier {
  @override
  NoticeFilter build() => .all;

  void select(NoticeFilter filter) => state = filter;
}
