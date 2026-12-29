import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Standardized circular white back button reused across RiceCare headers.
class AppBackButton extends StatelessWidget {
  final String? tooltip;
  final VoidCallback? onPressed;

  const AppBackButton({super.key, this.tooltip, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final resolvedTooltip =
        tooltip ?? MaterialLocalizations.of(context).backButtonTooltip;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFE1ECE3)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: IconButton(
          padding: EdgeInsets.zero,
          tooltip: resolvedTooltip,
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppTheme.darkGreen,
            size: 22,
          ),
          onPressed: onPressed ?? () => Navigator.maybePop(context),
        ),
      ),
    );
  }
}
