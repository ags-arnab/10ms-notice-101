import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/widgets/app_count_badge.dart';

class AppFilterChip extends StatelessWidget {
  const AppFilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onSelected,
    this.count,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onSelected;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      selected: isSelected,
      onSelected: (_) => onSelected(),
      label: Row(
        mainAxisSize: .min,
        spacing: context.spacing.xs,
        children: [
          Text(label),
          if (count case final count?)
            AppCountBadge(count: count, isInverted: isSelected),
        ],
      ),
    );
  }
}
