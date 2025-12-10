import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:mindtap/core/config/route_constant.dart';
import 'package:mindtap/features/authentication/presentation/pages/login_page.dart';
import 'package:mindtap/features/note/domain/entities/note.dart';
import 'package:mindtap/features/note/presentation/pages/edit_note.dart';

import '../../features/note/presentation/pages/home.dart';

GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    debugLogDiagnostics: true,
    navigatorKey: _navigatorKey,
    initialLocation: RouteConstant.notePath,
    routes: [
      GoRoute(
        path: RouteConstant.notePath,
        name: RouteConstant.notePathName,
        builder: (context, state) => Home(),
      ),
      GoRoute(
        path: RouteConstant.editNotePath,
        name: RouteConstant.editNotePathName,
        builder: (context, state) {
          final Note? note = state.extra as Note?;
          return EditNote(note: note);
        },
      ),
      GoRoute(
        path: RouteConstant.loginPath,
        name: RouteConstant.loginPathName,
        builder: (context, state) => LoginPage(),
      ),
    ],
  );
}
