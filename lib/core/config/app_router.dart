import 'package:go_router/go_router.dart';
import 'package:jsonplaceholder/core/config/app_routes.dart';
import 'package:jsonplaceholder/features/users/presentation/pages/users_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home.path,
  routes: [
    GoRoute(
      path: AppRoutes.home.path,
      name: AppRoutes.home.name,
      builder: (context, state) => const UsersPage(),
    ),
    // GoRoute(
    //   path: AppRoutes.profile.path,
    //   name: AppRoutes.profile.name,
    //   builder: (context, state) => const ProfileScreen(),
    // ),
    // GoRoute(
    //   path: AppRoutes.settings.path,
    //   name: AppRoutes.settings.name,
    //   builder: (context, state) => const SettingsScreen(),
    // ),
  ],
);
