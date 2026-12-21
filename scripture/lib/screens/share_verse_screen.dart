import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../database/models/verse.dart';
import '../theme/app_theme.dart';

/// A preview screen that renders the verse as a clean, shareable image card and
/// lets the reader share or copy it. The card itself is captured to a PNG via a
/// [RepaintBoundary], so what you share is exactly what you see.
class ShareVerseScreen extends StatefulWidget {
  final Verse verse;
  final String language;
  final bool hr;

  const ShareVerseScreen({
    super.key,
    required this.verse,
    required this.language,
    required this.hr,
  });

  @override
  State<ShareVerseScreen> createState() => _ShareVerseScreenState();
}

class _ShareVerseScreenState extends State<ShareVerseScreen> {
  final GlobalKey _cardKey = GlobalKey();
  bool _busy = false;

  String get _verseText => widget.verse.getDisplayText(widget.language);
  String get _reference => widget.verse.getReference(widget.language);
  String get _plainText => '"$_verseText"\n— $_reference';

  Future<void> _shareImage() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      // Make sure the card has painted before we capture it.
      await WidgetsBinding.instance.endOfFrame;
      final boundary =
          _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final bytes = byteData.buffer.asUint8List();

      final dir = await getTemporaryDirectory();
      final file = File(
        '${dir.path}/verse_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(bytes, flush: true);

      await Share.shareXFiles([XFile(file.path)]);
    } catch (_) {
      if (mounted) {
        _toast(widget.hr ? 'Dijeljenje nije uspjelo.' : 'Could not share.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _copyText() async {
    await Clipboard.setData(ClipboardData(text: _plainText));
    if (mounted) {
      _toast(widget.hr ? 'Kopirano.' : 'Copied.');
    }
  }

  void _toast(String message) {
    final theme = Theme.of(context);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          backgroundColor: context.colors.surface,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide(color: context.colors.line, width: 0.5),
          ),
          content: Text(
            message,
            style: theme.textTheme.labelMedium
                ?.copyWith(color: context.colors.ink),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = widget.hr;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: context.colors.line, width: 0.5),
            ),
          ),
          child: AppBar(
            backgroundColor: context.colors.bg,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: context.colors.ink),
              onPressed: () => Navigator.pop(context),
            ),
            centerTitle: true,
            title: Text(
              hr ? 'PODIJELI' : 'SHARE',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 18,
                letterSpacing: 4.0,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: RepaintBoundary(
                    key: _cardKey,
                    child: _ShareCard(
                      verseText: _verseText,
                      reference: _reference,
                      wordmark: 'SCRIPTURE',
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _busy ? null : _copyText,
                      icon: const Icon(Icons.content_copy, size: 16),
                      label: Text(
                        hr ? 'KOPIRAJ' : 'COPY',
                        style: theme.textTheme.labelLarge?.copyWith(
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: context.colors.outline),
                        foregroundColor: context.colors.muted,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _busy ? null : _shareImage,
                      icon: _busy
                          ? SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: context.colors.ink,
                              ),
                            )
                          : const Icon(Icons.ios_share, size: 16),
                      label: Text(
                        hr ? 'PODIJELI' : 'SHARE',
                        style: theme.textTheme.labelLarge?.copyWith(
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.colors.ink,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The visual card that gets captured to an image. Kept opaque (pure black) so
/// the exported PNG has a solid background.
class _ShareCard extends StatelessWidget {
  final String verseText;
  final String reference;
  final String wordmark;

  const _ShareCard({
    required this.verseText,
    required this.reference,
    required this.wordmark,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 320,
      color: context.colors.bg,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 44),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            verseText,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 24, height: 0.5, color: context.colors.outline),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  reference.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    letterSpacing: 2.0,
                  ),
                ),
              ),
              Container(width: 24, height: 0.5, color: context.colors.outline),
            ],
          ),
          const SizedBox(height: 36),
          Text(
            wordmark,
            style: theme.textTheme.labelSmall?.copyWith(
              letterSpacing: 4.0,
              color: context.colors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
