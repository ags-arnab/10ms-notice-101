import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_icons.dart';
import 'package:notice_101/core/utils/app_locales.dart';
import 'package:notice_101/core/utils/app_strings.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.tr(AppStrings.languageSwitch),
      icon: const Icon(AppIcons.language),
      onPressed: () => context.setLocale(AppLocales.other(context.locale)),
    );
  }
}
