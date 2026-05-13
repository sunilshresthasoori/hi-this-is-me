import 'package:flutter/material.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/trek_detail/presentation/pages/trek_detail_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String home       = '/';
  static const String explore    = '/explore';
  static const String trekDetail = '/trek-detail';
  static const String community  = '/community';
  static const String profile    = '/profile';

  static void pushTrekDetail(BuildContext context, {required String trekId}) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => TrekDetailPage(trekId: trekId),
        transitionsBuilder: (_, anim, __, child) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 320),
      ),
    );
  }
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return _fade(const HomePage());
      case AppRoutes.trekDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        final trekId = args?['trekId'] as String? ?? 'everest-base';
        return _slide(TrekDetailPage(trekId: trekId));
      default:
        return _fade(const HomePage());
    }
  }

  static PageRouteBuilder _fade(Widget page) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, anim, __, child) =>
        FadeTransition(opacity: anim, child: child),
    transitionDuration: const Duration(milliseconds: 280),
  );

  static PageRouteBuilder _slide(Widget page) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, anim, __, child) => SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
      child: child,
    ),
    transitionDuration: const Duration(milliseconds: 320),
  );
}