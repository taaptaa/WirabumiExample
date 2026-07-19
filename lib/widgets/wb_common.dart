import 'package:flutter/material.dart';

import '../theme/wirabumi_tokens.dart';

/// White surface card: `radius-lg` + `elevation-1`, per the design's default
/// card pattern for hero surfaces (Business Snapshot, Readiness, Credit Score).
class WbCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double radius;

  const WbCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.onTap,
    this.radius = WbRadius.lg,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: WbElevation.e1,
      ),
      child: child,
    );
    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(radius),
      child: InkWell(borderRadius: BorderRadius.circular(radius), onTap: onTap, child: content),
    );
  }
}

/// `<span class="material-symbols-rounded" ...>icon</span><span>Section Label</span>`
/// header used above every section on the profile screen.
class WbSectionLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const WbSectionLabel({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: WbColors.actionPrimary),
          const SizedBox(width: 8),
          Text(label, style: WbText.label),
        ],
      ),
    );
  }
}

/// A single list row (icon + label [+ value] + chevron) used inside Akun /
/// Keamanan / Bantuan list cards.
class WbListRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback onTap;
  final bool showDivider;

  const WbListRow({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: showDivider ? const Border(bottom: BorderSide(color: WbColors.slate100)) : null,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: WbColors.textSecondary),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: WbText.body)),
              if (value != null) ...[
                Text(value!, style: WbText.caption),
                const SizedBox(width: 4),
              ],
              const Icon(Icons.chevron_right, size: 18, color: WbColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

/// A settings row with a trailing switch instead of a chevron.
class WbSwitchRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;
  final bool showDivider;

  const WbSwitchRow({
    super.key,
    required this.icon,
    required this.label,
    required this.trailing,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: showDivider ? const Border(bottom: BorderSide(color: WbColors.slate100)) : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: WbColors.textSecondary),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: WbText.body)),
            trailing,
          ],
        ),
      ),
    );
  }
}

/// Grouped list container: white surface, radius-md, elevation-1, clipped.
class WbListGroup extends StatelessWidget {
  final List<Widget> children;

  const WbListGroup({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(WbRadius.md),
        boxShadow: WbElevation.e1,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

/// Progress bar used for readiness/panduan percentages.
class WbProgressBar extends StatelessWidget {
  final double value; // 0..1
  final Color color;

  const WbProgressBar({super.key, required this.value, this.color = WbColors.actionPrimary});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(WbRadius.full),
      child: Container(
        height: 8,
        color: WbColors.slate200,
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: value.clamp(0, 1),
          child: Container(color: color),
        ),
      ),
    );
  }
}

/// Inline confirm/info surface (`background:var(--slate-50); border-radius:var(--radius-md)`).
class WbInfoPanel extends StatelessWidget {
  final Widget child;
  final Color background;

  const WbInfoPanel({super.key, required this.child, this.background = WbColors.slate50});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(WbRadius.md)),
      child: child,
    );
  }
}

/// Key/value line used across account & legality detail screens.
class WbKeyValueRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const WbKeyValueRow({super.key, required this.label, required this.value, this.valueColor = WbColors.textPrimary});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: WbText.body.copyWith(color: WbColors.textSecondary)),
          Text(value, style: WbText.label.copyWith(color: valueColor)),
        ],
      ),
    );
  }
}
