import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StarCheckbox extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const StarCheckbox({
    super.key,
    this.initialValue = false,
    this.onChanged,
  });

  @override
  State<StarCheckbox> createState() => _StarCheckboxState();
}

class _StarCheckboxState extends State<StarCheckbox>
    with SingleTickerProviderStateMixin {
  late bool checked;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    checked = widget.initialValue;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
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
        width: 64,
        height: 64,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outline Star
            AnimatedOpacity(
              opacity: checked ? 0.0 : 1.0,
              duration: const Duration(milliseconds: 300),
              child: SvgPicture.string(
                _starOutlineSvg,
                width: 64,
                height: 64,
                colorFilter: const ColorFilter.mode(Color(0xFFfabe15), BlendMode.srcIn),
              ),
            ),
            // Filled Star
            AnimatedScale(
              scale: checked ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              curve: checked ? Curves.elasticOut : Curves.easeIn,
              child: SvgPicture.string(
                _starFilledSvg,
                width: 64,
                height: 64,
                colorFilter: const ColorFilter.mode(Color(0xFFfabe15), BlendMode.srcIn),
              ),
            ),
            // Celebration Particles
            if (checked)
              ...List.generate(8, (i) {
                final angle = (i * 45.0) * 3.1416 / 180.0;
                final dx = 40 * (i.isEven ? 1 : -1) * (i % 2 == 0 ? 1 : 0);
                final dy = 40 * (i.isOdd ? 1 : -1) * (i % 2 == 1 ? 1 : 0);
                return AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final progress = _controller.value;
                    final offset = Offset(
                      32 + 32 * progress * (i.isEven ? 1 : -1) * (i % 2 == 0 ? 1 : 0),
                      32 + 32 * progress * (i.isOdd ? 1 : -1) * (i % 2 == 1 ? 1 : 0),
                    );
                    return Positioned(
                      left: 32 + 32 * progress * (i.isEven ? 1 : -1) * (i % 2 == 0 ? 1 : 0),
                      top: 32 + 32 * progress * (i.isOdd ? 1 : -1) * (i % 2 == 1 ? 1 : 0),
                      child: Opacity(
                        opacity: 1.0 - progress,
                        child: Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFfabe15),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
          ],
        ),
      ),
    );
  }
}

const String _starOutlineSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <path d="M12 2.5L9.45 8.5L3 9.06L7.725 13.39L6.25 19.82L12 16.5L17.75 19.82L16.275 13.39L21 9.06L14.55 8.5L12 2.5ZM12 4.75L14 9.33L18.7 9.75L15 13.07L16.18 17.75L12 15.16L7.82 17.75L9 13.07L5.3 9.75L10 9.33L12 4.75Z"/>
</svg>
''';

const String _starFilledSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <path d="M12 2.5L9.45 8.5L3 9.06L7.725 13.39L6.25 19.82L12 16.5L17.75 19.82L16.275 13.39L21 9.06L14.55 8.5L12 2.5Z"/>
</svg>
''';