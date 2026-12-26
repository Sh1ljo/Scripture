import '../widgets/pen_drawing.dart';
import '../widgets/stories/lost_sheep_scenes.dart';
import '../widgets/stories/nativity_scenes.dart';
import '../widgets/stories/storm_scenes.dart';
import 'prayers_data.dart' show L10nText;

/// A story from the Bible told in a few drawings.
class BibleStory {
  final L10nText title;

  /// The chapters it comes from.
  final L10nText source;

  /// The picture that stands for the whole story.
  final PenDrawingData cover;
  final List<StoryScene> scenes;

  const BibleStory({
    required this.title,
    required this.source,
    required this.cover,
    required this.scenes,
  });
}

/// One drawing and the part of the story that goes with it, retold in our own
/// words.
class StoryScene {
  final PenDrawingData drawing;
  final L10nText text;

  /// The name of the book, as the database spells it.
  final L10nText book;
  final int chapter, verse, lastVerse;

  const StoryScene(
    this.drawing, {
    required this.text,
    required this.book,
    required this.chapter,
    required this.verse,
    required this.lastVerse,
  });

  String reference(bool hr) => verse == lastVerse
      ? '${book.by(hr)} $chapter:$verse'
      : '${book.by(hr)} $chapter:$verse–$lastVerse';
}

const _matthew = L10nText('Matej', 'Matthew');
const _mark = L10nText('Marko', 'Mark');
const _luke = L10nText('Luka', 'Luke');

const bibleStories = <BibleStory>[
  BibleStory(
    title: L10nText('Betlehemska noć', 'The Night in Bethlehem'),
    source: L10nText('Luka 2 · Matej 2', 'Luke 2 · Matthew 2'),
    cover: nativityManger,
    scenes: [
      StoryScene(
        nativityJourney,
        book: _luke,
        chapter: 2,
        verse: 1,
        lastVerse: 5,
        text: L10nText(
          'Car August htio je popisati cijeli svijet i svatko je morao u svoj grad. Tako je iz Nazareta krenuo i Josip, a s njim Marija, koja je čekala dijete. Put do Betlehema bio je dug.',
          'Caesar Augustus wanted the whole world counted, and everyone had to go to their own town. So Joseph set out from Nazareth, and with him Mary, who was expecting a child. It was a long way to Bethlehem.',
        ),
      ),
      StoryScene(
        nativityInn,
        book: _luke,
        chapter: 2,
        verse: 6,
        lastVerse: 7,
        text: L10nText(
          'Dok su bili ondje, Mariji je došlo vrijeme da rodi. Ali u svratištu za njih nije bilo mjesta.',
          'While they were there, the time came for Mary to give birth. But there was no room for them at the inn.',
        ),
      ),
      StoryScene(
        nativityManger,
        book: _luke,
        chapter: 2,
        verse: 7,
        lastVerse: 7,
        text: L10nText(
          'Rodila je sina, povila ga i položila u jasle. Onaj kojega je svijet dugo čekao spavao je na slami.',
          'She gave birth to a son, wrapped him in cloths and laid him in a manger. The one the world had long been waiting for slept on straw.',
        ),
      ),
      StoryScene(
        nativityAngel,
        book: _luke,
        chapter: 2,
        verse: 8,
        lastVerse: 14,
        text: L10nText(
          'U tom su kraju pastiri noću čuvali stado. Odjednom ih je obasjala svjetlost, a anđeo im je rekao: „Ne bojte se! Danas vam se rodio Spasitelj.”',
          'In that country shepherds were watching their flock by night. Suddenly a light shone around them, and an angel said: “Do not be afraid! Today a Saviour has been born to you.”',
        ),
      ),
      StoryScene(
        nativityMagi,
        book: _matthew,
        chapter: 2,
        verse: 1,
        lastVerse: 11,
        text: L10nText(
          'Mudraci s Istoka krenuli su za zvijezdom. Išla je pred njima sve dok nije stala nad mjestom gdje je bilo dijete. Poklonili su mu se i darovali mu zlato, tamjan i smirnu.',
          'Wise men from the East followed a star. It went ahead of them until it stopped over the place where the child was. They bowed down to him and gave him gold, frankincense and myrrh.',
        ),
      ),
    ],
  ),
  BibleStory(
    title: L10nText('Oluja na jezeru', 'The Storm on the Lake'),
    source: L10nText('Marko 4', 'Mark 4'),
    cover: stormWaves,
    scenes: [
      StoryScene(
        stormDeparture,
        book: _mark,
        chapter: 4,
        verse: 35,
        lastVerse: 36,
        text: L10nText(
          'Jedne večeri Isus reče učenicima: „Prijeđimo na drugu obalu!” Ostavili su mnoštvo i otisnuli se na jezero, a pratile su ih i druge lađe.',
          'One evening Jesus said to his disciples: “Let us cross to the other side.” They left the crowd and set out on the lake, and other boats went with them.',
        ),
      ),
      StoryScene(
        stormWaves,
        book: _mark,
        chapter: 4,
        verse: 37,
        lastVerse: 37,
        text: L10nText(
          'Odjednom se podigla žestoka oluja. Valovi su udarali u lađu i već su je gotovo napunili vodom.',
          'All at once a fierce storm came up. The waves beat against the boat until it was almost full of water.',
        ),
      ),
      StoryScene(
        stormAsleep,
        book: _mark,
        chapter: 4,
        verse: 38,
        lastVerse: 38,
        text: L10nText(
          'A Isus je na krmi spavao, s glavom na uzglavku. Učenici su ga probudili: „Učitelju, zar ti nije stalo što ginemo?”',
          'But Jesus was asleep in the stern, his head on a cushion. The disciples woke him: “Teacher, don’t you care that we are perishing?”',
        ),
      ),
      StoryScene(
        stormCommand,
        book: _mark,
        chapter: 4,
        verse: 39,
        lastVerse: 39,
        text: L10nText(
          'Isus je ustao, zaprijetio vjetru i rekao moru: „Utihni! Umukni!”',
          'Jesus stood up, rebuked the wind and said to the sea: “Quiet! Be still!”',
        ),
      ),
      StoryScene(
        stormCalm,
        book: _mark,
        chapter: 4,
        verse: 39,
        lastVerse: 41,
        text: L10nText(
          'Vjetar je stao i nastala je velika tišina. „Zašto se bojite?” upitao ih je. „Zar još nemate vjere?” A oni su se pitali tko je on kad ga slušaju i vjetar i more.',
          'The wind dropped and there was a great calm. “Why are you afraid?” he asked them. “Do you still have no faith?” And they wondered who he was, if even the wind and the sea obeyed him.',
        ),
      ),
    ],
  ),
  BibleStory(
    title: L10nText('Izgubljena ovca', 'The Lost Sheep'),
    source: L10nText('Luka 15', 'Luke 15'),
    cover: lostHome,
    scenes: [
      StoryScene(
        lostFlock,
        book: _luke,
        chapter: 15,
        verse: 3,
        lastVerse: 4,
        text: L10nText(
          'Isus je ispričao ovu priču. Bio jednom pastir koji je imao sto ovaca.',
          'Jesus told this story. There was once a shepherd who had a hundred sheep.',
        ),
      ),
      StoryScene(
        lostAlone,
        book: _luke,
        chapter: 15,
        verse: 4,
        lastVerse: 4,
        text: L10nText(
          'Jednoga dana jedna se izgubila. Ostala je sama, daleko od stada.',
          'One day one of them got lost. It was all alone, far from the flock.',
        ),
      ),
      StoryScene(
        lostSearch,
        book: _luke,
        chapter: 15,
        verse: 4,
        lastVerse: 4,
        text: L10nText(
          'Pastir je ostavio devedeset i devet ovaca i krenuo za onom jednom. Nije odustao dok je nije našao.',
          'The shepherd left the ninety-nine and went after the one. He did not give up until he found it.',
        ),
      ),
      StoryScene(
        lostFound,
        book: _luke,
        chapter: 15,
        verse: 5,
        lastVerse: 5,
        text: L10nText(
          'I našao ju je. Nije se ljutio na nju, samo se radovao.',
          'And he did find it. He was not angry with it, only glad.',
        ),
      ),
      StoryScene(
        lostHome,
        book: _luke,
        chapter: 15,
        verse: 5,
        lastVerse: 7,
        text: L10nText(
          'Stavio ju je na ramena, odnio kući i pozvao prijatelje: „Radujte se sa mnom!” Tako se, kaže Isus, i nebo raduje svakome tko se vrati Bogu.',
          'He laid it on his shoulders, carried it home and called his friends: “Rejoice with me!” In the same way, says Jesus, heaven rejoices over everyone who turns back to God.',
        ),
      ),
    ],
  ),
];
