// ...existing code...

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Checkbox11Page extends StatefulWidget {
  @override
  State<Checkbox11Page> createState() => _Checkbox11PageState();
}

class _Checkbox11PageState extends State<Checkbox11Page> with SingleTickerProviderStateMixin {
  bool isChecked = false;
  late AnimationController _controller;
  late Animation<double> _scaleFilled;
  late Animation<double> _scaleCelebrate;
  late Animation<double> _opacityCelebrate;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _scaleFilled = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.2), weight: 0.5),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 0.5),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _scaleCelebrate = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.2), weight: 1.0),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _opacityCelebrate = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.8), weight: 0.5),
      TweenSequenceItem(tween: Tween(begin: 0.8, end: 0.0), weight: 0.5),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(bool value) {
    setState(() {
      isChecked = value;
    });
    if (value) {
      _controller.forward(from: 0);
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Checkbox 11')),
      body: Center(
        child: SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outline heart
              AnimatedOpacity(
                opacity: isChecked ? 0.0 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: SvgPicture.string(
                  '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path fill="rgb(255,50,50)" d="M17.5,1.917a6.4,6.4,0,0,0-5.5,3.3,6.4,6.4,0,0,0-5.5-3.3A6.8,6.8,0,0,0,0,8.967c0,4.547,4.786,9.513,8.8,12.88a4.974,4.974,0,0,0,6.4,0C19.214,18.48,24,13.514,24,8.967A6.8,6.8,0,0,0,17.5,1.917Zm-3.585,18.4a2.973,2.973,0,0,1-3.83,0C4.947,16.006,2,11.87,2,8.967a4.8,4.8,0,0,1,4.5-5.05A4.8,4.8,0,0,1,11,8.967a1,1,0,0,0,2,0,4.8,4.8,0,0,1,4.5-5.05A4.8,4.8,0,0,1,22,8.967C22,11.87,19.053,16.006,13.915,20.313Z"></path></svg>''',
                  width: 50,
                  height: 50,
                ),
              ),
              // Filled heart
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: isChecked ? _scaleFilled.value : 0.0,
                    child: Opacity(
                      opacity: isChecked ? 1.0 : 0.0,
                      child: SvgPicture.string(
                        '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path fill="rgb(255,50,50)" d="M17.5,1.917a6.4,6.4,0,0,0-5.5,3.3,6.4,6.4,0,0,0-5.5-3.3A6.8,6.8,0,0,0,0,8.967c0,4.547,4.786,9.513,8.8,12.88a4.974,4.974,0,0,0,6.4,0C19.214,18.48,24,13.514,24,8.967A6.8,6.8,0,0,0,17.5,1.917Z"></path></svg>''',
                        width: 50,
                        height: 50,
                      ),
                    ),
                  );
                },
              ),
              // Celebrate polygons
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: isChecked ? _scaleCelebrate.value : 0.0,
                    child: Opacity(
                      opacity: isChecked ? _opacityCelebrate.value : 0.0,
                      child: CustomPaint(
                        size: const Size(80, 80),
                        painter: _CelebratePainter(),
                      ),
                    ),
                  );
                },
              ),
              // Checkbox input
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _onChanged(!isChecked),
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CelebratePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color.fromARGB(255, 255, 50, 50)
      ..style = PaintingStyle.fill
      ..strokeWidth = 2;
    // Draw polygons similar to SVG
    final polys = [
      [Offset(10, 10), Offset(20, 20)],
      [Offset(10, 50), Offset(20, 50)],
      [Offset(20, 80), Offset(30, 70)],
      [Offset(90, 10), Offset(80, 20)],
      [Offset(90, 50), Offset(80, 50)],
      [Offset(80, 80), Offset(70, 70)],
    ];
    for (var poly in polys) {
      canvas.drawLine(poly[0], poly[1], paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
