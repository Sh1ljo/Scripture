import 'package:flutter/material.dart';

/// The places in the app that the tour can point at.
enum TourSpot {
  tabs,
  verse,
  nextVerse,
  heart,
  share,
  language,
  calendarRow,
  calendarMonth,
  journalButton,
  journalPage,
  planReadings,
  planActions,
  bibleSearch,
  bibleBooks,
  bibleStories,
  storyPictures,
  savedVerses,
  prayerKinds,
  prayerList,
  milestonesButton,
  milestonesArt,
  settingsButton,
  settingsFont,
  settingsNight,
  settingsReminder,
  settingsTour,
}

/// Marks [child] as a place the tour can point at. It changes nothing about
/// how the child looks or behaves.
///
/// Not a GlobalKey on purpose: a page or dialog that is still closing may
/// overlap with a new copy of itself, and duplicate global keys crash.
class TourTarget extends StatefulWidget {
  final TourSpot spot;
  final Widget child;

  const TourTarget({super.key, required this.spot, required this.child});

  static final Map<TourSpot, State<TourTarget>> _mounted = {};

  /// The newest mounted target for [spot], if there is one.
  static BuildContext? contextOf(TourSpot spot) {
    final state = _mounted[spot];
    return state != null && state.mounted ? state.context : null;
  }

  /// Where [spot] is on the screen, or null if it is not laid out.
  static Rect? rectOf(TourSpot spot) {
    final box = contextOf(spot)?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    if (box.size.isEmpty) return null;
    final rect = MatrixUtils.transformRect(
        box.getTransformTo(null), Offset.zero & box.size);
    // A tab that is kept but not laid out has no place on the screen.
    return rect.isFinite ? rect : null;
  }

  @override
  State<TourTarget> createState() => _TourTargetState();
}

class _TourTargetState extends State<TourTarget> {
  @override
  void initState() {
    super.initState();
    TourTarget._mounted[widget.spot] = this;
  }

  @override
  void didUpdateWidget(TourTarget old) {
    super.didUpdateWidget(old);
    if (old.spot == widget.spot) return;
    _forget(old.spot);
    TourTarget._mounted[widget.spot] = this;
  }

  void _forget(TourSpot spot) {
    if (identical(TourTarget._mounted[spot], this)) {
      TourTarget._mounted.remove(spot);
    }
  }

  @override
  void dispose() {
    _forget(widget.spot);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
