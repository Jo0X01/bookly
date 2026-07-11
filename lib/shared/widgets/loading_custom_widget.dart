import 'package:flutter/material.dart';

class LoadingCustomWidget extends StatefulWidget {
  const LoadingCustomWidget({
    super.key,
    this.size = 64.0,
  });

  final double size;

  @override
  State<LoadingCustomWidget> createState() => _LoadingCustomWidgetState();
}

class _LoadingCustomWidgetState extends State<LoadingCustomWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.primary;

    return Center(
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _BookPagePainter(
                progress: _controller.value,
                color: color,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BookPagePainter extends CustomPainter {
  _BookPagePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final spineX = center.dx;
    final bookHeight = size.height * 0.62;
    final bookWidth = size.width * 0.42;
    final top = center.dy - bookHeight / 2;
    final bottom = center.dy + bookHeight / 2;

    final coverPaint = Paint()
      ..color = color.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;

    final spinePaint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    // Left and right closed covers
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(spineX - bookWidth, top, spineX, bottom),
        topLeft: const Radius.circular(4),
        bottomLeft: const Radius.circular(4),
      ),
      coverPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(spineX, top, spineX + bookWidth, bottom),
        topRight: const Radius.circular(4),
        bottomRight: const Radius.circular(4),
      ),
      coverPaint,
    );

    // Spine
    canvas.drawLine(Offset(spineX, top), Offset(spineX, bottom), spinePaint);

    // Animated flipping page: swings from right side to left side
    final t = progress; // 0 -> 1
    final flip = (t * 2).clamp(0.0, 1.0); // page flip phase 0-1
    final pause = t > 0.5; // small pause on second half for realism

    final pageProgress = pause ? 1.0 - ((t - 0.5) * 2) : flip;
    final scaleX = (1 - pageProgress * 2).abs(); // shrinks to 0 then grows
    final flippingLeft = pageProgress > 0.5;

    final pagePaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final pageTop = top + size.height * 0.06;
    final pageBottom = bottom - size.height * 0.06;
    final pageHeight = pageBottom - pageTop;

    canvas.save();
    canvas.translate(spineX, 0);
    canvas.scale(flippingLeft ? -scaleX : scaleX, 1.0);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(0, pageTop, bookWidth * 0.92, pageTop + pageHeight),
        topRight: const Radius.circular(3),
        bottomRight: const Radius.circular(3),
      ),
      pagePaint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BookPagePainter oldDelegate) =>
      oldDelegate.progress != progress;
}