import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/debug/fail_next_call_provider.dart';
import 'package:notice_101/core/storage/preferences_provider.dart';
import 'package:notice_101/core/utils/app_assets.dart';
import 'package:notice_101/features/notices/data/mock/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/sources/notice_local_source.dart';

MockNoticeAdapter createMockNoticeAdapter(Ref ref) {
  final local = NoticeLocalSource(prefs: ref.watch(preferencesProvider));

  return MockNoticeAdapter(
    loadSeed: () => rootBundle.loadString(AppAssets.mockNotices),
    savedReadFlags: local.readFlags,
    isOffline: () async {
      final results = await Connectivity().checkConnectivity();
      return results.contains(ConnectivityResult.none);
    },
    shouldFail: () => ref.read(failNextCallProvider.notifier).consume(),
  );
}
