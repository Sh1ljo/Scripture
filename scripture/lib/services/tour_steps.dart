import '../widgets/tour_target.dart';
import 'prayers_data.dart' show L10nText;

/// What the reader does to get past a step.
enum TourAction {
  /// Reads the card and presses its button.
  read,

  /// Taps the lit place, which switches to [TourStep.opensTab].
  openTab,

  /// Taps the lit place, which opens a page or dialog over the tabs.
  openPage,

  /// May tap the lit place to try it, or press the button instead.
  tryIt,
}

/// One stop of the tour.
class TourStep {
  /// The part of the app, shown small above the title.
  final L10nText chapter;
  final L10nText title;
  final L10nText body;

  /// What to light up. Several spots are lit as one area; none puts the card in
  /// the middle of the screen.
  final List<TourSpot> spots;
  final TourAction action;

  /// The tab that [TourAction.openTab] leads to.
  final int? opensTab;

  /// The step explains a page or dialog that lies over the tabs. It closes when
  /// the next step is about the tabs again.
  final bool onPage;

  const TourStep({
    required this.chapter,
    required this.title,
    required this.body,
    this.spots = const [],
    this.action = TourAction.read,
    this.opensTab,
    this.onPage = false,
  });
}

/// The tabs, in the order of the bottom bar.
abstract final class AppTab {
  static const today = 0;
  static const verse = 1;
  static const bible = 2;
  static const saved = 3;
  static const prayers = 4;
  static const count = 5;
}

const _start = L10nText('VODIČ', 'TOUR');
const _verse = L10nText('STIH', 'VERSE');
const _calendar = L10nText('KALENDAR', 'CALENDAR');
const _journal = L10nText('DNEVNIK', 'JOURNAL');
const _today = L10nText('DANAS', 'TODAY');
const _bible = L10nText('BIBLIJA', 'BIBLE');
const _saved = L10nText('SPREMLJENO', 'SAVED');
const _prayers = L10nText('MOLITVE', 'PRAYERS');
const _settings = L10nText('POSTAVKE', 'SETTINGS');

/// The whole tour. It starts on the Verse tab and ends there.
const tourSteps = <TourStep>[
  TourStep(
    chapter: _start,
    title: L10nText('Prošećimo aplikacijom', 'Let’s take a walk'),
    body: L10nText(
      'Proći ćemo zajedno kroz svaki dio. Kad nešto zasvijetli, dodirni to i krećemo dalje.',
      'We’ll go through every part together. When something lights up, tap it and we move on.',
    ),
  ),

  // Verse
  TourStep(
    chapter: _verse,
    title: L10nText('Stih dana', 'Verse of the day'),
    body: L10nText(
      'Svaki te dan ovdje dočeka novi stih. Pročitaj ga polako i ponesi jednu misao sa sobom u dan.',
      'A new verse greets you here every day. Read it slowly and carry one thought with you.',
    ),
    spots: [TourSpot.verse],
  ),
  TourStep(
    chapter: _verse,
    title: L10nText('Još jedan stih', 'Another verse'),
    body: L10nText(
      'Strelica donosi sljedeći stih iz pažljivo odabrane zbirke. Isprobaj je.',
      'The arrow brings the next verse from a hand-picked collection. Try it.',
    ),
    spots: [TourSpot.nextVerse],
    action: TourAction.tryIt,
  ),
  TourStep(
    chapter: _verse,
    title: L10nText('Sačuvaj što te dotakne', 'Keep what speaks to you'),
    body: L10nText(
      'Dodirom na srce spremaš stih. Čekat će te na kartici Spremljeno.',
      'Tap the heart to save a verse. It will be waiting on the Saved tab.',
    ),
    spots: [TourSpot.heart],
    action: TourAction.tryIt,
  ),
  TourStep(
    chapter: _verse,
    title: L10nText('Podijeli s nekim', 'Share it with someone'),
    body: L10nText(
      'Ovdje stih postaje lijepa slika koju možeš poslati prijateljima, ili tekst koji možeš kopirati.',
      'This turns the verse into a picture you can send to friends, or text you can copy.',
    ),
    spots: [TourSpot.share],
  ),
  TourStep(
    chapter: _verse,
    title: L10nText('Dva jezika', 'Two languages'),
    body: L10nText(
      'Jednim dodirom cijela aplikacija prelazi s hrvatskog na engleski i natrag.',
      'One tap switches the whole app between Croatian and English.',
    ),
    spots: [TourSpot.language],
  ),

  // Calendar
  TourStep(
    chapter: _calendar,
    title: L10nText('Što danas slavimo?', 'What is today?'),
    body: L10nText(
      'Ovaj redak pokazuje današnji blagdan ili imendan. Dodirni ga da otvoriš kalendar.',
      'This line shows today’s feast or name day. Tap it to open the calendar.',
    ),
    spots: [TourSpot.calendarRow],
    action: TourAction.openPage,
  ),
  TourStep(
    chapter: _calendar,
    title: L10nText('Crkvena godina', 'The Church year'),
    body: L10nText(
      'Strelicama mijenjaš mjesec, a dodirom na dan vidiš njegove blagdane i imendane.',
      'Use the arrows to change the month, and tap a day to see its feasts and name days.',
    ),
    spots: [TourSpot.calendarMonth],
    onPage: true,
  ),

  // Journal
  TourStep(
    chapter: _journal,
    title: L10nText('Tvoj osobni dnevnik', 'Your private journal'),
    body: L10nText(
      'Mjesto za molitve, zahvale i misli koje su samo tvoje. Dodirni olovku.',
      'A place for prayers, thanks and thoughts that are yours alone. Tap the pen.',
    ),
    spots: [TourSpot.journalButton],
    action: TourAction.openPage,
  ),
  TourStep(
    chapter: _journal,
    title: L10nText('Zaključan samo za tebe', 'Locked, just for you'),
    body: L10nText(
      'Dnevnik čuva lozinka od šest znamenki. Kad je prvi put odabereš, dobit ćeš i kod za oporavak. Zapiši ga, jer bez lozinke i koda zapise nitko ne može vratiti.',
      'A six-digit password protects the journal. When you first choose it, you also get a recovery code. Write it down: without the password and the code, nobody can restore your entries.',
    ),
    spots: [TourSpot.journalPage],
    onPage: true,
  ),

  // Today
  TourStep(
    chapter: _today,
    title: L10nText('Biblija u godinu dana', 'The Bible in a year'),
    body: L10nText(
      'Dodirni karticu Danas i pogledaj plan čitanja.',
      'Tap the Today tab to see the reading plan.',
    ),
    spots: [TourSpot.tabs],
    action: TourAction.openTab,
    opensTab: AppTab.today,
  ),
  TourStep(
    chapter: _today,
    title: L10nText('Tri čitanja dnevno', 'Three readings a day'),
    body: L10nText(
      'Stari zavjet, Novi zavjet i psalam. Otvori čitanje, a na kraju ga označi kao pročitano. Kad završiš sva tri, dan je gotov.',
      'Old Testament, New Testament and a psalm. Open a reading and mark it as read at the end. Finish all three and the day is done.',
    ),
    spots: [TourSpot.planReadings],
  ),
  TourStep(
    chapter: _today,
    title: L10nText('Kreni kad poželiš', 'Begin when you’re ready'),
    body: L10nText(
      'Plan počinje tek kad ga pokreneš. Tada ovdje pratiš napredak i niz dana, a tu su i Povijest te Fokus način, koji utišava podsjetnik. Ako preskočiš dan, samo nastaviš gdje je plan ostao.',
      'The plan begins only when you start it. Then you can follow your progress and streak here, along with History and Focus mode, which silences the reminder. A missed day is fine: pick up where you left off.',
    ),
    spots: [TourSpot.planActions],
  ),

  // Bible
  TourStep(
    chapter: _bible,
    title: L10nText('Cijelo Sveto pismo', 'The whole Bible'),
    body: L10nText(
      'Sve knjige su tu, i bez interneta. Dodirni karticu Biblija.',
      'Every book is here, even offline. Tap the Bible tab.',
    ),
    spots: [TourSpot.tabs],
    action: TourAction.openTab,
    opensTab: AppTab.bible,
  ),
  TourStep(
    chapter: _bible,
    title: L10nText('Pronađi redak', 'Find a verse'),
    body: L10nText(
      'Upiši ime knjige ili riječ koje se sjećaš, na primjer „svjetlost”, i pretraži cijelu Bibliju.',
      'Type the name of a book or a word you remember, such as “light”, and search the whole Bible.',
    ),
    spots: [TourSpot.bibleSearch],
  ),
  TourStep(
    chapter: _bible,
    title: L10nText('Knjiga, pa poglavlje', 'Book, then chapter'),
    body: L10nText(
      'Dodirni knjigu, odaberi poglavlje i čitaj. Dok čitaš, dodir na redak sprema ga među omiljene.',
      'Tap a book, pick a chapter and read. While reading, tap a verse to save it.',
    ),
    spots: [TourSpot.bibleBooks],
  ),
  TourStep(
    chapter: _bible,
    title: L10nText('Cijela priča u slikama', 'The whole story in pictures'),
    body: L10nText(
      'Cijela Biblija ukratko, u crtežima, od stvaranja svijeta do Otkrivenja. Dodirni je.',
      'The whole Bible in brief, in drawings, from the creation to Revelation. Tap it.',
    ),
    spots: [TourSpot.pictureBible],
    action: TourAction.openPage,
  ),
  TourStep(
    chapter: _bible,
    title: L10nText('Crta se pred tobom', 'Drawn before your eyes'),
    body: L10nText(
      'Povuci u stranu za sljedeću sliku. Kad ti je za danas dosta, dodirni „Spremi i izađi” i sljedeći put nastavljaš na istom mjestu.',
      'Swipe for the next picture. When you have had enough for today, tap “Save and exit”, and next time you go on from the same place.',
    ),
    spots: [TourSpot.biblePictures],
    onPage: true,
  ),

  // Saved
  TourStep(
    chapter: _saved,
    title: L10nText('Tvoja riznica', 'Your treasury'),
    body: L10nText(
      'Pogledajmo gdje završe stihovi sa srcem. Dodirni karticu Spremljeno.',
      'Let’s see where the verses with a heart go. Tap the Saved tab.',
    ),
    spots: [TourSpot.tabs],
    action: TourAction.openTab,
    opensTab: AppTab.saved,
  ),
  TourStep(
    chapter: _saved,
    title: L10nText('Uvijek pri ruci', 'Always at hand'),
    body: L10nText(
      'Ovdje te čekaju svi spremljeni stihovi, za dane kad ti zatreba riječ utjehe ili ohrabrenja.',
      'All your saved verses wait here, for the days when you need comfort or courage.',
    ),
    spots: [TourSpot.savedVerses],
  ),

  // Prayers
  TourStep(
    chapter: _prayers,
    title: L10nText('Vrijeme za molitvu', 'Time to pray'),
    body: L10nText(
      'Dodirni karticu Molitve.',
      'Tap the Prayers tab.',
    ),
    spots: [TourSpot.tabs],
    action: TourAction.openTab,
    opensTab: AppTab.prayers,
  ),
  TourStep(
    chapter: _prayers,
    title:
        L10nText('Molitve, devetnice, litanije', 'Prayers, novenas, litanies'),
    body: L10nText(
      'Ovdje biraš što želiš moliti. Iznad je tražilica koja razumije i riječi bez kvačica.',
      'Choose what you want to pray. The search above also finds words typed without accents.',
    ),
    spots: [TourSpot.prayerKinds],
  ),
  TourStep(
    chapter: _prayers,
    title: L10nText('Molitvu po molitvu', 'One prayer at a time'),
    body: L10nText(
      'Aplikacija pamti koliko je puta svaka molitva izmoljena. Devetnica traje devet dana, a svaki dan otključava sljedeću molitvu.',
      'The app remembers how often you prayed each prayer. A novena lasts nine days, and each day unlocks the next prayer.',
    ),
    spots: [TourSpot.prayerList],
  ),
  TourStep(
    chapter: _prayers,
    title: L10nText('Prekretnice', 'Milestones'),
    body: L10nText(
      'Mali tragovi na tvom putu. Dodirni planinu.',
      'Small marks along your way. Tap the mountain.',
    ),
    spots: [TourSpot.milestonesButton],
    action: TourAction.openPage,
  ),
  TourStep(
    chapter: _prayers,
    title: L10nText('Tvoj put', 'Your path'),
    body: L10nText(
      'Prva molitva, prvi zapis, trideset dana čitanja. Svaki se krug ispuni kad do njega dođeš.',
      'A first prayer, a first entry, thirty days of reading. Each circle fills when you reach it.',
    ),
    spots: [TourSpot.milestonesArt],
    onPage: true,
  ),

  // Settings
  TourStep(
    chapter: _settings,
    title: L10nText('Još samo postavke', 'Last stop: settings'),
    body: L10nText(
      'Vratimo se na početak. Dodirni karticu Stih.',
      'Back to where we began. Tap the Verse tab.',
    ),
    spots: [TourSpot.tabs],
    action: TourAction.openTab,
    opensTab: AppTab.verse,
  ),
  TourStep(
    chapter: _settings,
    title: L10nText('Prilagodi sebi', 'Make it yours'),
    body: L10nText(
      'Dodirni zupčanik da otvoriš postavke.',
      'Tap the gear to open the settings.',
    ),
    spots: [TourSpot.settingsButton],
    action: TourAction.openPage,
  ),
  TourStep(
    chapter: _settings,
    title: L10nText('Ugodno za oči', 'Easy on the eyes'),
    body: L10nText(
      'Povećaj slova ako ti je tako lakše čitati, a navečer uključi noćni način.',
      'Make the letters larger if that reads better, and turn on night mode in the evening.',
    ),
    spots: [TourSpot.settingsFont, TourSpot.settingsNight],
    onPage: true,
  ),
  TourStep(
    chapter: _settings,
    title: L10nText('Dnevni podsjetnik', 'Daily reminder'),
    body: L10nText(
      'Uključi ga i odaberi vrijeme, pa će te aplikacija svaki dan nježno pozvati na stih dana.',
      'Turn it on and pick a time, and the app will gently call you to the verse of the day.',
    ),
    spots: [TourSpot.settingsReminder],
    onPage: true,
  ),
  TourStep(
    chapter: _settings,
    title: L10nText('Vodič je uvijek tu', 'The tour stays here'),
    body: L10nText(
      'Ako nešto zaboraviš, ovdje ga možeš pokrenuti ponovno.',
      'If you forget something, you can start it again from here.',
    ),
    spots: [TourSpot.settingsTour],
    onPage: true,
  ),
  TourStep(
    chapter: _start,
    title:
        L10nText('To je sve. Mir s tobom!', 'That’s all. Peace be with you!'),
    body: L10nText(
      'Sad poznaješ cijelu aplikaciju. Počni s jednim stihom, ostalo će doći samo.',
      'Now you know the whole app. Start with a single verse; the rest will follow.',
    ),
  ),
];
