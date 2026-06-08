import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_cubit.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_state.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/shared/animated_background_effects.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/mobile/mobile_landing_page.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/web/web_landing_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  Future<void> _launchSystem(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width > 1100 ? 56.0 : (width > 700 ? 24.0 : 16.0);
    final gridCount = width > 760 ? 2 : 1;
    final cardAspectRatio = width > 1000 ? 1.95 : (width > 760 ? 1.7 : 1.45);
    final isMobile = width < 760;

    final landingTheme = Theme.of(context).copyWith(
      textTheme: Theme.of(context).textTheme.apply(fontFamily: 'Diodrum'),
    );

    return Theme(
      data: landingTheme,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0D11B3), Color(0xFF0D11B3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            children: [
              const Positioned.fill(child: AnimatedBackgroundEffects()),
              SafeArea(
                child: BlocBuilder<SystemsCubit, SystemsState>(
                  builder: (context, state) {
                    if (isMobile) {
                      return RefreshIndicator(
                        onRefresh: context.read<SystemsCubit>().loadSystems,
                        child: MobileLandingPage(
                          state: state,
                          horizontalPadding: horizontalPadding,
                          cardAspectRatio: cardAspectRatio,
                          onLaunchSystem: _launchSystem,
                        ),
                      );
                    } else {
                      return RefreshIndicator(
                        onRefresh: context.read<SystemsCubit>().loadSystems,
                        child: WebLandingPage(
                          state: state,
                          horizontalPadding: horizontalPadding,
                          gridCount: gridCount,
                          cardAspectRatio: cardAspectRatio,
                          onLaunchSystem: _launchSystem,
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
