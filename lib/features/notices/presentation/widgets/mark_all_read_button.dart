import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/features/notices/presentation/providers/has_notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/unread_count_provider.dart';

class MarkAllReadButton extends ConsumerWidget {
  const MarkAllReadButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(hasNoticesProvider)) return const SizedBox.shrink();

    final hasUnread = ref.watch(unreadCountProvider) != null;

    return TextButton(
      onPressed: hasUnread
          ? ref.read(noticesProvider.notifier).markAllRead
          : null,
      child: Text(context.tr(AppStrings.markAllRead)),
    );
  }
}
