import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/debug/fail_next_call_provider.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_icons.dart';
import 'package:notice_101/core/utils/app_strings.dart';

class DebugFailSwitch extends ConsumerWidget {
  const DebugFailSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!kDebugMode) return const SizedBox.shrink();

    final isArmed = ref.watch(failNextCallProvider);
    final colors = context.colors;

    return IconButton(
      tooltip: context.tr(AppStrings.debugFailNextCall),
      color: isArmed ? colors.error : colors.onSurfaceVariant,
      icon: const Icon(AppIcons.debugFail),
      onPressed: ref.read(failNextCallProvider.notifier).arm,
    );
  }
}
