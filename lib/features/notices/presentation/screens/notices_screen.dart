import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_app_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_empty_view.dart';

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: NoticesAppBar(),
      body: Column(
        children: [
          NoticeFilterBar(),
          Expanded(child: NoticesEmptyView()),
        ],
      ),
    );
  }
}
