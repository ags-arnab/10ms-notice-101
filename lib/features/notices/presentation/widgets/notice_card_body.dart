import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

class NoticeCardBody extends StatelessWidget {
  const NoticeCardBody({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .only(top: context.spacing.md),
      child: Text(
        notice.bodyFor(context.locale),
        style: context.text.bodyMedium,
      ),
    );
  }
}
