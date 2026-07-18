import 'package:flutter/material.dart';

/// Minimal shimmer without a package: a sweeping gradient over grey boxes.
class Shimmer extends StatefulWidget {
  const Shimmer({super.key, required this.child});

  final Widget child;

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer>
    with SingleTickerProviderStateMixin {
  late final _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 1))
        ..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => ShaderMask(
        blendMode: BlendMode.srcATop,
        shaderCallback: (bounds) => LinearGradient(
          colors: const [Color(0xFFE8EAF0), Color(0xFFF5F6FA), Color(0xFFE8EAF0)],
          stops: const [0.3, 0.5, 0.7],
          begin: Alignment(-1 + 2 * _controller.value * 2, 0),
          end: Alignment(1 + 2 * _controller.value * 2, 0),
          tileMode: TileMode.clamp,
        ).createShader(bounds),
        child: child,
      ),
      child: widget.child,
    );
  }
}

/// Grey placeholder block used inside skeleton layouts.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({super.key, this.width, this.height = 12, this.radius = 6});

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFFE8EAF0),
          borderRadius: BorderRadius.circular(radius),
        ),
      );
}

/// Card-shaped skeleton matching [EmployeeCard]'s layout.
class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key});

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const SkeletonBox(width: 48, height: 48, radius: 24),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SkeletonBox(width: 140, height: 14),
                    SizedBox(height: 8),
                    SkeletonBox(width: 90),
                  ],
                ),
              ),
              const SkeletonBox(width: 56, height: 20, radius: 10),
            ],
          ),
        ),
      );
}
