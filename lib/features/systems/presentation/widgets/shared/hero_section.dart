import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.loading,
    required this.onOpenAdmin,
  });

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
      await _controller.forward(from: 0.0);
      await Future.delayed(const Duration(seconds: 2));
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
