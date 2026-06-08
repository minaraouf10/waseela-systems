import 'dart:math' as math;
import 'package:flutter/material.dart';

class AnimatedBackgroundEffects extends StatefulWidget {
  const AnimatedBackgroundEffects({super.key});

  @override
  State<AnimatedBackgroundEffects> createState() => _AnimatedBackgroundEffectsState();
}

class _AnimatedBackgroundEffectsState extends State<AnimatedBackgroundEffects>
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
