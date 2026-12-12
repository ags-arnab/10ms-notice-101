import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_sizes.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/features/notices/presentation/widgets/debug_fail_switch.dart';
import 'package:notice_101/features/notices/presentation/widgets/language_toggle.dart';
import 'package:notice_101/features/notices/presentation/widgets/mark_all_read_button.dart';

class NoticesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NoticesAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(AppSizes.toolbarHeight);

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: context.sizes.toolbarMaxTextScale,
      child: AppBar(
        title: Text(context.tr(AppStrings.noticesTitle)),
        actions: const [
          MarkAllReadButton(),
          LanguageToggle(),
          DebugFailSwitch(),
        ],
      ),
    );
  }
}
