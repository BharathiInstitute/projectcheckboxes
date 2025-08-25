import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LockCheckbox extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const LockCheckbox({
    super.key,
    this.initialValue = false,
    this.onChanged,
  });

  @override
  State<LockCheckbox> createState() => _LockCheckboxState();
}

class _LockCheckboxState extends State<LockCheckbox>
    with SingleTickerProviderStateMixin {
  late bool checked;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    checked = widget.initialValue;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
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
        width: 40,
        height: 40,
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final openOpacity = 1.0 - _controller.value;
                final lockOpacity = _controller.value;
                final openTransform = Matrix4.identity()
                  ..scale(1.0 - 0.2 * _controller.value);
                final lockTransform = Matrix4.identity()
                  ..scale(1.0 + 0.2 * _controller.value);
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Opacity(
                      opacity: openOpacity,
                      child: Transform(
                        alignment: Alignment.center,
                        transform: openTransform,
                        child: SvgPicture.string(
                          _lockOpenSvg,
                          width: 30,
                          height: 30,
                          colorFilter: const ColorFilter.mode(Color(0xFFA5A5B0), BlendMode.srcIn),
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: lockOpacity,
                      child: Transform(
                        alignment: Alignment.center,
                        transform: lockTransform,
                        child: SvgPicture.string(
                          _lockSvg,
                          width: 30,
                          height: 30,
                          colorFilter: const ColorFilter.mode(Color(0xFFA5A5B0), BlendMode.srcIn),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

const String _lockOpenSvg = '''
<svg viewBox="0 0 576 512" xmlns="http://www.w3.org/2000/svg">
  <path d="M352 144c0-44.2 35.8-80 80-80s80 35.8 80 80v48c0 17.7 14.3 32 32 32s32-14.3 32-32V144C576 64.5 511.5 0 432 0S288 64.5 288 144v48H64c-35.3 0-64 28.7-64 64V448c0 35.3 28.7 64 64 64H384c35.3 0 64-28.7 64-64V256c0-35.3-28.7-64-64-64H352V144z"/>
</svg>
''';

const String _lockSvg = '''
<svg viewBox="0 0 448 512" xmlns="http://www.w3.org/2000/svg">
  <path d="M144 144v48H304V144c0-44.2-35.8-80-80-80s-80 35.8-80 80zM80 192V144C80 64.5 144.5 0 224 0s144 64.5 144 144v48h16c35.3 0 64 28.7 64 64V448c0 35.3-28.7 64-64 64H64c-35.3 0-64-28.7-64-64V256c0-35.3 28.7-64 64-64H80z"/>
</svg>
''';