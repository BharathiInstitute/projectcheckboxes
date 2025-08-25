import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomRadioGroup extends StatefulWidget {
  const CustomRadioGroup({super.key});

  @override
  State<CustomRadioGroup> createState() => _CustomRadioGroupState();
}

class _CustomRadioGroupState extends State<CustomRadioGroup> {
  int selected = 0;

  final List<String> labels = ['color-1', 'color-2', 'color-3'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(labels.length, (i) {
          final isChecked = selected == i;
          return GestureDetector(
            onTap: () {
              setState(() {
                selected = i;
              });
            },
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 40,
                  height: 40,
                  margin: const EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                    color: isChecked ? const Color(0xFFFF4500) : const Color(0xFFB0B0B0),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.33),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Center(
                    child: AnimatedOpacity(
                      opacity: isChecked ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: SvgPicture.string(
                        _checkSvg,
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                ),
                Text(
                  labels[i],
                  style: const TextStyle(
                    color: Color(0xFF333333),
                    fontFamily: 'Arial',
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ),
          );
        }),
      ),
    );
  }
}

const String _checkSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
  <path stroke-linejoin="round" stroke-linecap="round" stroke-width="2" stroke="#ffffff" d="M6 12L10.2426 16.2426L18.727 7.75732"/>
</svg>
''';