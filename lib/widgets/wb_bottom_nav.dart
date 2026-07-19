import 'package:flutter/material.dart';

import '../data/profile_data.dart';
import '../theme/wirabumi_tokens.dart';

/// Port of the design system's `BottomNavigation` component. Tabs other
/// than the active one aren't implemented yet, so tapping them just
/// surfaces a "coming soon" message instead of navigating.
class WbBottomNav extends StatelessWidget {
  final int active;

  const WbBottomNav({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: WbSpace.bottomNavHeight,
      decoration: const BoxDecoration(color: Colors.white, boxShadow: WbElevation.e2),
      child: Row(
        children: List.generate(bottomNavItems.length, (i) {
          final item = bottomNavItems[i];
          final isActive = i == active;
          final color = isActive ? WbColors.actionPrimary : WbColors.iconInactive;
          return Expanded(
            child: InkWell(
              onTap: () {
                if (isActive) return;
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text('${item['label']} segera hadir')));
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item['icon'] as IconData, size: 24, color: color),
                  const SizedBox(height: 2),
                  Text(
                    item['label'] as String,
                    style: WbText.micro.copyWith(
                      color: color,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
