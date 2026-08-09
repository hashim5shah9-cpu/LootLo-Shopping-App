import 'dart:math' as math;
import 'package:flutter/material.dart';

enum CharacterState { idle, pullingIn, holding, pullingOut, exiting }

class AnimatedCharacter extends StatefulWidget {
  final CharacterState state;
  final double armExtend;

  const AnimatedCharacter({
    super.key,
    this.state = CharacterState.idle,
    this.armExtend = 0.0,
  });

  @override
  State<AnimatedCharacter> createState() => _AnimatedCharacterState();
}

class _AnimatedCharacterState extends State<AnimatedCharacter>
    with TickerProviderStateMixin {
  late AnimationController _breathController;
  late AnimationController _blinkController;

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();

    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _scheduleBlink();
  }

  void _scheduleBlink() {
    Future.delayed(
      Duration(milliseconds: 2500 + math.Random().nextInt(2500)),
      () {
        if (!mounted) return;
        _blinkController.forward(from: 0.0).then((_) {
          if (mounted) {
            _blinkController.reverse().then((_) {
              if (mounted) _scheduleBlink();
            });
          }
        });
      },
    );
  }

  @override
  void dispose() {
    _breathController.dispose();
    _blinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: Listenable.merge([_breathController, _blinkController]),
      builder: (context, _) {
        return CustomPaint(
          size: const Size(100, 160),
          painter: _CharacterPainter(
            breathValue: _breathController.value,
            blinkValue: _blinkController.value,
            armExtend: widget.armExtend,
            state: widget.state,
            isDark: isDark,
          ),
        );
      },
    );
  }
}

class _CharacterPainter extends CustomPainter {
  final double breathValue;
  final double blinkValue;
  final double armExtend;
  final CharacterState state;
  final bool isDark;

  _CharacterPainter({
    required this.breathValue,
    required this.blinkValue,
    required this.armExtend,
    required this.state,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final breathOffset = math.sin(breathValue * 2 * math.pi) * 2;

    // Colors
    final bodyGradient = isDark
        ? [const Color(0xFF7C6FFF), const Color(0xFF9B8AFF)]
        : [const Color(0xFF6C63FF), const Color(0xFF8B83FF)];

    final skinBase = isDark
        ? const Color(0xFFFFD4A8)
        : const Color(0xFFFFDAB9);
    final skinShadow = isDark
        ? const Color(0xFFE8B88A)
        : const Color(0xFFE8C49A);

    final hairColor = isDark
        ? const Color(0xFF2D2D45)
        : const Color(0xFF3D3D55);

    final shoeColor = isDark
        ? const Color(0xFF2A2A42)
        : const Color(0xFF3A3D55);

    final groundShadow = isDark
        ? Colors.black.withValues(alpha: 0.3)
        : Colors.black.withValues(alpha: 0.1);

    // === GROUND SHADOW ===
    final shadowPaint = Paint()..color = groundShadow;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, size.height - 8),
        width: 50 + armExtend * 10,
        height: 8,
      ),
      shadowPaint,
    );

    // === LEGS ===
    final legY = 115.0 + breathOffset;
    final legPaint = Paint()
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    // Left leg
    legPaint.color = const Color(0xFF4A4A65);
    canvas.drawLine(
      Offset(cx - 8, legY),
      Offset(cx - 10, legY + 22),
      legPaint,
    );

    // Right leg
    canvas.drawLine(
      Offset(cx + 8, legY),
      Offset(cx + 10, legY + 22),
      legPaint,
    );

    // === SHOES ===
    final shoePaint = Paint()..color = shoeColor;
    final shoeRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx - 10, legY + 28), width: 14, height: 8),
      const Radius.circular(4),
    );
    canvas.drawRRect(shoeRRect, shoePaint);
    final shoeRRect2 = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx + 10, legY + 28), width: 14, height: 8),
      const Radius.circular(4),
    );
    canvas.drawRRect(shoeRRect2, shoePaint);

    // === BODY ===
    final bodyTop = 50.0 + breathOffset;
    final bodyHeight = 68.0;
    final bodyWidth = 36.0;

    final bodyPaint = Paint()..shader = LinearGradient(
      colors: bodyGradient,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(Rect.fromLTWH(cx - bodyWidth / 2, bodyTop, bodyWidth, bodyHeight));

    final bodyRRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - bodyWidth / 2, bodyTop, bodyWidth, bodyHeight),
      const Radius.circular(18),
    );
    canvas.drawRRect(bodyRRect, bodyPaint);

    // Body highlight
    final bodyHighlight = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final highlightRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - bodyWidth / 2 + 5, bodyTop + 5, bodyWidth - 10, bodyHeight * 0.4),
      const Radius.circular(12),
    );
    canvas.drawRRect(highlightRect, bodyHighlight);

    // Body shadow edge
    final bodyShadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final shadowRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - bodyWidth / 2 + 2, bodyTop + bodyHeight - 15, bodyWidth - 4, 12),
      const Radius.circular(8),
    );
    canvas.drawRRect(shadowRect, bodyShadow);

    // === ARMS ===
    final armPaint = Paint()
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    // Left arm
    final leftArmStart = Offset(cx - bodyWidth / 2 - 2, bodyTop + 14);
    final leftArmEnd = Offset(
      cx - bodyWidth / 2 - 22 - armExtend * 14,
      bodyTop + 22 + armExtend * 6,
    );
    armPaint.shader = LinearGradient(
      colors: bodyGradient,
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ).createShader(Rect.fromPoints(leftArmStart, leftArmEnd));
    canvas.drawLine(leftArmStart, leftArmEnd, armPaint);

    // Left hand
    final handPaint = Paint()..shader = LinearGradient(
      colors: [skinBase, skinShadow],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(Rect.fromCircle(center: leftArmEnd, radius: 6));
    canvas.drawCircle(leftArmEnd, 6, handPaint);

    // Right arm
    final rightArmStart = Offset(cx + bodyWidth / 2 + 2, bodyTop + 14);
    final rightArmEnd = Offset(
      cx + bodyWidth / 2 + 22 + armExtend * 24,
      bodyTop + 22 - armExtend * 10,
    );
    armPaint.shader = LinearGradient(
      colors: bodyGradient,
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ).createShader(Rect.fromPoints(rightArmStart, rightArmEnd));
    canvas.drawLine(rightArmStart, rightArmEnd, armPaint);

    // Right hand
    canvas.drawCircle(rightArmEnd, 6, handPaint);

    // === HEAD ===
    final headRadius = 22.0;
    final headCenter = Offset(cx, bodyTop - headRadius + 6 + breathOffset);

    // Head shadow
    final headShadowPaint = Paint()..color = skinShadow;
    canvas.drawCircle(
      Offset(headCenter.dx + 1, headCenter.dy + 2),
      headRadius,
      headShadowPaint,
    );

    // Head base
    final headPaint = Paint()..shader = RadialGradient(
      colors: [skinBase, skinShadow],
      center: const Alignment(-0.3, -0.3),
      radius: 1.2,
    ).createShader(Rect.fromCircle(center: headCenter, radius: headRadius));
    canvas.drawCircle(headCenter, headRadius, headPaint);

    // Head highlight
    final headHighlight = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(headCenter.dx - 5, headCenter.dy - 6),
        width: 10,
        height: 6,
      ),
      headHighlight,
    );

    // === HAIR ===
    final hairPaint = Paint()..color = hairColor;
    final hairPath = Path()
      ..moveTo(headCenter.dx - headRadius + 2, headCenter.dy - 4)
      ..quadraticBezierTo(
        headCenter.dx - headRadius + 4,
        headCenter.dy - headRadius - 2,
        headCenter.dx,
        headCenter.dy - headRadius - 1,
      )
      ..quadraticBezierTo(
        headCenter.dx + headRadius - 4,
        headCenter.dy - headRadius - 2,
        headCenter.dx + headRadius - 2,
        headCenter.dy - 4,
      )
      ..quadraticBezierTo(
        headCenter.dx + headRadius + 1,
        headCenter.dy - headRadius + 4,
        headCenter.dx + headRadius - 2,
        headCenter.dy - headRadius + 8,
      )
      ..lineTo(headCenter.dx - headRadius + 2, headCenter.dy - 4)
      ..close();
    canvas.drawPath(hairPath, hairPaint);

    // Hair highlight
    final hairHighlight = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(headCenter.dx - 2, headCenter.dy - headRadius + 4), radius: 8),
      -math.pi * 0.8,
      math.pi * 0.5,
      false,
      hairHighlight,
    );

    // === EYES ===
    final eyeY = headCenter.dy + 1;
    final leftEyeX = headCenter.dx - 7;
    final rightEyeX = headCenter.dx + 7;
    final eyeOpenness = 1.0 - blinkValue;

    // Eye whites
    final eyeWhitePaint = Paint()..color = Colors.white;
    canvas.drawOval(
      Rect.fromCenter(center: Offset(leftEyeX, eyeY), width: 7, height: 6 * eyeOpenness),
      eyeWhitePaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(rightEyeX, eyeY), width: 7, height: 6 * eyeOpenness),
      eyeWhitePaint,
    );

    // Pupils
    final pupilPaint = Paint()..color = const Color(0xFF2D2D3F);
    final pupilSize = 3.5 * eyeOpenness;
    canvas.drawCircle(Offset(leftEyeX + 0.5, eyeY + 0.5), pupilSize, pupilPaint);
    canvas.drawCircle(Offset(rightEyeX + 0.5, eyeY + 0.5), pupilSize, pupilPaint);

    // Eye shine
    final shinePaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(leftEyeX + 1, eyeY - 1), 1.2, shinePaint);
    canvas.drawCircle(Offset(rightEyeX + 1, eyeY - 1), 1.2, shinePaint);

    // === EYEBROWS ===
    final browPaint = Paint()
      ..color = hairColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    Path leftBrow;
    Path rightBrow;

    if (state == CharacterState.holding || state == CharacterState.pullingIn) {
      // Determined brows
      leftBrow = Path()
        ..moveTo(leftEyeX - 4, eyeY - 6)
        ..quadraticBezierTo(leftEyeX, eyeY - 8, leftEyeX + 4, eyeY - 6);
      rightBrow = Path()
        ..moveTo(rightEyeX - 4, eyeY - 6)
        ..quadraticBezierTo(rightEyeX, eyeY - 8, rightEyeX + 4, eyeY - 6);
    } else if (state == CharacterState.exiting || state == CharacterState.pullingOut) {
      // Focused brows
      leftBrow = Path()
        ..moveTo(leftEyeX - 4, eyeY - 5)
        ..lineTo(leftEyeX + 4, eyeY - 7);
      rightBrow = Path()
        ..moveTo(rightEyeX - 4, eyeY - 7)
        ..lineTo(rightEyeX + 4, eyeY - 5);
    } else {
      // Relaxed brows
      leftBrow = Path()
        ..moveTo(leftEyeX - 4, eyeY - 6)
        ..quadraticBezierTo(leftEyeX, eyeY - 7, leftEyeX + 4, eyeY - 6);
      rightBrow = Path()
        ..moveTo(rightEyeX - 4, eyeY - 6)
        ..quadraticBezierTo(rightEyeX, eyeY - 7, rightEyeX + 4, eyeY - 6);
    }
    canvas.drawPath(leftBrow, browPaint);
    canvas.drawPath(rightBrow, browPaint);

    // === NOSE ===
    final nosePaint = Paint()
      ..color = skinShadow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(center: Offset(headCenter.dx, headCenter.dy + 5), width: 4, height: 3),
      0,
      math.pi,
      false,
      nosePaint,
    );

    // === MOUTH ===
    final mouthPaint = Paint()
      ..color = const Color(0xFFE88B7A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    Path mouthPath;
    if (state == CharacterState.holding || state == CharacterState.pullingIn) {
      mouthPath = Path()
        ..moveTo(headCenter.dx - 5, headCenter.dy + 10)
        ..quadraticBezierTo(headCenter.dx, headCenter.dy + 15, headCenter.dx + 5, headCenter.dy + 10);
    } else if (state == CharacterState.exiting || state == CharacterState.pullingOut) {
      mouthPath = Path()
        ..moveTo(headCenter.dx - 4, headCenter.dy + 12)
        ..lineTo(headCenter.dx + 4, headCenter.dy + 12);
    } else {
      mouthPath = Path()
        ..moveTo(headCenter.dx - 5, headCenter.dy + 10)
        ..quadraticBezierTo(headCenter.dx, headCenter.dy + 14, headCenter.dx + 5, headCenter.dy + 10);
    }
    canvas.drawPath(mouthPath, mouthPaint);

    // === CHEEKS ===
    final cheekPaint = Paint()
      ..color = const Color(0xFFFF9AA2).withValues(alpha: 0.35)
      ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(center: Offset(headCenter.dx - 13, headCenter.dy + 7), width: 7, height: 4),
      cheekPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(headCenter.dx + 13, headCenter.dy + 7), width: 7, height: 4),
      cheekPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CharacterPainter oldDelegate) {
    return oldDelegate.breathValue != breathValue ||
        oldDelegate.blinkValue != blinkValue ||
        oldDelegate.armExtend != armExtend ||
        oldDelegate.state != state ||
        oldDelegate.isDark != isDark;
  }
}
