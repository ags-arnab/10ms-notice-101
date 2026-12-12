import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_icons.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/core/widgets/app_tag.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

class NoticeCardBody extends StatelessWidget {
  const NoticeCardBody({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Padding(
      padding: .only(top: spacing.md),
      child: Column(
        crossAxisAlignment: .start,
        spacing: spacing.sm,
        children: [
          Text(notice.bodyFor(context.locale), style: context.text.bodyMedium),
          if (notice.link != null)
            AppTag(
              icon: AppIcons.attachment,
              label: context.tr(AppStrings.attachment),
            ),
        ],
      ),
    );
  }
}
