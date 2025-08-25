import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PlayPauseCheckbox extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const PlayPauseCheckbox({
    super.key,
    this.initialValue = false,
    this.onChanged,
  });

  @override
  State<PlayPauseCheckbox> createState() => _PlayPauseCheckboxState();
}

class _PlayPauseCheckboxState extends State<PlayPauseCheckbox> with SingleTickerProviderStateMixin {
  late bool checked;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    checked = widget.initialValue;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    if (checked) {
      _controller.value = 1.0;
    }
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
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: checked ? 0.0 : 1.0,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..rotateZ(-3.14 * (1 - _controller.value))
                      ..scale(1 + 0.2 * _controller.value),
                    child: SvgPicture.string(
                      _playSvg,
                      width: 30,
                      height: 30,
                      colorFilter: const ColorFilter.mode(Color(0xFFA5A5B0), BlendMode.srcIn),
                    ),
                  ),
                ),
                Opacity(
                  opacity: checked ? 1.0 : 0.0,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..rotateZ(-0.17 * _controller.value)
                      ..scale(1 + 0.2 * _controller.value),
                    child: SvgPicture.string(
                      _pauseSvg,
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
      ),
    );
  }
}

const String _playSvg = '''
<svg viewBox="0 0 384 512" xmlns="http://www.w3.org/2000/svg">
  <path d="M73 39c-14.8-9.1-33.4-9.4-48.5-.9S0 62.6 0 80V432c0 17.4 9.4 33.4 24.5 41.9s33.7 8.1 48.5-.9L361 297c14.3-8.7 23-24.2 23-41s-8.7-32.2-23-41L73 39z"/>
</svg>
''';

const String _pauseSvg = '''
<svg viewBox="0 0 320 512" xmlns="http://www.w3.org/2000/svg">
  <path d="M48 64C21.5 64 0 85.5 0 112V400c0 26.5 21.5 48 48 48H80c26.5 0 48-21.5 48-48V112c0-26.5-21.5-48-48-48H48zm192 0c-26.5 0-48 21.5-48 48V400c0 26.5 21.5 48 48 48h32c26.5 0 48-21.5 48-48V112c0-26.5-21.5-48-48-48H240z"/>
</svg>
''';