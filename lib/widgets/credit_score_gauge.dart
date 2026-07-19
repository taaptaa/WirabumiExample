import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/wirabumi_tokens.dart';

class _ScoreBand {
  final int min;
  final Color color;
  final String label;

  const _ScoreBand(this.min, this.color, this.label);
}

const List<_ScoreBand> _bands = [
  _ScoreBand(80, WbColors.scoreExcellent, 'Excellent'),
  _ScoreBand(60, WbColors.scoreGood, 'Good'),
  _ScoreBand(40, WbColors.scoreFair, 'Fair'),
  _ScoreBand(0, WbColors.scorePoor, 'Poor'),
];

_ScoreBand _bandFor(int score) => _bands.firstWhere((b) => score >= b.min, orElse: () => _bands.last);

/// Port of the design system's `CreditScoreCard` component: an 88px ring
/// gauge (radius 38, stroke 8) plus a "Skor Kredit" label and band name.
class CreditScoreGauge extends StatelessWidget {
  final int score;

  const CreditScoreGauge({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final band = _bandFor(score);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 88,
          height: 88,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(88, 88),
                painter: _RingPainter(pct: score / 100, color: band.color),
              ),
              Text('$score', style: WbText.headline),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Skor Kredit', style: WbText.caption),
            Text(band.label, style: WbText.title.copyWith(color: band.color)),
          ],
        ),
      ],
    );
  }
}

class _RingPainter extends CustomPainter {
  final double pct;
  final Color color;

  const _RingPainter({required this.pct, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    const radius = 38.0;
    const strokeWidth = 8.0;

    final track = Paint()
      ..color = WbColors.slate200
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, track);

    final progress = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * pct, false, progress);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) => oldDelegate.pct != pct || oldDelegate.color != color;
}
