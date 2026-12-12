import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/network/dio_provider.dart';
import 'package:notice_101/core/storage/preferences_provider.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/data/sources/notice_local_source.dart';
import 'package:notice_101/features/notices/data/sources/notice_remote_source.dart';

NoticeRepositoryImpl createNoticeRepository(Ref ref) {
  return NoticeRepositoryImpl(
    remote: NoticeRemoteSource(dio: ref.watch(dioProvider)),
    local: NoticeLocalSource(prefs: ref.watch(preferencesProvider)),
  );
}
