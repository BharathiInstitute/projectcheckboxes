import 'package:flutter/material.dart';

class AppleSwitch extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const AppleSwitch({
    super.key,
    this.initialValue = false,
    this.onChanged,
  });

  @override
  State<AppleSwitch> createState() => _AppleSwitchState();
}

class _AppleSwitchState extends State<AppleSwitch> {
  late bool checked;

  @override
  void initState() {
    super.initState();
    checked = widget.initialValue;
  }

  void _toggle(bool value) {
    setState(() {
      checked = value;
    });
    widget.onChanged?.call(checked);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _toggle(!checked),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 50,
        height: 25,
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          gradient: checked
              ? const LinearGradient(
                  colors: [Color(0xFF4cd964), Color(0xFF5de24e)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : const LinearGradient(
                  colors: [Color(0xFFb3b3b3), Color(0xFFe6e6e6)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
              left: checked ? 25 : 1,
              top: 1,
              child: Container(
                width: 23,
                height: 23,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}