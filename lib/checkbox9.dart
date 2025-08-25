import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MoonSunCheckbox extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const MoonSunCheckbox({
    super.key,
    this.initialValue = false,
    this.onChanged,
  });

  @override
  State<MoonSunCheckbox> createState() => _MoonSunCheckboxState();
}

class _MoonSunCheckboxState extends State<MoonSunCheckbox>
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
                final moonOpacity = 1.0 - _controller.value;
                final sunOpacity = _controller.value;
                final moonTransform = Matrix4.identity()
                  ..rotateZ(-6.2832 * (1 - _controller.value))
                  ..scale(1.0 - 0.2 * _controller.value);
                final sunTransform = Matrix4.identity()
                  ..rotateZ(0.436 * _controller.value)
                  ..scale(1.0 + 0.2 * _controller.value);
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Opacity(
                      opacity: moonOpacity,
                      child: Transform(
                        alignment: Alignment.center,
                        transform: moonTransform,
                        child: SvgPicture.string(
                          _moonSvg,
                          width: 30,
                          height: 30,
                          colorFilter: const ColorFilter.mode(Color(0xFFA5A5B0), BlendMode.srcIn),
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: sunOpacity,
                      child: Transform(
                        alignment: Alignment.center,
                        transform: sunTransform,
                        child: SvgPicture.string(
                          _sunSvg,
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

const String _moonSvg = '''
<svg viewBox="0 0 384 512" xmlns="http://www.w3.org/2000/svg">
  <path d="M223.5 32C100 32 0 132.3 0 256S100 480 223.5 480c60.6 0 115.5-24.2 155.8-63.4c5-4.9 6.3-12.5 3.1-18.7s-10.1-9.7-17-8.5c-9.8 1.7-19.8 2.6-30.1 2.6c-96.9 0-175.5-78.8-175.5-176c0-65.8 36-123.1 89.3-153.3c6.1-3.5 9.2-10.5 7.7-17.3s-7.3-11.9-14.3-12.5c-6.3-.5-12.6-.8-19-.8z"/>
</svg>
''';

const String _sunSvg = '''
<svg viewBox="0 0 512 512" xmlns="http://www.w3.org/2000/svg">
  <path d="M361.5 1.2c5 2.1 8.6 6.6 9.6 11.9L391 121l107.9 19.8c5.3 1 9.8 4.6 11.9 9.6s1.5 10.7-1.6 15.2L446.9 256l62.3 90.3c3.1 4.5 3.7 10.2 1.6 15.2s-6.6 8.6-11.9 9.6L391 391 371.1 498.9c-1 5.3-4.6 9.8-9.6 11.9s-10.7 1.5-15.2-1.6L256 446.9l-90.3 62.3c-4.5 3.1-10.2 3.7-15.2 1.6s-8.6-6.6-9.6-11.9L121 391 13.1 371.1c-5.3-1-9.8-4.6-11.9-9.6s-1.5-10.7 1.6-15.2L65.1 256 2.8 165.7c-3.1-4.5-3.7-10.2-1.6-15.2s6.6-8.6 11.9-9.6L121 121 140.9 13.1c1-5.3 4.6-9.8 9.6-11.9s10.7-1.5 15.2 1.6L256 65.1 346.3 2.8c4.5-3.1 10.2-3.7 15.2-1.6zM160 256a96 96 0 1 1 192 0 96 96 0 1 1 -192 0zm224 0a128 128 0 1 0 -256 0 128 128 0 1 0 256 0z"/>
</svg>
''';