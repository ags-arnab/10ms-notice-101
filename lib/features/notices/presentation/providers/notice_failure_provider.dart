import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_failure_provider.g.dart';

sealed class NoticeSaveFailure {
  const NoticeSaveFailure();
}

final class MarkReadFailure extends NoticeSaveFailure {
  const MarkReadFailure(this.id);

  final String id;
}

final class SetReadFailure extends NoticeSaveFailure {
  const SetReadFailure(this.id, {required this.isRead});

  final String id;
  final bool isRead;
}

final class MarkAllReadFailure extends NoticeSaveFailure {
  const MarkAllReadFailure();
}

@riverpod
class NoticeFailureNotifier extends _$NoticeFailureNotifier {
  @override
  NoticeSaveFailure? build() => null;

  void report(NoticeSaveFailure failure) => state = failure;

  void clear() => state = null;
}
