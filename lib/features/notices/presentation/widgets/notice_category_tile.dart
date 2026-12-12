import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_icons.dart';
import 'package:notice_101/core/widgets/app_icon_tile.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

class NoticeCategoryTile extends StatelessWidget {
  const NoticeCategoryTile({super.key, required this.category});

  final NoticeCategory category;

  @override
  Widget build(BuildContext context) {
    return AppIconTile(
      icon: switch (category) {
        .general => AppIcons.categoryGeneral,
        .classes => AppIcons.categoryClasses,
        .exams => AppIcons.categoryExams,
      },
    );
  }
}
