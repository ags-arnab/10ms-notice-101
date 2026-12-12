import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_icons.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/core/widgets/app_state_view.dart';

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({super.key, required this.onRefresh});

  final RefreshCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return AppStateView(
      icon: AppIcons.noticesEmpty,
      title: context.tr(AppStrings.emptyTitle),
      message: context.tr(AppStrings.emptyMessage),
      onRefresh: onRefresh,
    );
  }
}
