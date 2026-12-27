import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/state/elyra_models.dart';
import 'core/state/elyra_scope.dart';
import 'core/state/elyra_store.dart';
import 'core/theme/elyra_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/splash_screen.dart';
import 'features/owner/owner_shell.dart';
import 'features/staff/staff_shell.dart';

class ElyraPosApp extends StatefulWidget {
  final ElyraStore? store;

  const ElyraPosApp({super.key, this.store});

  @override
  State<ElyraPosApp> createState() => _ElyraPosAppState();
}

class _ElyraPosAppState extends State<ElyraPosApp> {
  late final ElyraStore _store;

  @override
  void initState() {
    super.initState();
    _store = widget.store ?? ElyraStore();
  }

  @override
  void dispose() {
    if (widget.store == null) _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ElyraScope(
      store: _store,
      child: ListenableBuilder(
        listenable: _store,
        builder: (context, _) {
          final home = switch (_store.mode) {
            AppMode.splash => const SplashScreen(),
            AppMode.auth => const LoginScreen(),
            AppMode.owner => const OwnerShell(),
            AppMode.staff => const StaffShell(),
          };
          final isDarkMode =
              _store.mode == AppMode.splash || _store.mode == AppMode.auth;
          return MaterialApp(
            title: 'ElyraPOS',
            debugShowCheckedModeBanner: false,
            theme: buildElyraTheme(_store.plan),
            home: AnnotatedRegion<SystemUiOverlayStyle>(
              value: isDarkMode
                  ? SystemUiOverlayStyle.light
                  : SystemUiOverlayStyle.dark,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                child: KeyedSubtree(
                  key: ValueKey(_store.mode),
                  child: home,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
