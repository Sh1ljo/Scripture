import '../widgets/pen_drawing.dart';
import '../widgets/stories/daniel_scenes.dart';
import '../widgets/stories/david_scenes.dart';
import '../widgets/stories/easter_scenes.dart';
import '../widgets/stories/jonah_scenes.dart';
import '../widgets/stories/lost_sheep_scenes.dart';
import '../widgets/stories/moses_scenes.dart';
import '../widgets/stories/nativity_scenes.dart';
import '../widgets/stories/noah_scenes.dart';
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

const _genesis = L10nText('Postanak', 'Genesis');
const _exodus = L10nText('Izlazak', 'Exodus');
const _samuel = L10nText('1 Samuel', '1 Samuel');
const _daniel = L10nText('Daniel', 'Daniel');
const _jonah = L10nText('Jona', 'Jonah');
const _matthew = L10nText('Matej', 'Matthew');
const _mark = L10nText('Marko', 'Mark');
const _luke = L10nText('Luka', 'Luke');
const _john = L10nText('Ivan', 'John');

/// In the order of the Bible.
const bibleStories = <BibleStory>[
  BibleStory(
    title: L10nText('Noa i korablja', 'Noah and the Ark'),
    source: L10nText('Postanak 6–9', 'Genesis 6–9'),
    cover: noahRainbow,
    scenes: [
      StoryScene(
        noahBuilding,
        book: _genesis,
        chapter: 6,
        verse: 13,
        lastVerse: 22,
        text: L10nText(
          'Zemlja se napunila zlom, a samo je Noa hodio s Bogom. „Napravi korablju”, rekao mu je Bog, i Noa je gradio, daleko od svakog mora.',
          'The earth was full of evil, and only Noah walked with God. “Build an ark,” God told him, and Noah built it, far from any sea.',
        ),
      ),
      StoryScene(
        noahAnimals,
        book: _genesis,
        chapter: 7,
        verse: 7,
        lastVerse: 9,
        text: L10nText(
          'Zatim su došle životinje, mužjak i ženka od svake vrste: i velike i male, i one što hode i one što lete. Sve su ušle s Noom i njegovom obitelji.',
          'Then the animals came, male and female of every kind: great and small, those that walk and those that fly. They all went in with Noah and his family.',
        ),
      ),
      StoryScene(
        noahFlood,
        book: _genesis,
        chapter: 7,
        verse: 12,
        lastVerse: 18,
        text: L10nText(
          'Kiša je padala četrdeset dana i četrdeset noći. Voda je prekrila i najviša brda, ali korablja je plovila, a Bog je čuvao sve u njoj.',
          'Rain fell for forty days and forty nights. The water covered even the highest hills, but the ark floated, and God kept everyone in it safe.',
        ),
      ),
      StoryScene(
        noahDove,
        book: _genesis,
        chapter: 8,
        verse: 8,
        lastVerse: 11,
        text: L10nText(
          'Kad je kiša stala, Noa je pustio golubicu. Predvečer se vratila s maslinovim listom u kljunu. Negdje je opet rasla zemlja.',
          'When the rain had stopped, Noah sent out a dove. Towards evening it came back with an olive leaf in its beak. Somewhere the earth was growing again.',
        ),
      ),
      StoryScene(
        noahRainbow,
        book: _genesis,
        chapter: 9,
        verse: 12,
        lastVerse: 15,
        text: L10nText(
          'Izašli su na suho i zahvalili Bogu. A on je u oblake stavio dugu, znak svoga obećanja: potop više nikada neće uništiti zemlju.',
          'They came out onto dry land and thanked God. And he set a rainbow in the clouds, the sign of his promise: never again will a flood destroy the earth.',
        ),
      ),
    ],
  ),
  BibleStory(
    title: L10nText('Kroz Crveno more', 'Through the Red Sea'),
    source: L10nText('Izlazak 2–14', 'Exodus 2–14'),
    cover: mosesSea,
    scenes: [
      StoryScene(
        mosesBasket,
        book: _exodus,
        chapter: 2,
        verse: 3,
        lastVerse: 6,
        text: L10nText(
          'Faraon je dao ubijati hebrejske dječake. Jedna je majka zato položila sina u košaricu među trsku na rijeci. Našla ga je faraonova kći i sažalila se. Dala mu je ime Mojsije.',
          'Pharaoh was having the Hebrew boys killed. So one mother laid her son in a basket among the reeds of the river. Pharaoh’s daughter found him and took pity. She named him Moses.',
        ),
      ),
      StoryScene(
        mosesBush,
        book: _exodus,
        chapter: 3,
        verse: 1,
        lastVerse: 10,
        text: L10nText(
          'Godinama poslije Mojsije je pasao ovce i ugledao grm koji gori, a ne izgara. „Izuj se”, rekao je Bog iz plamena, „ovo je sveto tlo. Čuo sam vapaj svoga naroda. Šaljem tebe.”',
          'Years later Moses was tending sheep when he saw a bush that burned and did not burn up. “Take off your sandals,” God said from the flames, “this is holy ground. I have heard my people cry. I am sending you.”',
        ),
      ),
      StoryScene(
        mosesStaff,
        book: _exodus,
        chapter: 14,
        verse: 10,
        lastVerse: 21,
        text: L10nText(
          'Narod je krenuo iz ropstva, ali pred njima je bilo more, a za njima faraonova vojska. „Ne bojte se!” rekao je Mojsije i ispružio ruku nad more.',
          'The people set out from slavery, but the sea lay before them and Pharaoh’s army came behind. “Do not be afraid!” said Moses, and he stretched out his hand over the sea.',
        ),
      ),
      StoryScene(
        mosesSea,
        book: _exodus,
        chapter: 14,
        verse: 21,
        lastVerse: 22,
        text: L10nText(
          'Cijelu je noć puhao jak vjetar i voda se razdvojila. Prošli su posred mora po suhom, a voda im je stajala kao zid zdesna i slijeva.',
          'All night a strong wind blew, and the water parted. They walked through the middle of the sea on dry ground, with the water like a wall on their right and on their left.',
        ),
      ),
      StoryScene(
        mosesMorning,
        book: _exodus,
        chapter: 14,
        verse: 27,
        lastVerse: 31,
        text: L10nText(
          'U zoru se more vratilo na svoje mjesto i prekrilo faraonovu vojsku. Narod je bio slobodan. Mirjam je uzela bubanj i svi su zapjevali Bogu.',
          'At dawn the sea came back to its place and covered Pharaoh’s army. The people were free. Miriam took her tambourine and they all sang to God.',
        ),
      ),
    ],
  ),
  BibleStory(
    title: L10nText('David i Golijat', 'David and Goliath'),
    source: L10nText('1 Samuel 17', '1 Samuel 17'),
    cover: davidSling,
    scenes: [
      StoryScene(
        davidFlock,
        book: _samuel,
        chapter: 17,
        verse: 14,
        lastVerse: 15,
        text: L10nText(
          'David je bio najmlađi od osmero braće. Dok su stariji išli u rat, on je kod Betlehema čuvao očeve ovce i svirao na harfi.',
          'David was the youngest of eight brothers. While the older ones went to war, he looked after his father’s sheep near Bethlehem and played the harp.',
        ),
      ),
      StoryScene(
        davidGiant,
        book: _samuel,
        chapter: 17,
        verse: 4,
        lastVerse: 11,
        text: L10nText(
          'U neprijateljskoj vojsci bio je div Golijat, sav u mjedi. „Dajte mi čovjeka da se borimo!” vikao je svaki dan. Svi su se bojali, čak i kralj Šaul.',
          'In the enemy army there was a giant, Goliath, all in bronze. “Give me a man to fight!” he shouted every day. Everyone was afraid, even King Saul.',
        ),
      ),
      StoryScene(
        davidStones,
        book: _samuel,
        chapter: 17,
        verse: 38,
        lastVerse: 40,
        text: L10nText(
          'David se javio. Kralj mu je dao svoj oklop, ali bio mu je pretežak. Skinuo ga je i u potoku izabrao pet glatkih kamenova.',
          'David stepped forward. The king gave him his own armour, but it was too heavy. He took it off and chose five smooth stones from the stream.',
        ),
      ),
      StoryScene(
        davidSling,
        book: _samuel,
        chapter: 17,
        verse: 45,
        lastVerse: 49,
        text: L10nText(
          '„Ti ideš na mene mačem i kopljem”, rekao je divu, „a ja idem na tebe u ime Gospodnje!” Zavrtio je praćku i kamen je poletio.',
          '“You come against me with sword and spear,” he told the giant, “but I come against you in the name of the Lord!” He whirled his sling and the stone flew.',
        ),
      ),
      StoryScene(
        davidVictory,
        book: _samuel,
        chapter: 17,
        verse: 50,
        lastVerse: 52,
        text: L10nText(
          'Jedan je kamen bio dovoljan. Div je pao, a dječak je stajao, bez mača u ruci. Svi su vidjeli da Bogu ne trebaju ni oklop ni velika snaga.',
          'One stone was enough. The giant fell and the boy stood there, with no sword in his hand. Everyone saw that God needs neither armour nor great strength.',
        ),
      ),
    ],
  ),
  BibleStory(
    title: L10nText('Daniel među lavovima', 'Daniel and the Lions'),
    source: L10nText('Daniel 6', 'Daniel 6'),
    cover: danielLions,
    scenes: [
      StoryScene(
        danielPrayer,
        book: _daniel,
        chapter: 6,
        verse: 10,
        lastVerse: 11,
        text: L10nText(
          'Kralj Darije zabranio je moliti se ikome osim njemu. Daniel je to čuo, otišao kući, otvorio prozor prema Jeruzalemu i kleknuo. Molio je tri puta na dan, kao i uvijek.',
          'King Darius forbade praying to anyone but himself. Daniel heard of it, went home, opened his window towards Jerusalem and knelt down. He prayed three times a day, as he always had.',
        ),
      ),
      StoryScene(
        danielPit,
        book: _daniel,
        chapter: 6,
        verse: 16,
        lastVerse: 18,
        text: L10nText(
          'Zavidni su ga ljudi prijavili, pa su ga bacili u lavsku jamu. Kralj je bio žalostan, jer je volio Daniela. „Neka te izbavi tvoj Bog!” rekao mu je.',
          'Jealous men reported him, and he was thrown into the lions’ den. The king was sad, for he was fond of Daniel. “May your God rescue you!” he told him.',
        ),
      ),
      StoryScene(
        danielLions,
        book: _daniel,
        chapter: 6,
        verse: 22,
        lastVerse: 23,
        text: L10nText(
          'Ali Bog je poslao anđela i zatvorio lavovima ralje. Cijelu noć nijedan nije dotaknuo Daniela.',
          'But God sent his angel and shut the mouths of the lions. All night long not one of them touched Daniel.',
        ),
      ),
      StoryScene(
        danielMorning,
        book: _daniel,
        chapter: 6,
        verse: 19,
        lastVerse: 24,
        text: L10nText(
          'U zoru je kralj potrčao k jami. „Daniele, je li te tvoj Bog izbavio?” Daniel se javio živ i zdrav. Izvukli su ga, a kralj je slavio Boga živoga.',
          'At dawn the king ran to the den. “Daniel, has your God saved you?” Daniel answered, alive and well. They pulled him out, and the king praised the living God.',
        ),
      ),
    ],
  ),
  BibleStory(
    title: L10nText('Jona i velika riba', 'Jonah and the Big Fish'),
    source: L10nText('Jona 1–3', 'Jonah 1–3'),
    cover: jonahFish,
    scenes: [
      StoryScene(
        jonahHarbour,
        book: _jonah,
        chapter: 1,
        verse: 1,
        lastVerse: 3,
        text: L10nText(
          'Bog je rekao Joni: „Idi u Ninivu i opomeni taj grad.” Ali Jona nije htio. Otišao je u luku i ukrcao se na lađu koja je plovila na drugu stranu.',
          'God told Jonah: “Go to Nineveh and warn that city.” But Jonah did not want to. He went to the harbour and boarded a ship sailing the other way.',
        ),
      ),
      StoryScene(
        jonahStorm,
        book: _jonah,
        chapter: 1,
        verse: 4,
        lastVerse: 15,
        text: L10nText(
          'Na moru ih je uhvatila strašna oluja. „Zbog mene je došla”, priznao je Jona. „Bacite me u more i smirit će se.” Teška srca su ga poslušali.',
          'At sea a terrible storm caught them. “It came because of me,” Jonah admitted. “Throw me into the sea and it will grow calm.” With heavy hearts they did as he said.',
        ),
      ),
      StoryScene(
        jonahFish,
        book: _jonah,
        chapter: 2,
        verse: 1,
        lastVerse: 2,
        text: L10nText(
          'More se smirilo, a Jona je tonuo. Ali Bog ga nije zaboravio. Poslao je veliku ribu da ga proguta.',
          'The sea grew calm, and Jonah sank. But God had not forgotten him. He sent a big fish to swallow him.',
        ),
      ),
      StoryScene(
        jonahPrayer,
        book: _jonah,
        chapter: 2,
        verse: 2,
        lastVerse: 10,
        text: L10nText(
          'Tri dana i tri noći bio je Jona u ribi. Ondje, u najdubljem mraku, molio je i zahvaljivao. I Bog je zapovjedio ribi da ga izbaci na obalu.',
          'For three days and three nights Jonah was inside the fish. There, in the deepest dark, he prayed and gave thanks. And God told the fish to put him ashore.',
        ),
      ),
      StoryScene(
        jonahCity,
        book: _jonah,
        chapter: 3,
        verse: 3,
        lastVerse: 10,
        text: L10nText(
          'Sada je Jona otišao u Ninivu. Ljudi su ga poslušali, čak je i kralj sišao s prijestolja, i svi su se okrenuli od zla. A Bog im je oprostio.',
          'Now Jonah went to Nineveh. The people listened to him, even the king came down from his throne, and they all turned from evil. And God forgave them.',
        ),
      ),
    ],
  ),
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
  BibleStory(
    title: L10nText('Uskrsno jutro', 'Easter Morning'),
    source: L10nText('Luka 22–24 · Ivan 20', 'Luke 22–24 · John 20'),
    cover: easterRisen,
    scenes: [
      StoryScene(
        easterSupper,
        book: _luke,
        chapter: 22,
        verse: 14,
        lastVerse: 20,
        text: L10nText(
          'Noć prije smrti Isus je sjeo za stol sa svojim učenicima. Uzeo je kruh, zahvalio, razlomio ga i rekao: „Ovo je moje tijelo koje se daje za vas.”',
          'On the night before he died, Jesus sat down at table with his disciples. He took bread, gave thanks, broke it and said: “This is my body, given for you.”',
        ),
      ),
      StoryScene(
        easterGarden,
        book: _luke,
        chapter: 22,
        verse: 39,
        lastVerse: 46,
        text: L10nText(
          'Zatim je otišao na Maslinsku goru i molio, a učenici su zaspali od žalosti. „Oče, ne moja volja, nego tvoja neka bude.”',
          'Then he went to the Mount of Olives and prayed, while his disciples fell asleep from sorrow. “Father, not my will, but yours be done.”',
        ),
      ),
      StoryScene(
        easterCross,
        book: _luke,
        chapter: 23,
        verse: 33,
        lastVerse: 46,
        text: L10nText(
          'Razapeli su ga na brdu izvan grada. „Oče, oprosti im”, molio je. U podne se smračilo, a on je rekao: „Oče, u tvoje ruke predajem svoj duh.” I umro je za nas.',
          'They crucified him on a hill outside the city. “Father, forgive them,” he prayed. At noon it grew dark, and he said: “Father, into your hands I commit my spirit.” And he died for us.',
        ),
      ),
      StoryScene(
        easterTomb,
        book: _luke,
        chapter: 24,
        verse: 1,
        lastVerse: 6,
        text: L10nText(
          'U nedjelju rano ujutro žene su donijele miomirise na grob. Kamen je bio odmaknut, a grob prazan. „Zašto tražite živoga među mrtvima? Nije ovdje. Uskrsnuo je!”',
          'Early on Sunday morning the women brought spices to the tomb. The stone had been rolled away and the tomb was empty. “Why do you look for the living among the dead? He is not here. He is risen!”',
        ),
      ),
      StoryScene(
        easterRisen,
        book: _john,
        chapter: 20,
        verse: 11,
        lastVerse: 18,
        text: L10nText(
          'Marija Magdalena plakala je u vrtu. Netko joj je prišao i ona je mislila da je vrtlar. A on ju je zazvao: „Marijo!” Tada ga je prepoznala. Isus je živ.',
          'Mary Magdalene was weeping in the garden. Someone came up to her, and she thought it was the gardener. Then he called her: “Mary!” And she knew him. Jesus is alive.',
        ),
      ),
    ],
  ),
];
