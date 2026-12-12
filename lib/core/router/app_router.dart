import 'package:go_router/go_router.dart';
import 'package:notice_101/core/utils/app_routes.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.notices,
    routes: [
      GoRoute(
        path: AppRoutes.notices,
        builder: (_, _) => const NoticesScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
