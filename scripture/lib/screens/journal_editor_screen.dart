import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/journal_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/fade_page_route.dart';
import '../widgets/privacy_cover.dart';
import 'verse_ref_picker_screen.dart';

const _monthsHr = [
  'siječnja', 'veljače', 'ožujka', 'travnja', 'svibnja', 'lipnja', //
  'srpnja', 'kolovoza', 'rujna', 'listopada', 'studenoga', 'prosinca',
];
const _monthsEn = [
  'January', 'February', 'March', 'April', 'May', 'June', //
  'July', 'August', 'September', 'October', 'November', 'December',
];

String journalDate(DateTime date, bool hr) => hr
    ? '${date.day}. ${_monthsHr[date.month - 1]} ${date.year}.'
    : '${_monthsEn[date.month - 1]} ${date.day}, ${date.year}';

String journalTime(DateTime date) =>
    '${date.hour}:${date.minute.toString().padLeft(2, '0')}';

/// Writes a new entry or edits [entry]. There is no save button: the entry is
/// saved when the page is left and when the journal locks.
class JournalEditorScreen extends StatefulWidget {
  final bool hr;
  final JournalEntry? entry;

  const JournalEditorScreen({super.key, required this.hr, this.entry});

  @override
  State<JournalEditorScreen> createState() => _JournalEditorScreenState();
}

class _JournalEditorScreenState extends State<JournalEditorScreen> {
  late final JournalProvider _journal = context.read<JournalProvider>();
  late final _controller = TextEditingController(text: widget.entry?.text);
  late final DateTime _date = widget.entry?.createdAt ?? DateTime.now();
  late JournalEntry? _entry = widget.entry;
  late VerseRef? _ref = widget.entry?.ref;
  Future<void>? _saving;
  bool _leaving = false;

  @override
  void initState() {
    super.initState();
    _journal.beforeLock = _save;
  }

  @override
  void dispose() {
    if (_journal.beforeLock == _save) _journal.beforeLock = null;
    _controller.dispose();
    super.dispose();
  }

  /// Shared by leaving and locking, so a new entry can't be added twice when
  /// both happen at once.
  Future<void> _save() =>
      _saving ??= _write().whenComplete(() => _saving = null);

  Future<void> _write() async {
    final text = _controller.text.trim();
    // An existing entry is never emptied silently; _leave asks about that.
    // Locking never drops its text either, even if a verse would remain.
    final dropsText = text.isEmpty && (_entry?.text.isNotEmpty ?? false);
    if (text.isEmpty && (_ref == null || (dropsText && !_leaving))) return;
    if (text == _entry?.text && _ref == _entry?.ref) return;
    _entry = await _journal.saveEntry(text, ref: _ref, existing: _entry);
  }

  Future<void> _pickRef() async {
    final ref = await Navigator.push(
      context,
      FadePageRoute<VerseRef>(
        builder: (_) => VerseRefPickerScreen(hr: widget.hr),
      ),
    );
    if (ref != null && mounted) setState(() => _ref = ref);
  }

  Future<void> _leave() async {
    if (_leaving) return;
    _leaving = true;
    try {
      if (_controller.text.trim().isEmpty && _ref == null && _entry != null) {
        await _delete();
        return;
      }
      await _save();
      _close();
    } catch (e, st) {
      debugPrint('Saving the journal entry failed: $e\n$st');
      _showError(widget.hr
          ? 'Zapis se nije spremio. Pokušaj ponovno.'
          : 'Could not save the entry. Try again.');
    } finally {
      _leaving = false;
    }
  }

  Future<void> _delete() async {
    final hr = widget.hr;
    final confirmed = await showConfirmDialog(
      context,
      title: hr ? 'IZBRISATI ZAPIS?' : 'DELETE ENTRY?',
      message: hr
          ? 'Zapis će se trajno izbrisati. Ne može se poništiti.'
          : 'The entry will be deleted for good. This cannot be undone.',
      cancel: hr ? 'ODUSTANI' : 'CANCEL',
      confirm: hr ? 'IZBRIŠI' : 'DELETE',
    );
    if (!confirmed || !mounted) return;
    try {
      await _journal.deleteEntry(_entry!);
      _close();
    } catch (e, st) {
      debugPrint('Deleting the journal entry failed: $e\n$st');
      _showError(hr
          ? 'Zapis se nije izbrisao. Pokušaj ponovno.'
          : 'Could not delete the entry. Try again.');
    }
  }

  void _close() {
    // Locking may have closed this page already.
    if (mounted && (ModalRoute.of(context)?.isCurrent ?? false)) {
      Navigator.pop(context);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    final colors = context.colors;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: colors.surface,
        content: Text(message, style: TextStyle(color: colors.danger)),
      ),
    );
  }

  /// The optional Bible passage, kept above the keyboard.
  Widget _buildRefBar(ThemeData theme, AppColors colors, bool hr) {
    final ref = _ref;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.line, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: _pickRef,
                icon: Icon(Icons.menu_book_outlined, color: colors.accent),
                label: Text(
                  ref?.label(hr) ??
                      (hr ? 'Dodaj redak iz Biblije' : 'Add a Bible verse'),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: ref == null ? colors.muted : colors.ink,
                  ),
                ),
              ),
            ),
          ),
          if (ref != null)
            IconButton(
              tooltip: hr ? 'Ukloni redak' : 'Remove verse',
              icon: Icon(Icons.close, color: colors.muted, size: 18),
              onPressed: () => setState(() => _ref = null),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hr = widget.hr;
    final theme = Theme.of(context);
    final colors = context.colors;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leave();
      },
      child: PrivacyCover(
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              tooltip: hr ? 'Spremi i zatvori' : 'Save and close',
              icon: Icon(Icons.arrow_back, color: colors.ink),
              onPressed: _leave,
            ),
            title: Text(
              '${journalDate(_date, hr)}  ${journalTime(_date)}',
              style: theme.textTheme.labelMedium,
            ),
            actions: [
              if (widget.entry != null)
                IconButton(
                  tooltip: hr ? 'Izbriši zapis' : 'Delete entry',
                  icon: Icon(Icons.delete_outline, color: colors.muted),
                  onPressed: _delete,
                ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    autofocus: widget.entry == null,
                    expands: true,
                    maxLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    textCapitalization: TextCapitalization.sentences,
                    // Keep private words out of the keyboard's learned
                    // suggestions.
                    enableIMEPersonalizedLearning: false,
                    cursorColor: colors.accent,
                    style: theme.textTheme.bodyLarge
                        ?.copyWith(fontSize: 20, height: 1.6),
                    decoration: InputDecoration(
                      hintText: hr ? 'Gospodine…' : 'Lord…',
                      hintStyle: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: 20,
                        height: 1.6,
                        fontStyle: FontStyle.italic,
                        color: colors.muted,
                      ),
                      border: InputBorder.none,
                      contentPadding:
                          const EdgeInsets.fromLTRB(28, 12, 28, 28),
                    ),
                  ),
                ),
                _buildRefBar(theme, colors, hr),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
