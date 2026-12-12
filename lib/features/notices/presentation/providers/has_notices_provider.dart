import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'has_notices_provider.g.dart';

@riverpod
bool hasNotices(Ref ref) {
  final notices = ref.watch(noticesProvider).unwrapPrevious().value;

  return notices != null && notices.isNotEmpty;
}
