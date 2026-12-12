import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_failure_listener.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_undo_listener.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_app_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_body.dart';

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NoticeFailureListener(
      child: NoticeUndoListener(
        child: Scaffold(
          appBar: NoticesAppBar(),
          body: Column(
            children: [
              NoticeFilterBar(),
              Expanded(child: NoticesBody()),
            ],
          ),
        ),
      ),
    );
  }
}
