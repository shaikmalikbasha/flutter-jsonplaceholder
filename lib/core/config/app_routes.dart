class AppRoute {
  final String path;
  final String name;

  const AppRoute({required this.path, required this.name});
}

class AppRoutes {
  AppRoutes._();

  static const home = AppRoute(path: '/', name: 'home');

  static const profile = AppRoute(path: '/profile', name: 'profile');

  static const settings = AppRoute(path: '/settings', name: 'settings');
}
