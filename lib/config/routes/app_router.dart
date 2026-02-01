import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/fields/presentation/pages/fields_page.dart';
import '../../features/analysis/presentation/pages/crop_analysis_page.dart';
import '../../features/weather/presentation/pages/weather_page.dart';
import '../../features/alerts/presentation/pages/alerts_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/fields',
        builder: (context, state) => const FieldsPage(),
      ),
      GoRoute(
        path: '/analysis',
        builder: (context, state) => const CropAnalysisPage(),
      ),
      GoRoute(
        path: '/weather',
        builder: (context, state) => const WeatherPage(),
      ),
      GoRoute(
        path: '/alerts',
        builder: (context, state) => const AlertsPage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
    ],
  );
});
