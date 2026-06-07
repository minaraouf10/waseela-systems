import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_cubit.dart';
import 'package:waseela_systems/features/systems/presentation/pages/admin_page.dart';
import 'package:waseela_systems/features/systems/presentation/pages/landing_page.dart';
import 'package:waseela_systems/injection.dart';

class WaseelaApp extends StatelessWidget {
  const WaseelaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const LandingPage()),
        GoRoute(path: '/admin', builder: (context, state) => const AdminPage()),
      ],
    );

    return BlocProvider(
      create: (_) => getIt<SystemsCubit>()..loadSystems(),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Waseela Systems',
        theme: ThemeData(
          fontFamily: 'Diodrum',
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2048FF)),
          useMaterial3: true,
        ),
        routerConfig: router,
      ),
    );
  }
}
