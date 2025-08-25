import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FlipCheckbox extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const FlipCheckbox({
    super.key,
    this.initialValue = false,
    this.onChanged,
  });

  @override
  State<FlipCheckbox> createState() => _FlipCheckboxState();
}

class _FlipCheckboxState extends State<FlipCheckbox>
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
        width: 60,
        height: 60,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final angle = _controller.value * 3.1416;
            return Stack(
              children: [
                Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY(angle),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: checked
                          ? const LinearGradient(
                              colors: [Color(0xFF36b54a), Color(0xFF00c1d4)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : const LinearGradient(
                              colors: [Color(0xFFFF6347), Color(0xFFF76C6C)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: checked
                          ? SvgPicture.string(
                              _backSvg,
                              width: 32,
                              height: 32,
                            )
                          : SvgPicture.string(
                              _frontSvg,
                              width: 32,
                              height: 32,
                            ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

const String _frontSvg = '''
<svg fill="white" height="32" width="32" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
  <path d="M19 13H12V19H11V13H5V12H11V6H12V12H19V13Z" stroke="white" stroke-width="2" fill="transparent"/>
</svg>
''';

const String _backSvg = '''
<svg fill="white" height="32" width="32" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
  <path d="M9 19l-7-7 1.41-1.41L9 16.17l11.29-11.3L22 6l-13 13z" stroke="white" stroke-width="2" fill="transparent"/>
</svg>
''';