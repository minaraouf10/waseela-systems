import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_state.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/shared/hero_section.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/shared/empty_state.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/shared/landing_footer.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/system_card_tile.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/web/web_quick_launch_header.dart';

class WebLandingPage extends StatelessWidget {
  const WebLandingPage({
    super.key,
    required this.state,
    required this.horizontalPadding,
    required this.gridCount,
    required this.cardAspectRatio,
    required this.onLaunchSystem,
  });

  final SystemsState state;
  final double horizontalPadding;
  final int gridCount;
  final double cardAspectRatio;
  final ValueChanged<String> onLaunchSystem;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(horizontalPadding, 24, horizontalPadding, 22),
            child: HeroSection(
              loading: state.loading,
              onOpenAdmin: () => context.push('/admin'),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(horizontalPadding, 0, horizontalPadding, 18),
            child: WebQuickLaunchHeader(
              onLaunch: onLaunchSystem,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 0, horizontalPadding, 28),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final system = state.filteredItems[index];
                return SystemCardTile(
                  system: system,
                  onLaunch: () => onLaunchSystem(system.url),
                );
              },
              childCount: state.filteredItems.length,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: gridCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: cardAspectRatio,
            ),
          ),
        ),
        if (state.filteredItems.isEmpty && !state.loading)
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: EmptyState(
                onOpenAdmin: () => context.push('/admin'),
              ),
            ),
          ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 10, 16, 26),
            child: LandingFooter(),
          ),
        ),
      ],
    );
  }
}
