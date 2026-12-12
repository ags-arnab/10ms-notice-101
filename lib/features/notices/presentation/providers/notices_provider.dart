import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_provider.g.dart';

@riverpod
class NoticesNotifier extends _$NoticesNotifier {
  @override
  Future<List<Notice>> build() {
    return ref.watch(noticeRepositoryProvider).getNotices();
  }

  Future<void> refresh() async {
    final result = await AsyncValue.guard(
      ref.read(noticeRepositoryProvider).getNotices,
    );
    if (!ref.mounted) return;

    state = result;
  }

  Future<void> retry() {
    state = const AsyncLoading();

    return refresh();
  }
}
