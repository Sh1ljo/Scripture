import 'package:flutter/material.dart';
import '../database/models/verse.dart';
import '../theme/app_theme.dart';

class SavedVerseItem extends StatelessWidget {
  final Verse verse;
  final String language;
  final VoidCallback onDelete;

  const SavedVerseItem({
    super.key,
    required this.verse,
    required this.language,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dismissible(
      key: ValueKey<int>(verse.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24.0),
        color: context.colors.bg,
        child: const Icon(
          Icons.delete_outline,
          color: Colors.redAccent,
          size: 24,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: context.colors.line,
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Verse Text
                  Text(
                    verse.getDisplayText(language),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: 18, // slightly smaller for list items
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  // Reference
                  Text(
                    verse.getReference(language).toUpperCase(),
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16.0),
            // Cross close button
            IconButton(
              icon: Icon(
                Icons.close,
                size: 20,
                color: context.colors.muted,
              ),
              onPressed: onDelete,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              splashRadius: 20,
            ),
          ],
        ),
      ),
    );
  }
}
