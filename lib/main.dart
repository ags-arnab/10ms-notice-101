import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/utils/app_assets.dart';
import 'package:notice_101/core/utils/app_locales.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    ProviderScope(
      retry: (_, _) => null,
      child: EasyLocalization(
        supportedLocales: AppLocales.supported,
        fallbackLocale: AppLocales.english,
        path: AppAssets.translations,
        child: const App(),
      ),
    ),
  );
}
