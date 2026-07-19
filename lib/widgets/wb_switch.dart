import 'package:flutter/material.dart';

import '../theme/wirabumi_tokens.dart';

/// Pill switch matching the mockup's `switchTrack`/`switchKnob` styles
/// (40x24 track, 20px knob, 150ms slide).
class WbSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const WbSwitch({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 40,
        height: 24,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: value ? WbColors.actionPrimary : WbColors.slate300,
          borderRadius: BorderRadius.circular(WbRadius.full),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}
