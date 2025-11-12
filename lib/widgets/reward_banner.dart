import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RewardBanner extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const RewardBanner({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Full width banner with icon and text
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
          color: AppTheme.rewardGreen,

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // small icon
            const Padding(
              padding: EdgeInsets.only(right: 8.0),
              child: Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 18),
            ),
            Flexible(
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
