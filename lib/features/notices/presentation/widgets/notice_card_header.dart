import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card_meta.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_category_tile.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_new_label.dart';

class NoticeCardHeader extends StatelessWidget {
  const NoticeCardHeader({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final text = context.text;

    return Row(
      spacing: spacing.md,
      children: [
        NoticeCategoryTile(category: notice.category),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            spacing: spacing.xs,
            children: [
              Text(
                notice.titleFor(context.locale),
                style: notice.isRead ? text.bodyMedium : text.titleSmall,
              ),
              NoticeCardMeta(notice: notice),
            ],
          ),
        ),
        if (!notice.isRead) const NoticeNewLabel(),
      ],
    );
  }
}
