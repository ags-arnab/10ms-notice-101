import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/network/dio_provider.dart';
import 'package:notice_101/core/storage/preferences_provider.dart';
import 'package:notice_101/core/utils/app_assets.dart';
import 'package:notice_101/core/utils/app_locales.dart';
import 'package:notice_101/core/utils/storage_keys.dart';
import 'package:notice_101/features/notices/data/mock/mock_notice_adapter_factory.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_factory.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final (_, preferences) = await (
    EasyLocalization.ensureInitialized(),
    SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {StorageKeys.readFlags},
      ),
    ),
  ).wait;

  runApp(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        preferencesProvider.overrideWithValue(preferences),
        httpClientAdapterProvider.overrideWith(createMockNoticeAdapter),
        noticeRepositoryProvider.overrideWith(createNoticeRepository),
      ],
      child: EasyLocalization(
        supportedLocales: AppLocales.supported,
        fallbackLocale: AppLocales.english,
        path: AppAssets.translations,
        child: const App(),
      ),
    ),
  );
}
