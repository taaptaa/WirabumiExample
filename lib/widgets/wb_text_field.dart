import 'package:flutter/material.dart';

import '../theme/wirabumi_tokens.dart';

/// Labeled input matching the mockup's `inputStyle`
/// (1px slate-200 border, radius-md, 12/14 padding).
class WbLabeledField extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const WbLabeledField({super.key, required this.label, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: WbText.label),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          style: WbText.body,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WbRadius.md),
              borderSide: const BorderSide(color: WbColors.slate200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WbRadius.md),
              borderSide: const BorderSide(color: WbColors.slate200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WbRadius.md),
              borderSide: const BorderSide(color: WbColors.actionPrimary),
            ),
          ),
        ),
      ],
    );
  }
}
