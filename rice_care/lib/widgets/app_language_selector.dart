import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Shared language options supported across RiceCare screens.
enum AppLanguage {
  english('EN', 'English'),
  sinhala('සිං', 'සිංහල'),
  tamil('த', 'தமிழ்');

  final String shortLabel;
  final String displayName;

  const AppLanguage(this.shortLabel, this.displayName);
}

/// Compact rounded segmented language selector (`EN | සිං | த` or full names).
class AppLanguageSelector extends StatelessWidget {
  final AppLanguage selectedLanguage;
  final ValueChanged<AppLanguage> onSelected;
  final bool useFullLabels;

  const AppLanguageSelector({
    super.key,
    required this.selectedLanguage,
    required this.onSelected,
    this.useFullLabels = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.borderGreen),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: AppLanguage.values.map((language) {
          final isSelected = language == selectedLanguage;
          final label = useFullLabels
              ? (language == AppLanguage.english ? 'EN' : language.displayName)
              : language.shortLabel;
          return GestureDetector(
            key: ValueKey('lang_${language.name}'),
            behavior: HitTestBehavior.opaque,
            onTap: () => onSelected(language),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: EdgeInsets.symmetric(
                horizontal: useFullLabels ? 9 : 10,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF0A6620)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: useFullLabels ? 11.5 : 12,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.white : AppTheme.darkGreen,
                  height: 1.2,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
