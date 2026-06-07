import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_cubit.dart';
import 'package:waseela_systems/features/systems/presentation/cubit/systems_state.dart';
import 'package:waseela_systems/features/systems/presentation/widgets/system_card_tile.dart';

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
              const Positioned.fill(child: _AnimatedBackgroundEffects()),
              SafeArea(
                child: BlocBuilder<SystemsCubit, SystemsState>(
                  builder: (context, state) {
                    return RefreshIndicator(
                      onRefresh: context.read<SystemsCubit>().loadSystems,
                      child: CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            horizontalPadding,
                            24,
                            horizontalPadding,
                            22,
                          ),
                          child: _HeroSection(
                            loading: state.loading,
                            onOpenAdmin: () => context.push('/admin'),
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            horizontalPadding,
                            0,
                            horizontalPadding,
                            18,
                          ),
                          child: const _QuickLaunchSectionHeader(),
                        ),
                      ),
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          0,
                          horizontalPadding,
                          28,
                        ),
                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            final system = state.items[index];
                            return SystemCardTile(
                              system: system,
                              onLaunch: () => _launchSystem(system.url),
                            );
                          }, childCount: state.items.length),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: gridCount,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: cardAspectRatio,
                              ),
                        ),
                      ),
                      if (state.items.isEmpty && !state.loading)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: horizontalPadding,
                            ),
                            child: _EmptyState(
                              onOpenAdmin: () => context.push('/admin'),
                            ),
                          ),
                        ),
                      const SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(16, 10, 16, 26),
                          child: _LandingFooter(),
                        ),
                      ),
                        ],
                      ),
                    );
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

class _AnimatedBackgroundEffects extends StatefulWidget {
  const _AnimatedBackgroundEffects();

  @override
  State<_AnimatedBackgroundEffects> createState() => _AnimatedBackgroundEffectsState();
}

class _AnimatedBackgroundEffectsState extends State<_AnimatedBackgroundEffects>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value * 2 * math.pi;
        return Stack(
          children: [
            Positioned(
              left: -80 + (math.sin(t) * 20),
              top: 90 + (math.cos(t * 0.7) * 22),
              child: _GlowBlob(
                size: 260,
                color: const Color(0xFF5E6DFF).withValues(alpha: 0.42),
              ),
            ),
            Positioned(
              right: -70 + (math.cos(t * 0.8) * 18),
              top: 280 + (math.sin(t * 0.9) * 18),
              child: _GlowBlob(
                size: 210,
                color: const Color(0xFF8F5BFF).withValues(alpha: 0.38),
              ),
            ),
            Positioned(
              left: 20 + (math.sin(t * 0.65) * 18),
              bottom: -90 + (math.cos(t * 0.8) * 24),
              child: _GlowBlob(
                size: 320,
                color: const Color(0xFF0CC0FF).withValues(alpha: 0.30),
              ),
            ),
            Positioned(
              right: 130 + (math.sin(t * 0.55) * 20),
              bottom: 120 + (math.cos(t * 0.6) * 16),
              child: _GlowBlob(
                size: 180,
                color: const Color(0xFF3B8BFF).withValues(alpha: 0.30),
              ),
            ),
            IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withValues(alpha: 0.03),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.04),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.7),
            blurRadius: size * 0.6,
            spreadRadius: size * 0.12,
          ),
        ],
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: 0.08),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.loading, required this.onOpenAdmin});

  final bool loading;
  final VoidCallback onOpenAdmin;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final brandSize = width > 700 ? 54.0 : 42.0;

    return Padding(
      padding: const EdgeInsets.only(top: 50),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/Waseela-Logo.svg',
            height: brandSize,
            semanticsLabel: 'Waseela Logo',
          ),
          const SizedBox(height: 20),
          _AnimatedEnableBadge(width: width),
          const SizedBox(height: 20),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Text(
              'Access all Waseela systems in one unified platform. '
              'Streamline operations, boost productivity, and drive growth with one quick launch.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: const [
              _PillLabel(text: 'Real-time Access', color: Color(0xFFFF9D2D)),
              _PillLabel(text: 'Secure Platform', color: Color(0xFFFFE071)),
              _PillLabel(text: '24/7 Support', color: Color(0xFF5CFFD5)),
            ],
          ),
          const SizedBox(height: 22),
          // OutlinedButton.icon(
          //   onPressed: onOpenAdmin,
          //   icon: const Icon(Icons.add_box_rounded),
          //   label: const Text('Open Mini Dashboard'),
          //   style: OutlinedButton.styleFrom(
          //     foregroundColor: Colors.white,
          //     side: const BorderSide(color: Colors.white70),
          //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          //   ),
          // ),
          if (loading) ...[
            const SizedBox(height: 12),
            const LinearProgressIndicator(
              minHeight: 3,
              color: Colors.white,
              backgroundColor: Colors.white24,
            ),
          ],
        ],
      ),
    );
  }
}

class _AnimatedEnableBadge extends StatefulWidget {
  const _AnimatedEnableBadge({required this.width});

  final double width;

  @override
  State<_AnimatedEnableBadge> createState() => _AnimatedEnableBadgeState();
}

class _AnimatedEnableBadgeState extends State<_AnimatedEnableBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  );

  @override
  void initState() {
    super.initState();
    _runAnimationCycle();
  }

  Future<void> _runAnimationCycle() async {
    while (mounted) {
      // Start animation (0 to 1 over 2 seconds)
      await _controller.forward(from: 0.0);
      // Wait for 2 seconds delay
      await Future.delayed(const Duration(seconds: 2));
      // Reset is handled by 'from: 0.0' in the next iteration's forward call
      // but we ensure it's at start for safety
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final badgeWidth = widget.width > 600 ? 250.0 : 200.0;
    final badgeHeight = widget.width > 500 ? 40.0 : 36.0;
    final circleSize = badgeHeight + 12;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return SizedBox(
          width: badgeWidth,
          height: badgeHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: badgeWidth,
                height: badgeHeight,
                padding: EdgeInsets.symmetric(
                  horizontal: circleSize * 0.45,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Center(
                  child: _AnimatedRevealText(progress: _controller.value),
                ),
              ),
              Positioned(
                left: (badgeWidth - circleSize) * _controller.value,
                top: -(circleSize - badgeHeight) / 2,
                child: Container(
                  width: circleSize,
                  height: circleSize,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF7A00),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AnimatedRevealText extends StatelessWidget {
  const _AnimatedRevealText({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    const text = 'Enabling What Matters';
    const style = TextStyle(
      fontFamily: 'Diodrum',
      fontSize: 16,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
      color: Color(0xFF1835D6),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth <= 0 ? 1.0 : constraints.maxWidth;
        final widthFactor = progress.clamp(0.0, 1.0);
        return Stack(
          children: [
            ClipRect(
              child: Align(
                alignment: Alignment.centerLeft,
                widthFactor: widthFactor,
                child: SizedBox(
                  width: width,
                  child: const Text(text, style: style),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PillLabel extends StatelessWidget {
  const _PillLabel({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: color),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickLaunchSectionHeader extends StatelessWidget {
  const _QuickLaunchSectionHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Quick Launch Systems',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontFamily: 'Diodrum',
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        Container(
          width: 120,
          height: 6,
          decoration: BoxDecoration(
            color: const Color(0xFFF46200),
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Click any system to launch instantly',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.95),
            fontFamily: 'Diodrum',
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onOpenAdmin});

  final VoidCallback onOpenAdmin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text(
            'No systems added yet',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Use the mini dashboard to add your first card.',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.85)),
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: onOpenAdmin,
            child: const Text('Add First System'),
          ),
        ],
      ),
    );
  }
}

class _LandingFooter extends StatelessWidget {
  const _LandingFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(
          color: Colors.white.withValues(alpha: 0.18),
          thickness: 1,
          height: 1,
        ),
        const SizedBox(height: 16),
        Text(
          '© 2026 Waseela. All rights reserved.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.92),
            fontFamily: 'Diodrum',
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0x1AFFFFFF), Color(0x33FFD36B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.bolt_rounded,
                color: Color(0xFFFFD257),
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                'Powered by Digitalization Team',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontFamily: 'Diodrum',
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
