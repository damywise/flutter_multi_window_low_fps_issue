// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class RotatedWireCube extends StatefulWidget {
  const RotatedWireCube({required this.cubeColor, super.key});

  final Color cubeColor;

  @override
  State<StatefulWidget> createState() => _RotatedWireCubeState();
}

class _RotatedWireCubeState extends State<RotatedWireCube>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  int _digit = 0;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((_) {
      setState(() {
        _digit = (_digit + 1) % 10;
      });
    })..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(200, 200),
      painter: _DigitPainter(
        digit: _digit,
        color: widget.cubeColor,
      ),
    );
  }
}

class _DigitPainter extends CustomPainter {
  final int digit;
  final Color color;

  _DigitPainter({required this.digit, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: digit.toString(),
        style: TextStyle(
          fontSize: size.shortestSide * 0.8,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final offset = Offset(
      (size.width - textPainter.width) / 2,
      (size.height - textPainter.height) / 2,
    );

    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(_DigitPainter oldDelegate) {
    return oldDelegate.digit != digit || oldDelegate.color != color;
  }
}
