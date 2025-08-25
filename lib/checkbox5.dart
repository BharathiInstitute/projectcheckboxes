import 'package:flutter/material.dart';

class FlipToggleSwitch extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;
  final String onText;
  final String offText;

  const FlipToggleSwitch({
    super.key,
    this.initialValue = false,
    this.onChanged,
    this.onText = "Yeah!",
    this.offText = "Nope",
  });

  @override
  State<FlipToggleSwitch> createState() => _FlipToggleSwitchState();
}

class _FlipToggleSwitchState extends State<FlipToggleSwitch>
    with SingleTickerProviderStateMixin {
  late bool checked;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    checked = widget.initialValue;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
      value: checked ? 1.0 : 0.0,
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
    widget.onChanged?.call(checked);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: SizedBox(
        width: 80,
        height: 40,
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final angle = _controller.value * 3.1416;
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY(angle),
                  child: Container(
                    decoration: BoxDecoration(
                      color: checked ? const Color(0xFF7FC6A6) : const Color(0xFFFF3A19),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      checked ? widget.onText : widget.offText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}