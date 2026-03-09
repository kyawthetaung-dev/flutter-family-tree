import 'package:flutter/material.dart';

/// Custom circular FAB menu widget that provides similar functionality
/// to the fab_circular_menu package but is compatible with modern Flutter
class CustomFabCircularMenu extends StatefulWidget {
  const CustomFabCircularMenu({
    super.key,
    required this.children,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.linear,
    this.ringColor,
    required this.ringDiameter,
    required this.ringWidth,
  });

  /// List of widgets to display in the ring menu
  final List<Widget> children;

  /// Duration of the open/close animation
  final Duration animationDuration;

  /// Curve for the animation
  final Curve animationCurve;

  /// Color of the ring background
  final Color? ringColor;

  /// Diameter of the ring
  final double ringDiameter;

  /// Width of the ring
  final double ringWidth;

  @override
  State<CustomFabCircularMenu> createState() => CustomFabCircularMenuState();
}

class CustomFabCircularMenuState extends State<CustomFabCircularMenu>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void open() {
    _animationController.forward();
    setState(() {
      _isOpen = true;
    });
  }

  void close() {
    _animationController.reverse();
    setState(() {
      _isOpen = false;
    });
  }

  void toggle() {
    if (_isOpen) {
      close();
    } else {
      open();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ringColor =
        widget.ringColor ?? theme.colorScheme.primary.withValues(alpha: 0.35);
    final ringRadius = widget.ringDiameter / 2;
    final childCount = widget.children.length;

    return SizedBox(
      width: widget.ringDiameter + widget.ringWidth,
      height: widget.ringDiameter + widget.ringWidth,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ring background
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return CustomPaint(
                size: Size(
                  widget.ringDiameter + widget.ringWidth,
                  widget.ringDiameter + widget.ringWidth,
                ),
                painter: _RingPainter(
                  color: ringColor,
                  strokeWidth: widget.ringWidth,
                  progress: _animationController.value,
                ),
              );
            },
          ),
          // Menu items
          ...List.generate(childCount, (index) {
            return AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                final distance = ringRadius * _animationController.value;
                final x = distance *
                    (index == 0 ? -1 : (index == childCount - 1 ? 1 : 0)) *
                    (childCount > 2 ? 0.7 : 1.0);
                final y = distance *
                    (index == 0 || index == childCount - 1 ? 0 : -0.8);

                return Transform.translate(
                  offset: Offset(x, y),
                  child: Transform.scale(
                    scale: 0.5 + (_animationController.value * 0.5),
                    child: Opacity(
                      opacity: _animationController.value,
                      child: widget.children[index],
                    ),
                  ),
                );
              },
            );
          }),
          // Main FAB button
          FloatingActionButton(
            onPressed: toggle,
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _animationController.value * 3.14159 / 4,
                  child: Icon(
                    _isOpen ? Icons.close : Icons.menu,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double progress;

  _RingPainter({
    required this.color,
    required this.strokeWidth,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Draw semi-circle arc (180 degrees from left to right)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      0, // Start from right (0 radians)
      3.14159 * progress, // Draw arc based on animation progress
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
