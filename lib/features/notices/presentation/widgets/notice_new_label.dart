import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_strings.dart';

class NoticeNewLabel extends StatelessWidget {
  const NoticeNewLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      context.tr(AppStrings.newLabel),
      semanticsLabel: context.tr(AppStrings.filterUnread),
      style: context.text.labelMedium?.copyWith(color: context.colors.primary),
    );
  }
}
