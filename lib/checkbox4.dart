import 'package:flutter/material.dart';

class IOSCheckboxRow extends StatelessWidget {
  const IOSCheckboxRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          IOSCheckbox(
            color: Color(0xFF3b82f6),
            bgColor: Color(0xFFdbeafe),
            borderColor: Color(0xFF93c5fd),
          ),
          SizedBox(width: 20),
          IOSCheckbox(
            color: Color(0xFF10b981),
            bgColor: Color(0xFFd1fae5),
            borderColor: Color(0xFF6ee7b7),
          ),
          SizedBox(width: 20),
          IOSCheckbox(
            color: Color(0xFF8b5cf6),
            bgColor: Color(0xFFede9fe),
            borderColor: Color(0xFFc4b5fd),
          ),
          SizedBox(width: 20),
          IOSCheckbox(
            color: Color(0xFFef4444),
            bgColor: Color(0xFFfee2e2),
            borderColor: Color(0xFFfca5a5),
          ),
        ],
      ),
    );
  }
}

class IOSCheckbox extends StatefulWidget {
  final Color color;
  final Color bgColor;
  final Color borderColor;

  const IOSCheckbox({
    super.key,
    required this.color,
    required this.bgColor,
    required this.borderColor,
  });

  @override
  State<IOSCheckbox> createState() => _IOSCheckboxState();
}

class _IOSCheckboxState extends State<IOSCheckbox>
    with SingleTickerProviderStateMixin {
  bool checked = false;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      checked = !checked;
      if (checked) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: checked
                ? 1.05 - 0.1 * _controller.value
                : 1.0 + 0.05 * _controller.value,
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: checked ? widget.color : widget.borderColor,
                  width: 2,
                ),
                color: checked ? widget.color : Colors.white,
              ),
              child: Center(
                child: AnimatedOpacity(
                  opacity: checked ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CustomPaint(
                      painter: _CheckPainter(widget.bgColor),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CheckPainter extends CustomPainter {
  final Color color;
  _CheckPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(4, 12)
      ..lineTo(10, 18)
      ..lineTo(20, 6);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) => false;
}