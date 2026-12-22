import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/journal_provider.dart';
import '../screens/journal_screen.dart';
import '../theme/app_theme.dart';
import 'fade_page_route.dart';

/// Opens the journal from the left of a tab's header.
class JournalButton extends StatelessWidget {
  final bool hr;

  const JournalButton({super.key, required this.hr});

  Future<void> _open(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final journal = context.read<JournalProvider>();
    final route = FadePageRoute<void>(builder: (_) => const JournalScreen());
    Navigator.push(context, route);
    // Lock on the way out, once the page has faded off the screen.
    await route.completed;
    await journal.lock();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: hr ? 'Dnevnik' : 'Journal',
      icon: Icon(Icons.edit_note, size: 28, color: context.colors.muted),
      onPressed: () => _open(context),
    );
  }
}
