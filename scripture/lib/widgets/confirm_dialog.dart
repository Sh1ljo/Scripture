import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Asks before something is deleted. Returns true only if it was confirmed.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String cancel,
  required String confirm,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final colors = ctx.colors;
      return AlertDialog(
        backgroundColor: colors.surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: Text(title, style: TextStyle(color: colors.danger)),
        content: Text(
          message,
          style: TextStyle(color: colors.muted, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(cancel, style: TextStyle(color: colors.ink)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(confirm, style: TextStyle(color: colors.danger)),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}
