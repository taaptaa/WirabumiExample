import 'package:flutter/material.dart';

import '../theme/wirabumi_tokens.dart';

/// Filled pill button (`background:var(--action-primary)`).
class WbPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double height;
  final Color background;

  const WbPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.height = 48,
    this.background = WbColors.actionPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          disabledBackgroundColor: background.withValues(alpha: WbColors.opacityDisabled),
          foregroundColor: Colors.white,
          disabledForegroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(WbRadius.full)),
        ),
        child: Text(label, style: WbText.label.copyWith(color: Colors.white)),
      ),
    );
  }
}

/// Outlined pill button (`border:1px solid var(--slate-200); background:#fff`).
class WbSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double height;
  final Color textColor;
  final Color borderColor;

  const WbSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.height = 48,
    this.textColor = WbColors.textPrimary,
    this.borderColor = WbColors.slate200,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: textColor,
          side: BorderSide(color: borderColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(WbRadius.full)),
        ),
        child: Text(label, style: WbText.label.copyWith(color: textColor)),
      ),
    );
  }
}

/// Chip-style toggle used for the fingerprint/Face ID picker and FAQ category tabs.
class WbChoiceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const WbChoiceChip({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? WbColors.actionPrimary : Colors.white,
          borderRadius: BorderRadius.circular(WbRadius.full),
          border: Border.all(color: selected ? WbColors.actionPrimary : WbColors.slate200),
        ),
        child: Text(
          label,
          style: WbText.caption.copyWith(color: selected ? Colors.white : WbColors.textSecondary),
        ),
      ),
    );
  }
}
