import '../widgets/pen_drawing.dart';
import '../widgets/stories/church_scenes.dart';
import '../widgets/stories/daniel_scenes.dart';
import '../widgets/stories/david_scenes.dart';
import '../widgets/stories/easter_scenes.dart';
import '../widgets/stories/exodus_scenes.dart';
import '../widgets/stories/genesis_scenes.dart';
import '../widgets/stories/gospel_scenes.dart';
import '../widgets/stories/jonah_scenes.dart';
import '../widgets/stories/kings_scenes.dart';
import '../widgets/stories/lost_sheep_scenes.dart';
import '../widgets/stories/moses_scenes.dart';
import '../widgets/stories/nativity_scenes.dart';
import '../widgets/stories/noah_scenes.dart';
import '../widgets/stories/storm_scenes.dart';
import 'prayers_data.dart';

/// A verse that the reader can open in the app's own Bible.
class BiblePlace {
  final String bookEn, bookHr;
  final int chapter, verse;

  /// The Croatian text sometimes counts chapters and verses differently.
  final int? _chapterHr, _verseHr;

  const BiblePlace(this.bookEn, this.bookHr, this.chapter, this.verse,
      [this._chapterHr, this._verseHr]);

  int chapterIn(bool hr) => hr ? _chapterHr ?? chapter : chapter;
  int verseIn(bool hr) => hr ? _verseHr ?? verse : verse;
}

/// One page of the picture Bible: a drawing, its story and words from the
/// Bible itself.
class PictureSlide {
  /// Never changes, since the bookmark is kept by it.
  final String id;
  final PenDrawingData drawing;
  final L10nText title, text, quote, reference;

  /// Null for a book that the app's Bible does not have.
  final BiblePlace? place;

  const PictureSlide({
    required this.id,
    required this.drawing,
    required this.title,
    required this.text,
    required this.quote,
    required this.reference,
    this.place,
  });
}

enum Testament { old, newer }

class PictureChapter {
  final L10nText title;

  /// When it happened, as far as we know.
  final L10nText when;

  /// Null for the page before the first book.
  final Testament? testament;
  final List<PictureSlide> slides;

  const PictureChapter({
    required this.title,
    required this.when,
    required this.testament,
    required this.slides,
  });
}

/// Every page of the picture Bible, from the first to the last.
final pictureSlides = <PictureSlide>[
  for (final chapter in pictureBible) ...chapter.slides,
];

/// The chapter that each of [pictureSlides] belongs to.
final pictureChapters = <PictureChapter>[
  for (final chapter in pictureBible)
    for (var i = 0; i < chapter.slides.length; i++) chapter,
];

/// The Bible in pictures, in the order in which it happened. The quotes are from
/// the app's own Bible, except for Tobit and Maccabees, which it does not have.
final pictureBible = <PictureChapter>[
  PictureChapter(
    title: const L10nText('Riječ koja svijetli', 'A Word That Shines'),
    when: const L10nText('Prije početka', 'Before we begin'),
    testament: null,
    slides: [
      PictureSlide(
        id: 'start',
        drawing: openBible,
        title: const L10nText('Jedna velika priča', 'One great story'),
        text: const L10nText(
          'Biblija je zbirka knjiga koje su različiti ljudi pisali više od tisuću godina, a kroz sve njih teče jedna priča: Bog traži čovjeka. Ovdje je ukratko ispričana od prve do zadnje stranice. Listaj polako, po nekoliko slika na dan.',
          'The Bible is a collection of books written by many people over more than a thousand years, and one story runs through them all: God is looking for man. Here it is told briefly, from the first page to the last. Take your time, a few pictures a day.',
        ),
        quote: const L10nText(
          'Tvoja riječ nozi je mojoj svjetiljka i svjetlo mojoj stazi.',
          'Thy word is a lamp unto my feet, and a light unto my path.',
        ),
        reference: const L10nText('Psalam 119,105', 'Psalm 119:105'),
        place: const BiblePlace('Psalms', 'Psalmi', 119, 105),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Stvaranje', 'Creation'),
    when: const L10nText('U početku', 'In the beginning'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'creation-light',
        drawing: creationLight,
        title: const L10nText('Neka bude svjetlost', 'Let there be light'),
        text: const L10nText(
          'Na početku nije bilo ničega osim Boga. Nije mu trebao ni alat ni građa, nego samo riječ. Progovorio je, i u tamu je ušla svjetlost.',
          'In the beginning there was nothing but God. He needed neither tools nor material, only a word. He spoke, and light came into the dark.',
        ),
        quote: const L10nText(
          'I reče Bog: „Neka bude svjetlost!” I bi svjetlost.',
          'And God said, Let there be light: and there was light.',
        ),
        reference: const L10nText('Postanak 1,3', 'Genesis 1:3'),
        place: const BiblePlace('Genesis', 'Postanak', 1, 3),
      ),
      PictureSlide(
        id: 'creation-sky',
        drawing: creationSky,
        title: const L10nText('Sunce, mjesec i zvijezde', 'Sun, moon and stars'),
        text: const L10nText(
          'Bog je razdijelio nebo i vodu, kopno i more, pa je u nebo stavio svjetlila. Susjedni su narodi sunce i mjesec štovali kao bogove. Biblija kaže da su to samo svjetiljke koje je Bog upalio.',
          'God set apart the sky and the water, the land and the sea, and then he put lights in the sky. The neighbouring peoples worshipped the sun and the moon as gods. The Bible says they are only lamps that God has lit.',
        ),
        quote: const L10nText(
          'I načini Bog dva velika svjetlila – veće da vlada danom, manje da vlada noću – i zvijezde.',
          'And God made two great lights; the greater light to rule the day, and the lesser light to rule the night: he made the stars also.',
        ),
        reference: const L10nText('Postanak 1,16', 'Genesis 1:16'),
        place: const BiblePlace('Genesis', 'Postanak', 1, 16),
      ),
      PictureSlide(
        id: 'creation-animals',
        drawing: creationAnimals,
        title: const L10nText('Život na zemlji', 'Life on earth'),
        text: const L10nText(
          'Vode su se napunile ribama, zrak pticama, a zemlja životinjama svake vrste. Bog je sve pogledao s radošću. Svijet nije nastao slučajno ni iz borbe, nego zato što ga je netko htio.',
          'The waters filled with fish, the air with birds and the land with animals of every kind. God looked at it all with joy. The world was not born by accident or out of a battle, but because someone wanted it.',
        ),
        quote: const L10nText(
          'I stvori Bog svakovrsnu zvjerad, stoku i gmizavce svake vrste. I vidje Bog da je dobro.',
          'And God made the beast of the earth after his kind, and cattle after their kind, and every thing that creepeth upon the earth after his kind: and God saw that it was good.',
        ),
        reference: const L10nText('Postanak 1,24–25', 'Genesis 1:24–25'),
        place: const BiblePlace('Genesis', 'Postanak', 1, 24),
      ),
      PictureSlide(
        id: 'creation-man',
        drawing: creationMan,
        title: const L10nText('Na sliku Božju', 'In the image of God'),
        text: const L10nText(
          'Na kraju je Bog stvorio čovjeka, muškarca i ženu, i povjerio im zemlju da je čuvaju. Udahnuo im je život. Zato svaki čovjek, i malen i velik, nosi u sebi nešto Božje. Sedmoga je dana Bog počinuo.',
          'Last of all God created man, male and female, and trusted them to look after the earth. He breathed life into them. That is why every person, small or great, carries something of God. On the seventh day God rested.',
        ),
        quote: const L10nText(
          'Na svoju sliku stvori Bog čovjeka, na sliku Božju on ga stvori, muško i žensko stvori ih.',
          'So God created man in his own image, in the image of God created he him; male and female created he them.',
        ),
        reference: const L10nText('Postanak 1,27', 'Genesis 1:27'),
        place: const BiblePlace('Genesis', 'Postanak', 1, 27),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Izgubljeni raj', 'Paradise Lost'),
    when: const L10nText('U početku', 'In the beginning'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'eden-serpent',
        drawing: edenTemptation,
        title: const L10nText('Zabranjeni plod', 'The forbidden fruit'),
        text: const L10nText(
          'Adam i Eva živjeli su u vrtu i ništa im nije nedostajalo. Samo s jednog stabla nisu smjeli jesti. Zmija im je šapnula da Bog nešto skriva od njih, i oni su povjerovali njoj, a ne Bogu. Tako je počeo grijeh: nepovjerenjem.',
          'Adam and Eve lived in a garden and lacked nothing. Only from one tree were they not to eat. The serpent whispered that God was hiding something from them, and they believed the serpent and not God. That is how sin began: with mistrust.',
        ),
        quote: const L10nText(
          'Ne, nećete umrijeti! Nego, zna Bog: onog dana kad budete s njega jeli, otvorit će vam se oči, i vi ćete biti kao bogovi koji razlučuju dobro i zlo.',
          'Ye shall not surely die: For God doth know that in the day ye eat thereof, then your eyes shall be opened, and ye shall be as gods, knowing good and evil.',
        ),
        reference: const L10nText('Postanak 3,4–6', 'Genesis 3:4–6'),
        place: const BiblePlace('Genesis', 'Postanak', 3, 4),
      ),
      PictureSlide(
        id: 'eden-exile',
        drawing: edenExile,
        title: const L10nText('Izvan vrta', 'Outside the garden'),
        text: const L10nText(
          'Sakrili su se od Boga, a on ih je tražio: „Gdje si?” Morali su otići iz vrta i upoznati znoj, bol i smrt. Ali Bog ih nije poslao praznih ruku. Zmiji je rekao da će joj jednom potomak žene satrti glavu. To je prvo obećanje Spasitelja.',
          'They hid from God, and he went looking for them: “Where are you?” They had to leave the garden and learn sweat, pain and death. But God did not send them away with nothing. He told the serpent that one day a child of the woman would crush its head. It is the first promise of a Saviour.',
        ),
        quote: const L10nText(
          'Neprijateljstvo ja zamećem između tebe i žene, između roda tvojeg i roda njezina: on će ti glavu satirati, a ti ćeš mu vrebati petu.',
          'And I will put enmity between thee and the woman, and between thy seed and her seed; it shall bruise thy head, and thou shalt bruise his heel.',
        ),
        reference: const L10nText('Postanak 3,15', 'Genesis 3:15'),
        place: const BiblePlace('Genesis', 'Postanak', 3, 15),
      ),
      PictureSlide(
        id: 'cain',
        drawing: cainAndAbel,
        title: const L10nText('Kajin i Abel', 'Cain and Abel'),
        text: const L10nText(
          'Kajin je obrađivao zemlju, a njegov brat Abel čuvao je ovce. Kad je Bog radije pogledao Abelov dar, u Kajinu je rasla zavist. Bog ga je upozorio, ali on je brata odveo u polje i ubio. Ipak je Bog i na Kajina stavio znak da ga nitko ne ubije.',
          'Cain worked the soil and his brother Abel kept sheep. When God looked with favour on Abel’s gift, envy grew in Cain. God warned him, but he led his brother out into the field and killed him. Yet God put a mark even on Cain, so that no one would kill him.',
        ),
        quote: const L10nText(
          'Potom Jahve zapita Kajina: „Gdje ti je brat Abel?” „Ne znam”, odgovori. „Zar sam ja čuvar brata svoga?”',
          'And the Lord said unto Cain, Where is Abel thy brother? And he said, I know not: Am I my brother’s keeper?',
        ),
        reference: const L10nText('Postanak 4,9', 'Genesis 4:9'),
        place: const BiblePlace('Genesis', 'Postanak', 4, 9),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Noa', 'Noah'),
    when: const L10nText('U davna vremena', 'In ancient times'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'noah-builds',
        drawing: noahBuilding,
        title: const L10nText('Korablja na suhom', 'An ark on dry land'),
        text: const L10nText(
          'Zemlja se napunila zlom, a samo je Noa hodio s Bogom. „Napravi korablju”, rekao mu je Bog, i Noa je gradio, daleko od svakog mora.',
          'The earth was full of evil, and only Noah walked with God. “Build an ark,” God told him, and Noah built it, far from any sea.',
        ),
        quote: const L10nText(
          'Noa je bio čovjek pravedan i neporočan u svom vremenu. S Bogom je Noa hodio.',
          'Noah was a just man and perfect in his generations, and Noah walked with God.',
        ),
        reference: const L10nText('Postanak 6,9', 'Genesis 6:9'),
        place: const BiblePlace('Genesis', 'Postanak', 6, 9),
      ),
      PictureSlide(
        id: 'noah-animals',
        drawing: noahAnimals,
        title: const L10nText('Po dvoje od svih', 'Two of every kind'),
        text: const L10nText(
          'Zatim su došle životinje, mužjak i ženka od svake vrste: i velike i male, i one što hode i one što lete. Sve su ušle s Noom i njegovom obitelji.',
          'Then the animals came, male and female of every kind: great and small, those that walk and those that fly. They all went in with Noah and his family.',
        ),
        quote: const L10nText(
          'Što uđe, sve bijaše par, mužjak i ženka od svih bića, kako je Bog naredio Noi. Onda Jahve zatvori za njim vrata.',
          'And they that went in, went in male and female of all flesh, as God had commanded him: and the Lord shut him in.',
        ),
        reference: const L10nText('Postanak 7,16', 'Genesis 7:16'),
        place: const BiblePlace('Genesis', 'Postanak', 7, 16),
      ),
      PictureSlide(
        id: 'noah-flood',
        drawing: noahFlood,
        title: const L10nText('Potop', 'The flood'),
        text: const L10nText(
          'Kiša je padala četrdeset dana i četrdeset noći. Voda je prekrila i najviša brda, ali korablja je plovila, a Bog je čuvao sve u njoj.',
          'Rain fell for forty days and forty nights. The water covered even the highest hills, but the ark floated, and God kept everyone in it safe.',
        ),
        quote: const L10nText(
          'Vode su nad zemljom bujale i visoko rasle, a korablja plovila površinom.',
          'And the waters prevailed, and were increased greatly upon the earth; and the ark went upon the face of the waters.',
        ),
        reference: const L10nText('Postanak 7,18', 'Genesis 7:18'),
        place: const BiblePlace('Genesis', 'Postanak', 7, 18),
      ),
      PictureSlide(
        id: 'noah-dove',
        drawing: noahDove,
        title: const L10nText(
          'Golubica s maslinovim listom',
          'The dove with an olive leaf',
        ),
        text: const L10nText(
          'Kad je kiša stala, Noa je pustio golubicu. Predvečer se vratila s maslinovim listom u kljunu. Negdje je opet rasla zemlja.',
          'When the rain had stopped, Noah sent out a dove. Towards evening it came back with an olive leaf in its beak. Somewhere the earth was growing again.',
        ),
        quote: const L10nText(
          'Prema večeri golubica se vrati k njemu, i gle! u kljunu joj svjež maslinov list; tako je Noa doznao da su opale vode sa zemlje.',
          'And the dove came in to him in the evening; and, lo, in her mouth was an olive leaf pluckt off: so Noah knew that the waters were abated from off the earth.',
        ),
        reference: const L10nText('Postanak 8,11', 'Genesis 8:11'),
        place: const BiblePlace('Genesis', 'Postanak', 8, 11),
      ),
      PictureSlide(
        id: 'noah-rainbow',
        drawing: noahRainbow,
        title: const L10nText('Duga', 'The rainbow'),
        text: const L10nText(
          'Izašli su na suho i zahvalili Bogu. A on je u oblake stavio dugu, znak svoga obećanja: potop više nikada neće uništiti zemlju. Takvo se obećanje u Bibliji zove savez.',
          'They came out onto dry land and thanked God. And he set a rainbow in the clouds, the sign of his promise: never again will a flood destroy the earth. In the Bible such a promise is called a covenant.',
        ),
        quote: const L10nText(
          'Dugu svoju u oblak stavljam, da zalogom bude Savezu između mene i zemlje.',
          'I do set my bow in the cloud, and it shall be for a token of a covenant between me and the earth.',
        ),
        reference: const L10nText('Postanak 9,13', 'Genesis 9:13'),
        place: const BiblePlace('Genesis', 'Postanak', 9, 13),
      ),
      PictureSlide(
        id: 'babel',
        drawing: babelTower,
        title: const L10nText('Babilonska kula', 'The Tower of Babel'),
        text: const L10nText(
          'Ljudi su opet zaboravili Boga i htjeli sagraditi kulu do neba, samo da se proslave. Bog im je pobrkao jezike i nitko više nikoga nije razumio. Gdje svatko gradi samo svoje ime, ljudi se na kraju raziđu.',
          'People forgot God again and wanted to build a tower up to heaven, only to make themselves famous. God confused their languages, and no one understood anyone any more. Where everyone builds only their own name, people end up scattered.',
        ),
        quote: const L10nText(
          'Onda rekoše: „Hajde da sebi podignemo grad i toranj s vrhom do neba! Pribavimo sebi ime, da se ne raspršimo po svoj zemlji!”',
          'And they said, Go to, let us build us a city and a tower, whose top may reach unto heaven; and let us make us a name, lest we be scattered abroad upon the face of the whole earth.',
        ),
        reference: const L10nText('Postanak 11,4', 'Genesis 11:4'),
        place: const BiblePlace('Genesis', 'Postanak', 11, 4),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Abraham', 'Abraham'),
    when: const L10nText('Oko 1850. pr. Kr.', 'Around 1850 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'abraham-call',
        drawing: abrahamCall,
        title: const L10nText(
          'Idi u zemlju koju ću ti pokazati',
          'Go to the land I will show you',
        ),
        text: const L10nText(
          'Abram je bio star i bez djece kad ga je Bog pozvao da ostavi sve i krene na put. Nije znao kamo ide, ali je znao tko ga zove. Ovdje počinje povijest Izraela, naroda iz kojega će doći Isus.',
          'Abram was old and childless when God called him to leave everything and set out. He did not know where he was going, but he knew who was calling. Here begins the history of Israel, the people Jesus would come from.',
        ),
        quote: const L10nText(
          'Idi iz zemlje svoje, iz zavičaja i doma očinskog, u krajeve koje ću ti pokazati. Velik ću narod od tebe učiniti, blagoslovit ću te.',
          'Get thee out of thy country, and from thy kindred, and from thy father’s house, unto a land that I will shew thee: And I will make of thee a great nation, and I will bless thee.',
        ),
        reference: const L10nText('Postanak 12,1–2', 'Genesis 12:1–2'),
        place: const BiblePlace('Genesis', 'Postanak', 12, 1),
      ),
      PictureSlide(
        id: 'abraham-stars',
        drawing: abrahamStars,
        title: const L10nText('Prebroj zvijezde', 'Count the stars'),
        text: const L10nText(
          'Godine su prolazile, a djeteta nije bilo. Jedne noći Bog je Abrama izveo pred šator i pokazao mu nebo: toliko će biti tvojih potomaka. Abram nije imao nikakav dokaz, ali je povjerovao. Bog mu je dao novo ime, Abraham, otac mnoštva.',
          'Years went by and there was no child. One night God led Abram out of his tent and showed him the sky: so many shall your descendants be. Abram had no proof at all, but he believed. God gave him a new name, Abraham, father of many.',
        ),
        quote: const L10nText(
          '„Pogledaj na nebo i zvijezde prebroj ako ih možeš prebrojiti.” A onda doda: „Toliko će biti tvoje potomstvo.” Abram povjerova Jahvi, i on mu to uračuna u pravednost.',
          'Look now toward heaven, and tell the stars, if thou be able to number them: and he said unto him, So shall thy seed be. And he believed in the Lord; and he counted it to him for righteousness.',
        ),
        reference: const L10nText('Postanak 15,5–6', 'Genesis 15:5–6'),
        place: const BiblePlace('Genesis', 'Postanak', 15, 5),
      ),
      PictureSlide(
        id: 'abraham-guests',
        drawing: abrahamGuests,
        title: const L10nText('Tri gosta', 'Three guests'),
        text: const L10nText(
          'U podnevnoj vrućini Abraham je ugledao tri putnika. Potrčao im je u susret, oprao im noge i pripremio najbolje što je imao. Po njima mu je Bog javio da će Sara, premda u dubokoj starosti, za godinu dana imati sina. Sara se nasmijala, a sin se poslije zaista zvao Izak: „smijeh”.',
          'In the midday heat Abraham saw three travellers. He ran to meet them, had their feet washed and prepared the best he had. Through them God told him that Sarah, though very old, would have a son within a year. Sarah laughed, and later the son was indeed called Isaac: “laughter”.',
        ),
        quote: const L10nText(
          'Zar je Jahvi išta nemoguće? Navratit ću se k tebi kad isteče vrijeme trudnoće: Sara će imati sina.',
          'Is any thing too hard for the Lord? At the time appointed I will return unto thee, according to the time of life, and Sarah shall have a son.',
        ),
        reference: const L10nText('Postanak 18,14', 'Genesis 18:14'),
        place: const BiblePlace('Genesis', 'Postanak', 18, 14),
      ),
      PictureSlide(
        id: 'sodom',
        drawing: sodomBurns,
        title: const L10nText('Sodoma i Gomora', 'Sodom and Gomorrah'),
        text: const L10nText(
          'Sodoma je bila grad nasilja u kojemu ni stranac nije bio siguran. Abraham je za nju molio i cjenkao se s Bogom: ako se nađe deset pravednih, poštedi je. Nije ih bilo ni deset. Anđeli su izveli Lota i njegovu obitelj i rekli im da se ne osvrću.',
          'Sodom was a city of violence where not even a stranger was safe. Abraham prayed for it and bargained with God: spare it if ten righteous people are found there. There were not even ten. Angels led Lot and his family out and told them not to look back.',
        ),
        quote: const L10nText(
          'Jahve zapljušti s neba na Sodomu i Gomoru sumpornim ognjem … A Lotova se žena obazre i pretvori se u stup soli.',
          'Then the Lord rained upon Sodom and upon Gomorrah brimstone and fire from the Lord out of heaven … But his wife looked back from behind him, and she became a pillar of salt.',
        ),
        reference: const L10nText('Postanak 19,24–26', 'Genesis 19:24–26'),
        place: const BiblePlace('Genesis', 'Postanak', 19, 24),
      ),
      PictureSlide(
        id: 'abraham-isaac',
        drawing: abrahamIsaac,
        title: const L10nText('Bog će providjeti janje', 'God will provide the lamb'),
        text: const L10nText(
          'Bog je od Abrahama tražio najteže: sina Izaka. Abraham je krenuo na goru Moriju, uzdajući se u Boga i kad ga nije razumio. U zadnji čas anđeo mu je zaustavio ruku, a u grmu je stajao ovan. Bog ne želi žrtvu djeteta. Kršćani u toj priči vide Oca koji će sam dati svoga Sina.',
          'God asked Abraham for the hardest thing: his son Isaac. Abraham set out for Mount Moriah, trusting God even when he did not understand him. At the last moment an angel stopped his hand, and a ram stood in the thicket. God does not want a child sacrificed. In this story Christians see the Father who would himself give his Son.',
        ),
        quote: const L10nText(
          'Ne spuštaj ruku na dječaka … niti mu što čini! Sad, evo, znam da se Boga bojiš, jer nisi uskratio ni svog sina, jedinca svoga.',
          'Lay not thine hand upon the lad, neither do thou any thing unto him: for now I know that thou fearest God, seeing thou hast not withheld thy son, thine only son from me.',
        ),
        reference: const L10nText('Postanak 22,12', 'Genesis 22:12'),
        place: const BiblePlace('Genesis', 'Postanak', 22, 12),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Izak i Jakov', 'Isaac and Jacob'),
    when: const L10nText('Oko 1800. pr. Kr.', 'Around 1800 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'rebekah',
        drawing: rebekahWell,
        title: const L10nText('Rebeka na zdencu', 'Rebekah at the well'),
        text: const L10nText(
          'Abraham je poslao slugu da Izaku nađe ženu. Umoran od puta, sluga je kraj zdenca molio za znak: neka to bude djevojka koja će ponuditi vodu i njemu i devama. Još nije ni završio molitvu, a došla je Rebeka s vrčem. Velike se stvari često prepoznaju po maloj dobroti.',
          'Abraham sent his servant to find a wife for Isaac. Tired from the journey, the servant prayed for a sign by the well: let it be the girl who offers water to me and to my camels too. He had not even finished praying when Rebekah came with her jar. Great things are often known by a small kindness.',
        ),
        quote: const L10nText(
          '„Pij, gospodine!” – odgovori ona … Kad je njega napojila, reče: „Nalit ću i tvojim devama da se napoje.”',
          'And she said, Drink, my lord … And when she had done giving him drink, she said, I will draw water for thy camels also, until they have done drinking.',
        ),
        reference: const L10nText('Postanak 24,18–19', 'Genesis 24:18–19'),
        place: const BiblePlace('Genesis', 'Postanak', 24, 18),
      ),
      PictureSlide(
        id: 'jacob-blessing',
        drawing: jacobBlessing,
        title: const L10nText('Ukradeni blagoslov', 'The stolen blessing'),
        text: const L10nText(
          'Izak i Rebeka imali su blizance. Stariji Ezav prodao je bratu pravo prvorođenca za zdjelu leće. Kad je Izak ostario i oslijepio, Jakov je stavio na ruke kozju kožu, predstavio se kao Ezav i prijevarom dobio očev blagoslov. Morao je bježati od bratova gnjeva.',
          'Isaac and Rebekah had twins. Esau, the elder, sold his brother the birthright for a bowl of lentils. When Isaac was old and blind, Jacob covered his hands with goatskin, pretended to be Esau and won his father’s blessing by deceit. He had to flee from his brother’s anger.',
        ),
        quote: const L10nText(
          'Glas je Jakovljev, ali su ruke Ezavove.',
          'The voice is Jacob’s voice, but the hands are the hands of Esau.',
        ),
        reference: const L10nText('Postanak 27,22', 'Genesis 27:22'),
        place: const BiblePlace('Genesis', 'Postanak', 27, 22),
      ),
      PictureSlide(
        id: 'jacob-ladder',
        drawing: jacobLadder,
        title: const L10nText('Ljestve do neba', 'The ladder to heaven'),
        text: const L10nText(
          'Prve noći bijega Jakov je zaspao na goloj zemlji, s kamenom pod glavom. Usnuo je ljestve do neba i anđele na njima, a Bog mu je rekao da ga neće ostaviti. Jakov nije zaslužio taj san. Dobio ga je kad je bio najsamiji.',
          'On the first night of his flight Jacob fell asleep on the bare ground with a stone under his head. He dreamed of a ladder to heaven with angels on it, and God told him he would not leave him. Jacob had not earned that dream. It came when he was most alone.',
        ),
        quote: const L10nText(
          'Dobro znaj: ja sam s tobom; čuvat ću te kamo god pođeš.',
          'Behold, I am with thee, and will keep thee in all places whither thou goest.',
        ),
        reference: const L10nText('Postanak 28,15', 'Genesis 28:15'),
        place: const BiblePlace('Genesis', 'Postanak', 28, 15),
      ),
      PictureSlide(
        id: 'jacob-wrestles',
        drawing: jacobWrestles,
        title: const L10nText('Jakov se hrva s Bogom', 'Jacob wrestles with God'),
        text: const L10nText(
          'Nakon dvadeset godina Jakov se vraćao kući i bojao se susreta s Ezavom. Cijelu se noć na rijeci Jaboku s nekim hrvao i nije ga puštao. U zoru je dobio novo ime, Izrael, i šepajući pošao dalje. A Ezav mu je potrčao u zagrljaj. Dvanaest Jakovljevih sinova bit će praoci dvanaest plemena.',
          'After twenty years Jacob was going home and feared meeting Esau. All night by the river Jabbok he wrestled with someone and would not let go. At dawn he was given a new name, Israel, and went on, limping. And Esau ran to embrace him. Jacob’s twelve sons would be the forefathers of the twelve tribes.',
        ),
        quote: const L10nText(
          'Neću te pustiti dok me ne blagosloviš.',
          'I will not let thee go, except thou bless me.',
        ),
        reference: const L10nText('Postanak 32,27', 'Genesis 32:26'),
        place: const BiblePlace('Genesis', 'Postanak', 32, 26, 32, 27),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Josip u Egiptu', 'Joseph in Egypt'),
    when: const L10nText('Oko 1700. pr. Kr.', 'Around 1700 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'joseph-coat',
        drawing: josephCoat,
        title: const L10nText('Kićena haljina', 'The coat of many colours'),
        text: const L10nText(
          'Jakov je od svih sinova najviše volio Josipa i darovao mu prekrasnu haljinu. Josip je k tomu usnuo da mu se klanjaju snopovi i zvijezde, i to je ispričao braći. Zamrzili su ga.',
          'Of all his sons Jacob loved Joseph most, and he gave him a splendid coat. On top of that Joseph dreamed that sheaves and stars bowed down to him, and he told his brothers. They hated him.',
        ),
        quote: const L10nText(
          'Izrael je volio Josipa više nego ijednog svoga sina jer je bio dijete njegove staračke dobi; i on mu napravi kićenu haljinu.',
          'Now Israel loved Joseph more than all his children, because he was the son of his old age: and he made him a coat of many colours.',
        ),
        reference: const L10nText('Postanak 37,3', 'Genesis 37:3'),
        place: const BiblePlace('Genesis', 'Postanak', 37, 3),
      ),
      PictureSlide(
        id: 'joseph-pit',
        drawing: josephPit,
        title: const L10nText(
          'Prodan za dvadeset srebrnika',
          'Sold for twenty pieces of silver',
        ),
        text: const L10nText(
          'Kad im je Josip došao u polje, braća su mu strgnula haljinu i bacila ga u praznu čatrnju. Zatim su ga prodali trgovcima koji su išli u Egipat. Haljinu su umočili u krv jarca, a otac je mislio da ga je rastrgala zvijer.',
          'When Joseph came to them in the fields, his brothers tore off his coat and threw him into an empty cistern. Then they sold him to traders on their way to Egypt. They dipped the coat in goat’s blood, and his father thought a wild beast had torn him apart.',
        ),
        quote: const L10nText(
          'Braća izvuku Josipa iz čatrnje i prodaju ga za dvadeset srebrnika Jišmaelcima, a oni Josipa dovedu u Egipat.',
          'They drew and lifted up Joseph out of the pit, and sold Joseph to the Ishmeelites for twenty pieces of silver: and they brought Joseph into Egypt.',
        ),
        reference: const L10nText('Postanak 37,28', 'Genesis 37:28'),
        place: const BiblePlace('Genesis', 'Postanak', 37, 28),
      ),
      PictureSlide(
        id: 'joseph-prison',
        drawing: josephPrison,
        title: const L10nText('U tamnici', 'In prison'),
        text: const L10nText(
          'U Egiptu je Josip pošteno služio, ali ga je gospodareva žena lažno optužila i završio je u tamnici. Ondje je faraonovu peharniku i pekaru protumačio snove. Peharnik je izašao i zaboravio na njega. Dvije su godine prošle, a Bog ga nije zaboravio.',
          'In Egypt Joseph served honestly, but his master’s wife accused him falsely and he ended up in prison. There he explained the dreams of Pharaoh’s cupbearer and baker. The cupbearer was set free and forgot him. Two years went by, but God had not forgotten him.',
        ),
        quote: const L10nText(
          'Ali je Jahve bio s njim.',
          'But the Lord was with Joseph, and shewed him mercy.',
        ),
        reference: const L10nText('Postanak 39,21', 'Genesis 39:21'),
        place: const BiblePlace('Genesis', 'Postanak', 39, 21),
      ),
      PictureSlide(
        id: 'joseph-pharaoh',
        drawing: josephPharaoh,
        title: const L10nText(
          'Sedam debelih, sedam mršavih',
          'Seven fat, seven lean',
        ),
        text: const L10nText(
          'Faraon je sanjao sedam debelih krava koje je proždrlo sedam mršavih, i nitko nije znao zašto. Josip je objasnio: dolazi sedam rodnih godina, a za njima sedam gladnih. Treba spremati žito. Faraon ga je postavio nad cijeli Egipat.',
          'Pharaoh dreamed of seven fat cows eaten up by seven lean ones, and no one knew why. Joseph explained: seven years of plenty are coming, and after them seven of famine. Grain must be stored. Pharaoh set him over all Egypt.',
        ),
        quote: const L10nText(
          'Zar bismo mogli naći drugoga kao što je on, čovjeka koji bi bio tako obdaren duhom Božjim?',
          'Can we find such a one as this is, a man in whom the Spirit of God is?',
        ),
        reference: const L10nText('Postanak 41,38', 'Genesis 41:38'),
        place: const BiblePlace('Genesis', 'Postanak', 41, 38),
      ),
      PictureSlide(
        id: 'joseph-brothers',
        drawing: josephBrothers,
        title: const L10nText('Ja sam Josip, vaš brat', 'I am Joseph your brother'),
        text: const L10nText(
          'Glad je u Egipat dovela i Josipovu braću. Nisu ga prepoznali. Mogao im se osvetiti, a on je zaplakao i zagrlio ih. Cijela se obitelj preselila k njemu, i stari je Jakov opet vidio sina.',
          'The famine brought Joseph’s brothers to Egypt too. They did not recognise him. He could have taken revenge, but he wept and embraced them. The whole family moved to be with him, and old Jacob saw his son again.',
        ),
        quote: const L10nText(
          'Iako ste vi namjeravali da meni naudite, Bog je bio ono okrenuo na dobro.',
          'But as for you, ye thought evil against me; but God meant it unto good.',
        ),
        reference: const L10nText('Postanak 50,20', 'Genesis 50:20'),
        place: const BiblePlace('Genesis', 'Postanak', 50, 20),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Izlazak iz ropstva', 'Out of Slavery'),
    when: const L10nText('Oko 1250. pr. Kr.', 'Around 1250 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'exodus-slavery',
        drawing: egyptSlavery,
        title: const L10nText('Robovi u Egiptu', 'Slaves in Egypt'),
        text: const L10nText(
          'Prošla su stoljeća. Jakovljevi su potomci postali velik narod, a novi se faraon, koji nije znao za Josipa, uplašio njihova broja. Učinio ih je robovima i tjerao ih da prave opeke.',
          'Centuries passed. Jacob’s descendants had become a great people, and a new pharaoh, who knew nothing of Joseph, was afraid of their number. He made them slaves and drove them to make bricks.',
        ),
        quote: const L10nText(
          'Ogorčavali su im život teškim radovima.',
          'And they made their lives bitter with hard bondage.',
        ),
        reference: const L10nText('Izlazak 1,14', 'Exodus 1:14'),
        place: const BiblePlace('Exodus', 'Izlazak', 1, 14),
      ),
      PictureSlide(
        id: 'moses-basket',
        drawing: mosesBasket,
        title: const L10nText('Dijete u košarici', 'The child in the basket'),
        text: const L10nText(
          'Faraon je dao ubijati hebrejske dječake. Jedna je majka zato položila sina u košaricu među trsku na rijeci. Našla ga je faraonova kći i sažalila se. Dala mu je ime Mojsije.',
          'Pharaoh was having the Hebrew boys killed. So one mother laid her son in a basket among the reeds of the river. Pharaoh’s daughter found him and took pity. She named him Moses.',
        ),
        quote: const L10nText(
          'Nabavi košaricu od papirusove trstike, oblijepi je smolom i paklinom, u nju stavi dijete i položi ga u trstiku na obali Rijeke.',
          'She took for him an ark of bulrushes, and daubed it with slime and with pitch, and put the child therein; and she laid it in the flags by the river’s brink.',
        ),
        reference: const L10nText('Izlazak 2,3', 'Exodus 2:3'),
        place: const BiblePlace('Exodus', 'Izlazak', 2, 3),
      ),
      PictureSlide(
        id: 'moses-bush',
        drawing: mosesBush,
        title: const L10nText('Grm koji gori', 'The burning bush'),
        text: const L10nText(
          'Godinama poslije Mojsije je u pustinji pasao ovce i ugledao grm koji gori, a ne izgara. Iz plamena mu je progovorio Bog: čuo je vapaj svoga naroda i šalje baš njega. Mojsije je pitao za ime, i Bog mu je rekao svoje.',
          'Years later Moses was tending sheep in the desert when he saw a bush that burned and did not burn up. God spoke to him from the flames: he had heard his people cry, and he was sending him. Moses asked for a name, and God told him his own.',
        ),
        quote: const L10nText(
          '„Ja sam koji jesam”, reče Bog Mojsiju.',
          'And God said unto Moses, I AM THAT I AM.',
        ),
        reference: const L10nText('Izlazak 3,14', 'Exodus 3:14'),
        place: const BiblePlace('Exodus', 'Izlazak', 3, 14),
      ),
      PictureSlide(
        id: 'moses-pharaoh',
        drawing: mosesPharaoh,
        title: const L10nText('Pusti moj narod!', 'Let my people go!'),
        text: const L10nText(
          'Mojsije i njegov brat Aron stali su pred faraona. On se samo nasmijao i dao robovima još teži posao. Zatim je na Egipat došlo deset pošasti: krv u rijeci, žabe, skakavci, tama… Svaki je put faraon obećao, i svaki je put prekršio riječ.',
          'Moses and his brother Aaron stood before Pharaoh. He only sneered and gave the slaves even harder work. Then ten plagues came upon Egypt: blood in the river, frogs, locusts, darkness… Every time Pharaoh promised, and every time he broke his word.',
        ),
        quote: const L10nText(
          'Ovako veli Jahve, Bog Izraelov: ‚Pusti narod moj da ode i u moju čast slavi svetkovinu.’',
          'Thus saith the Lord God of Israel, Let my people go, that they may hold a feast unto me in the wilderness.',
        ),
        reference: const L10nText('Izlazak 5,1', 'Exodus 5:1'),
        place: const BiblePlace('Exodus', 'Izlazak', 5, 1),
      ),
      PictureSlide(
        id: 'passover',
        drawing: passoverNight,
        title: const L10nText('Noć Pashe', 'The night of Passover'),
        text: const L10nText(
          'Pred zadnju, najtežu pošast svaka je obitelj zaklala janje i njegovom krvlju označila vrata. Jeli su stojeći, spremni za put. Te je noći smrt prošla Egiptom, ali je označene kuće mimoišla. Židovi i danas slave Pashu, a Isus će na taj blagdan dati svoj život.',
          'Before the last and hardest plague every family killed a lamb and marked its door with the blood. They ate standing, ready to leave. That night death went through Egypt, but it passed over the marked houses. Jews celebrate Passover to this day, and at that feast Jesus would give his life.',
        ),
        quote: const L10nText(
          'Gdje god spazim krv, proći ću vas.',
          'And when I see the blood, I will pass over you.',
        ),
        reference: const L10nText('Izlazak 12,13', 'Exodus 12:13'),
        place: const BiblePlace('Exodus', 'Izlazak', 12, 13),
      ),
      PictureSlide(
        id: 'moses-staff',
        drawing: mosesStaff,
        title: const L10nText(
          'Pred njima more, za njima vojska',
          'The sea ahead, an army behind',
        ),
        text: const L10nText(
          'Narod je krenuo iz ropstva, ali faraon se predomislio. Pred njima je bilo more, a za njima vojska. „Ne bojte se!” rekao je Mojsije i ispružio ruku nad more.',
          'The people set out from slavery, but Pharaoh changed his mind. The sea lay before them, and behind them came an army. “Do not be afraid!” said Moses, and he stretched out his hand over the sea.',
        ),
        quote: const L10nText(
          'Jahve će se boriti za vas. Budite mirni!',
          'The Lord shall fight for you, and ye shall hold your peace.',
        ),
        reference: const L10nText('Izlazak 14,14', 'Exodus 14:14'),
        place: const BiblePlace('Exodus', 'Izlazak', 14, 14),
      ),
      PictureSlide(
        id: 'moses-sea',
        drawing: mosesSea,
        title: const L10nText('Put kroz more', 'A path through the sea'),
        text: const L10nText(
          'Cijelu je noć puhao jak vjetar i voda se razdvojila. Prošli su posred mora po suhom, a voda im je stajala kao zid zdesna i slijeva.',
          'All night a strong wind blew, and the water parted. They walked through the middle of the sea on dry ground, with the water like a wall on their right and on their left.',
        ),
        quote: const L10nText(
          'Izraelci siđoše u more na osušeno dno, a vode stajahu kao bedem njima nadesno i nalijevo.',
          'And the children of Israel went into the midst of the sea upon the dry ground: and the waters were a wall unto them on their right hand, and on their left.',
        ),
        reference: const L10nText('Izlazak 14,22', 'Exodus 14:22'),
        place: const BiblePlace('Exodus', 'Izlazak', 14, 22),
      ),
      PictureSlide(
        id: 'moses-morning',
        drawing: mosesMorning,
        title: const L10nText('Pjesma slobode', 'A song of freedom'),
        text: const L10nText(
          'U zoru se more vratilo na svoje mjesto i prekrilo faraonovu vojsku. Narod je bio slobodan. Mojsijeva sestra Mirjam uzela je bubanj i svi su zapjevali Bogu.',
          'At dawn the sea came back to its place and covered Pharaoh’s army. The people were free. Moses’ sister Miriam took her tambourine and they all sang to God.',
        ),
        quote: const L10nText(
          'Moja je snaga, moja pjesma – Jahve jer je mojim postao izbaviteljem.',
          'The Lord is my strength and song, and he is become my salvation.',
        ),
        reference: const L10nText('Izlazak 15,2', 'Exodus 15:2'),
        place: const BiblePlace('Exodus', 'Izlazak', 15, 2),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Četrdeset godina pustinje', 'Forty Years in the Desert'),
    when: const L10nText('Oko 1250.–1210. pr. Kr.', 'Around 1250–1210 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'manna',
        drawing: mannaMorning,
        title: const L10nText('Kruh s neba', 'Bread from heaven'),
        text: const L10nText(
          'Sloboda je bila lijepa, a pustinja gladna. Ljudi su počeli žaliti za egipatskim loncima. Tada je ujutro tlo osvanulo bijelo: mana, sitna kao inje. Smjeli su skupiti samo za jedan dan, da se svaki dan iznova pouzdaju u Boga.',
          'Freedom was beautiful, but the desert was hungry. People began to miss the cooking pots of Egypt. Then one morning the ground was white: manna, fine as frost. They were to gather only enough for one day, so that each day they would trust God anew.',
        ),
        quote: const L10nText(
          'To je kruh koji vam je Jahve pribavio za hranu.',
          'This is the bread which the Lord hath given you to eat.',
        ),
        reference: const L10nText('Izlazak 16,15', 'Exodus 16:15'),
        place: const BiblePlace('Exodus', 'Izlazak', 16, 15),
      ),
      PictureSlide(
        id: 'rock-water',
        drawing: waterFromRock,
        title: const L10nText('Voda iz stijene', 'Water from the rock'),
        text: const L10nText(
          'Zatim je ponestalo vode i narod se pobunio. „Je li Gospodin među nama ili nije?” pitali su. Bog je rekao Mojsiju da štapom udari u stijenu. Iz suhog je kamena potekla voda.',
          'Then the water ran out and the people rebelled. “Is the Lord among us or not?” they asked. God told Moses to strike the rock with his staff. From the dry stone water flowed.',
        ),
        quote: const L10nText(
          'Udari po pećini: iz nje će poteći voda, pa neka se narod napije.',
          'Thou shalt smite the rock, and there shall come water out of it, that the people may drink.',
        ),
        reference: const L10nText('Izlazak 17,6', 'Exodus 17:6'),
        place: const BiblePlace('Exodus', 'Izlazak', 17, 6),
      ),
      PictureSlide(
        id: 'sinai',
        drawing: sinaiCommandments,
        title: const L10nText('Deset zapovijedi', 'The Ten Commandments'),
        text: const L10nText(
          'Na gori Sinaju, usred groma i oblaka, Bog je s narodom sklopio savez i dao mu deset riječi za život: ljubi Boga, ne pravi idole, poštuj njegovo ime i dan odmora, poštuj roditelje, ne ubij, ne čini preljuba, ne kradi, ne laži, ne poželi tuđe. Najprije ga je oslobodio, a tek onda dao zapovijedi: da slobodni ostanu slobodni.',
          'On Mount Sinai, amid thunder and cloud, God made a covenant with the people and gave them ten words to live by: love God, make no idols, honour his name and the day of rest, honour your parents, do not kill, do not commit adultery, do not steal, do not lie, do not covet. First he set them free, and only then gave the commandments: so that the free would stay free.',
        ),
        quote: const L10nText(
          'Ja sam Jahve, Bog tvoj, koji sam te izveo iz zemlje egipatske, iz kuće ropstva. Nemoj imati drugih bogova uz mene.',
          'I am the Lord thy God, which have brought thee out of the land of Egypt, out of the house of bondage. Thou shalt have no other gods before me.',
        ),
        reference: const L10nText('Izlazak 20,2–3', 'Exodus 20:2–3'),
        place: const BiblePlace('Exodus', 'Izlazak', 20, 2),
      ),
      PictureSlide(
        id: 'golden-calf',
        drawing: goldenCalf,
        title: const L10nText('Zlatno tele', 'The golden calf'),
        text: const L10nText(
          'Dok je Mojsije četrdeset dana bio na gori, narodu je čekanje dosadilo. Od nakita su izlili zlatno tele i plesali oko njega. Mojsije je u gnjevu razbio ploče, a zatim se vratio Bogu i molio za svoj narod. Bog je oprostio i dao mu nove ploče.',
          'While Moses was on the mountain for forty days, the people grew tired of waiting. They melted their jewellery into a golden calf and danced around it. In his anger Moses broke the tablets, and then he went back to God and pleaded for his people. God forgave them and gave him new tablets.',
        ),
        quote: const L10nText(
          'Brzo su zašli s puta koji sam im odredio.',
          'They have turned aside quickly out of the way which I commanded them.',
        ),
        reference: const L10nText('Izlazak 32,8', 'Exodus 32:8'),
        place: const BiblePlace('Exodus', 'Izlazak', 32, 8),
      ),
      PictureSlide(
        id: 'tabernacle',
        drawing: tabernacle,
        title: const L10nText('Šator sastanka', 'The Tent of Meeting'),
        text: const L10nText(
          'Bog nije htio ostati na gori. Narod mu je načinio šator, a u njemu zlatni Kovčeg saveza s pločama zapovijedi. Kad bi se nad šatorom podigao oblak, svi bi krenuli dalje. Bog je putovao zajedno s njima.',
          'God did not want to stay on the mountain. The people made him a tent, and in it the golden Ark of the Covenant with the tablets of the commandments. Whenever the cloud rose above the tent, they all moved on. God travelled together with them.',
        ),
        quote: const L10nText(
          'Neka mi sagrade Svetište da mogu boraviti među njima.',
          'And let them make me a sanctuary; that I may dwell among them.',
        ),
        reference: const L10nText('Izlazak 25,8', 'Exodus 25:8'),
        place: const BiblePlace('Exodus', 'Izlazak', 25, 8),
      ),
      PictureSlide(
        id: 'bronze-serpent',
        drawing: bronzeSerpent,
        title: const L10nText('Mjedena zmija', 'The bronze serpent'),
        text: const L10nText(
          'Zbog nevjere je put koji traje nekoliko tjedana potrajao četrdeset godina. Kad su na logor navalile zmije otrovnice, Bog je rekao Mojsiju da na stup podigne zmiju od mjedi. Tko bi je pogledao, ostao bi živ. Isus će poslije reći da i on tako mora biti podignut.',
          'Because of their unbelief a journey of a few weeks took forty years. When venomous snakes invaded the camp, God told Moses to raise a serpent of bronze on a pole. Whoever looked at it stayed alive. Later Jesus would say that he too must be lifted up like that.',
        ),
        quote: const L10nText(
          'Mojsije napravi zmiju od mjedi i postavi je na stup. Kad bi koga ujela ljutica, pogledao bi u mjedenu zmiju i ozdravio.',
          'And Moses made a serpent of brass, and put it upon a pole, and it came to pass, that if a serpent had bitten any man, when he beheld the serpent of brass, he lived.',
        ),
        reference: const L10nText('Brojevi 21,9', 'Numbers 21:9'),
        place: const BiblePlace('Numbers', 'Brojevi', 21, 9),
      ),
      PictureSlide(
        id: 'moses-nebo',
        drawing: mosesNebo,
        title: const L10nText(
          'Mojsije gleda obećanu zemlju',
          'Moses sees the promised land',
        ),
        text: const L10nText(
          'Prije smrti Mojsije je narodu ostavio najvažniju zapovijed, koju pobožni Židovi mole svaki dan. Zatim se popeo na goru Nebo i pogledao zemlju u koju sam neće ući. Umro je ondje, a pokopao ga je Bog.',
          'Before he died, Moses left the people the greatest commandment, which devout Jews pray every day. Then he climbed Mount Nebo and looked at the land he would not enter himself. He died there, and God buried him.',
        ),
        quote: const L10nText(
          'Čuj, Izraele! Jahve je Bog naš, Jahve je jedan! Zato ljubi Jahvu, Boga svoga, svim srcem svojim, svom dušom svojom i svom snagom svojom!',
          'Hear, O Israel: The Lord our God is one Lord: And thou shalt love the Lord thy God with all thine heart, and with all thy soul, and with all thy might.',
        ),
        reference: const L10nText('Ponovljeni zakon 6,4–5', 'Deuteronomy 6:4–5'),
        place: const BiblePlace('Deuteronomy', 'Ponovljeni zakon', 6, 4),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('U obećanoj zemlji', 'In the Promised Land'),
    when: const L10nText('Oko 1200.–1050. pr. Kr.', 'Around 1200–1050 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'jordan',
        drawing: jordanCrossing,
        title: const L10nText('Prijelaz preko Jordana', 'Crossing the Jordan'),
        text: const L10nText(
          'Narod je sada vodio Jošua. Rijeka je bila nabujala, ali kad su svećenici s Kovčegom saveza zagazili u vodu, Jordan je stao. Prešli su po suhom, baš kao nekoć preko mora.',
          'Joshua now led the people. The river was in flood, but when the priests with the Ark of the Covenant stepped into the water, the Jordan stood still. They crossed on dry ground, just as they once had crossed the sea.',
        ),
        quote: const L10nText(
          'Ne boj se i ne strahuj, jer kuda god pođeš, s tobom je Jahve, Bog tvoj.',
          'Be strong and of a good courage; be not afraid, neither be thou dismayed: for the Lord thy God is with thee whithersoever thou goest.',
        ),
        reference: const L10nText('Jošua 1,9', 'Joshua 1:9'),
        place: const BiblePlace('Joshua', 'Jošua', 1, 9),
      ),
      PictureSlide(
        id: 'jericho',
        drawing: jerichoFalls,
        title: const L10nText('Zidine Jerihona', 'The walls of Jericho'),
        text: const L10nText(
          'Jerihon je bio zatvoren i čvrst. Umjesto napada, Bog je tražio nešto čudno: šest dana obilaziti grad u tišini, a sedmoga dana sedam puta, uz rogove i poklik. Zidine su se srušile. Jošua je zatim zemlju podijelio među dvanaest plemena.',
          'Jericho was shut tight and strong. Instead of an attack God asked for something strange: to walk around the city in silence for six days, and on the seventh day seven times, with horns and a shout. The walls fell down. Joshua then divided the land among the twelve tribes.',
        ),
        quote: const L10nText(
          'Kada se zaori glas truba i bojni povici naroda, padoše bedemi.',
          'The people shouted with a great shout, that the wall fell down flat.',
        ),
        reference: const L10nText('Jošua 6,20', 'Joshua 6:20'),
        place: const BiblePlace('Joshua', 'Jošua', 6, 20),
      ),
      PictureSlide(
        id: 'deborah',
        drawing: deborahPalm,
        title: const L10nText('Debora pod palmom', 'Deborah under the palm'),
        text: const L10nText(
          'Narod je stalno zaboravljao Boga, padao u ruke neprijatelja i onda ga zazivao, a Bog bi mu poslao suca, vođu i izbavitelja. Debora je bila prorokinja i sudila je pod palmom. Kad se vojskovođa Barak bojao, ona ga je ohrabrila i pošla s njim.',
          'Again and again the people forgot God, fell into the hands of enemies and then cried out to him, and God would send a judge, a leader and deliverer. Deborah was a prophetess and gave judgment under a palm tree. When Barak, the commander, was afraid, she gave him courage and went with him.',
        ),
        quote: const L10nText(
          'Ustani, evo dana kada će Jahve predati Siseru u tvoje ruke! Sam Jahve ide pred tobom!',
          'Up; for this is the day in which the Lord hath delivered Sisera into thine hand: is not the Lord gone out before thee?',
        ),
        reference: const L10nText('Suci 4,14', 'Judges 4:14'),
        place: const BiblePlace('Judges', 'Suci', 4, 14),
      ),
      PictureSlide(
        id: 'gideon',
        drawing: gideonTorches,
        title: const L10nText('Gideonovih tri stotine', 'Gideon’s three hundred'),
        text: const L10nText(
          'Gideon je za sebe mislio da je najmanji u najslabijoj obitelji. Skupio je trideset i dvije tisuće ljudi, a Bog mu je ostavio samo tri stotine, da se nitko ne hvali svojom snagom. Noću su razbili vrčeve, podigli baklje i zatrubili, i golema je vojska pobjegla.',
          'Gideon thought himself the least in the weakest family. He gathered thirty-two thousand men, and God left him only three hundred, so that no one could boast of his own strength. By night they broke their jars, raised their torches and blew their horns, and a huge army fled.',
        ),
        quote: const L10nText(
          'Lijevom rukom držahu luči, a desnom rogove da trube i udariše vikati: „Za Jahvu i Gideona!”',
          'And held the lamps in their left hands, and the trumpets in their right hands to blow withal: and they cried, The sword of the Lord, and of Gideon.',
        ),
        reference: const L10nText('Suci 7,20', 'Judges 7:20'),
        place: const BiblePlace('Judges', 'Suci', 7, 20),
      ),
      PictureSlide(
        id: 'samson',
        drawing: samsonPillars,
        title: const L10nText('Samson među stupovima', 'Samson between the pillars'),
        text: const L10nText(
          'Samson je bio strašno jak, ali je slabo čuvao svoje srce. Odao je Dalili tajnu svoje kose. Filistejci su ga ošišali, oslijepili i doveli da im se rugaju. Tada je posljednji put zazvao Boga, odgurnuo stupove i srušio dvoranu na njih i na sebe.',
          'Samson was terribly strong, but he guarded his heart badly. He told Delilah the secret of his hair. The Philistines cut it, blinded him and brought him out to mock him. Then he called on God one last time, pushed the pillars apart and brought the hall down on them and on himself.',
        ),
        quote: const L10nText(
          'Gospodine Jahve, spomeni me se i samo mi još sada podaj snagu.',
          'O Lord God, remember me, I pray thee, and strengthen me, I pray thee, only this once.',
        ),
        reference: const L10nText('Suci 16,28', 'Judges 16:28'),
        place: const BiblePlace('Judges', 'Suci', 16, 28),
      ),
      PictureSlide(
        id: 'ruth',
        drawing: ruthGleaning,
        title: const L10nText('Ruta', 'Ruth'),
        text: const L10nText(
          'Ruta je bila strankinja i mlada udovica. Mogla se vratiti svojima, ali nije htjela ostaviti staru svekrvu Noemi. U Betlehemu je skupljala klasje za žeteocima, i vlasnik polja, dobri Boaz, uzeo ju je za ženu. Postala je prabaka kralja Davida.',
          'Ruth was a foreigner and a young widow. She could have gone back to her own people, but she would not leave her old mother-in-law Naomi. In Bethlehem she gathered ears of grain behind the reapers, and the owner of the field, good Boaz, married her. She became the great-grandmother of King David.',
        ),
        quote: const L10nText(
          'Kamo ti ideš, idem i ja i gdje se ti nastaniš, nastanit ću se i ja; tvoj narod moj je narod i tvoj Bog moj je Bog.',
          'Whither thou goest, I will go; and where thou lodgest, I will lodge: thy people shall be my people, and thy God my God.',
        ),
        reference: const L10nText('Ruta 1,16', 'Ruth 1:16'),
        place: const BiblePlace('Ruth', 'Ruta', 1, 16),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Prvi kralj', 'The First King'),
    when: const L10nText('Oko 1050.–1010. pr. Kr.', 'Around 1050–1010 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'samuel',
        drawing: samuelCalled,
        title: const L10nText(
          'Govori, sluga tvoj sluša',
          'Speak, your servant is listening',
        ),
        text: const L10nText(
          'Ana dugo nije mogla imati djece. Kad je izmolila Samuela, dala ga je da služi u svetištu. Jedne noći dječak je čuo svoje ime i triput otrčao starom svećeniku Eliju, misleći da ga on zove. A zvao ga je Bog.',
          'For a long time Hannah could not have children. When her prayer was answered with Samuel, she gave him to serve in the sanctuary. One night the boy heard his name and ran three times to the old priest Eli, thinking he had called. But it was God who was calling.',
        ),
        quote: const L10nText(
          'I dođe Jahve i stade i zovnu kao prije: „Samuele! Samuele!” A Samuel odgovori: „Govori, sluga tvoj sluša.”',
          'And the Lord came, and stood, and called as at other times, Samuel, Samuel. Then Samuel answered, Speak; for thy servant heareth.',
        ),
        reference: const L10nText('1 Samuel 3,10', '1 Samuel 3:10'),
        place: const BiblePlace('1 Samuel', '1 Samuel', 3, 10),
      ),
      PictureSlide(
        id: 'saul',
        drawing: saulAnointed,
        title: const L10nText('Narod traži kralja', 'The people want a king'),
        text: const L10nText(
          'Samuel je postao prorok i sudac, a narod je htio kralja, kao što ga imaju drugi. Samuel ih je upozorio da će im kralj uzimati polja, sinove i kćeri. Ostali su pri svome, pa je pomazao Šaula, visokog i naočitog. Počeo je dobro, ali je s vremenom slušao sebe, a ne Boga.',
          'Samuel became a prophet and judge, but the people wanted a king like everyone else had. Samuel warned them that a king would take their fields, their sons and their daughters. They insisted, so he anointed Saul, tall and handsome. He began well, but in time he listened to himself and not to God.',
        ),
        quote: const L10nText(
          'Poslušaj glas naroda u svemu što od tebe traži, jer nisu odbacili tebe, nego su odbacili mene, ne želeći da ja kraljujem nad njima.',
          'They have not rejected thee, but they have rejected me, that I should not reign over them.',
        ),
        reference: const L10nText('1 Samuel 8,7', '1 Samuel 8:7'),
        place: const BiblePlace('1 Samuel', '1 Samuel', 8, 7),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Kralj David', 'King David'),
    when: const L10nText('Oko 1010.–970. pr. Kr.', 'Around 1010–970 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'david-flock',
        drawing: davidFlock,
        title: const L10nText('Pastir iz Betlehema', 'The shepherd from Bethlehem'),
        text: const L10nText(
          'David je bio najmlađi od osmero braće. Dok su stariji išli u rat, on je kod Betlehema čuvao očeve ovce i svirao na harfi. Štitio ih je i od lava i od medvjeda.',
          'David was the youngest of eight brothers. While the older ones went to war, he looked after his father’s sheep near Bethlehem and played the harp. He guarded them from the lion and from the bear.',
        ),
        quote: const L10nText(
          'Ostao je još najmlađi, on je na paši, za stadom.',
          'There remaineth yet the youngest, and, behold, he keepeth the sheep.',
        ),
        reference: const L10nText('1 Samuel 16,11', '1 Samuel 16:11'),
        place: const BiblePlace('1 Samuel', '1 Samuel', 16, 11),
      ),
      PictureSlide(
        id: 'david-anointed',
        drawing: davidAnointed,
        title: const L10nText('Bog gleda u srce', 'God looks at the heart'),
        text: const L10nText(
          'Bog je Samuela poslao Jišaju da pomaže novoga kralja. Pred njega je izašlo sedam jakih sinova, i nijedan nije bio pravi. Najmlađega se otac nije ni sjetio pozvati. Upravo njega, Davida, Bog je izabrao.',
          'God sent Samuel to Jesse to anoint a new king. Seven strong sons came before him, and none was the right one. Their father had not even thought of calling the youngest. It was he, David, whom God had chosen.',
        ),
        quote: const L10nText(
          'Čovjek gleda na oči, a Jahve gleda što je u srcu.',
          'Man looketh on the outward appearance, but the Lord looketh on the heart.',
        ),
        reference: const L10nText('1 Samuel 16,7', '1 Samuel 16:7'),
        place: const BiblePlace('1 Samuel', '1 Samuel', 16, 7),
      ),
      PictureSlide(
        id: 'david-giant',
        drawing: davidGiant,
        title: const L10nText('Div Golijat', 'The giant Goliath'),
        text: const L10nText(
          'U neprijateljskoj vojsci bio je div Golijat, sav u mjedi. „Dajte mi čovjeka da se borimo!” vikao je svaki dan. Svi su se bojali, čak i kralj Šaul.',
          'In the enemy army there was a giant, Goliath, all in bronze. “Give me a man to fight!” he shouted every day. Everyone was afraid, even King Saul.',
        ),
        quote: const L10nText(
          'Iz filistejskih redova izađe jedan izazivač. Zvao se Golijat, a bio je iz Gata. Visok bijaše šest lakata i jedan pedalj.',
          'And there went out a champion out of the camp of the Philistines, named Goliath, of Gath, whose height was six cubits and a span.',
        ),
        reference: const L10nText('1 Samuel 17,4', '1 Samuel 17:4'),
        place: const BiblePlace('1 Samuel', '1 Samuel', 17, 4),
      ),
      PictureSlide(
        id: 'david-stones',
        drawing: davidStones,
        title: const L10nText('Pet kamenova', 'Five stones'),
        text: const L10nText(
          'David se javio. Kralj mu je dao svoj oklop, ali bio mu je pretežak. Skinuo ga je i u potoku izabrao pet glatkih kamenova.',
          'David stepped forward. The king gave him his own armour, but it was too heavy. He took it off and chose five smooth stones from the stream.',
        ),
        quote: const L10nText(
          'Jahve koji me izbavio iz lavlje pandže i medvjeđe šape izbavit će me i iz ruku toga Filistejca.',
          'The Lord that delivered me out of the paw of the lion, and out of the paw of the bear, he will deliver me out of the hand of this Philistine.',
        ),
        reference: const L10nText('1 Samuel 17,37', '1 Samuel 17:37'),
        place: const BiblePlace('1 Samuel', '1 Samuel', 17, 37),
      ),
      PictureSlide(
        id: 'david-sling',
        drawing: davidSling,
        title: const L10nText('U ime Gospodnje', 'In the name of the Lord'),
        text: const L10nText(
          'Golijat se rugao dječaku sa štapom. David se nije dao zastrašiti. Potrčao je prema njemu, zavrtio praćku, i kamen je poletio.',
          'Goliath mocked the boy with a stick. David would not be frightened. He ran towards him, whirled his sling, and the stone flew.',
        ),
        quote: const L10nText(
          'Ti ideš na me mačem, kopljem i sulicom, a ja idem na te u ime Jahve Sebaota.',
          'Thou comest to me with a sword, and with a spear, and with a shield: but I come to thee in the name of the Lord of hosts.',
        ),
        reference: const L10nText('1 Samuel 17,45', '1 Samuel 17:45'),
        place: const BiblePlace('1 Samuel', '1 Samuel', 17, 45),
      ),
      PictureSlide(
        id: 'david-victory',
        drawing: davidVictory,
        title: const L10nText('Pobjeda bez mača', 'Victory without a sword'),
        text: const L10nText(
          'Jedan je kamen bio dovoljan. Div je pao, a dječak je stajao, bez mača u ruci. Svi su vidjeli da Bogu ne trebaju ni oklop ni velika snaga.',
          'One stone was enough. The giant fell and the boy stood there, with no sword in his hand. Everyone saw that God needs neither armour nor great strength.',
        ),
        quote: const L10nText(
          'Jahve ne daje pobjedu mačem ni kopljem, jer je Jahve gospodar bitke.',
          'The Lord saveth not with sword and spear: for the battle is the Lord’s.',
        ),
        reference: const L10nText('1 Samuel 17,47', '1 Samuel 17:47'),
        place: const BiblePlace('1 Samuel', '1 Samuel', 17, 47),
      ),
      PictureSlide(
        id: 'david-dances',
        drawing: davidDances,
        title: const L10nText(
          'David pleše pred Kovčegom',
          'David dances before the Ark',
        ),
        text: const L10nText(
          'Nakon Šaulove smrti David je postao kralj, osvojio Jeruzalem i donio u nj Kovčeg saveza. Plesao je pred njim iz sve snage, ne mareći što će ljudi reći. Bog mu je obećao potomka čije kraljevstvo neće imati kraja. Zato će Isusa zvati Sinom Davidovim.',
          'After Saul’s death David became king, took Jerusalem and brought the Ark of the Covenant there. He danced before it with all his might, not caring what people would say. God promised him a descendant whose kingdom would have no end. That is why Jesus would be called Son of David.',
        ),
        quote: const L10nText(
          'Tvoja će kuća i tvoje kraljevstvo trajati dovijeka preda mnom, tvoje će prijestolje čvrsto stajati zasvagda.',
          'And thine house and thy kingdom shall be established for ever before thee: thy throne shall be established for ever.',
        ),
        reference: const L10nText('2 Samuel 7,16', '2 Samuel 7:16'),
        place: const BiblePlace('2 Samuel', '2 Samuel', 7, 16),
      ),
      PictureSlide(
        id: 'david-repents',
        drawing: davidRepents,
        title: const L10nText('Kralj koji se pokajao', 'The king who repented'),
        text: const L10nText(
          'David je uzeo Bat-Šebu, ženu svoga vojnika Urije, a njega dao poslati u smrt. Prorok Natan ispričao mu je priču o bogatašu koji je siromahu uzeo jedinu ovcu. „Taj zaslužuje smrt!” planuo je David. „Ti si taj čovjek”, rekao je Natan. Kralj se nije branio, nego je priznao i pokajao se. Predaja mu pripisuje Psalam 51, molitvu pokajnika.',
          'David took Bathsheba, the wife of his soldier Uriah, and had him sent to his death. The prophet Nathan told him a story of a rich man who took a poor man’s only lamb. “That man deserves to die!” David burst out. “You are the man,” said Nathan. The king did not defend himself, but confessed and repented. Tradition gives him Psalm 51, the prayer of those who repent.',
        ),
        quote: const L10nText(
          'Čisto srce stvori mi, Bože, i duh postojan obnovi u meni!',
          'Create in me a clean heart, O God; and renew a right spirit within me.',
        ),
        reference: const L10nText('Psalam 51,12', 'Psalm 51:10'),
        place: const BiblePlace('Psalms', 'Psalmi', 51, 10, 51, 12),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Psalmi, molitve naroda', 'Psalms, the People’s Prayers'),
    when: const L10nText(
      'Pisani od Davida do povratka iz Babilona',
      'Written from David to the return from Babylon',
    ),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'psalm-1',
        drawing: psalmTree,
        title: const L10nText(
          'Psalam 1: Stablo uz vodu',
          'Psalm 1: A tree by the water',
        ),
        text: const L10nText(
          'Psalama ima sto pedeset. To su pjesme i molitve za svaki dan: za radost, strah, ljutnju, zahvalu. Prvi psalam stoji kao vrata. Tko se svakodnevno hrani Božjom riječi, nalik je na stablo koje i u suši ima odakle piti.',
          'There are a hundred and fifty psalms. They are songs and prayers for every day: for joy, fear, anger, thanks. The first psalm stands like a door. Whoever feeds on the word of God each day is like a tree that has water even in a drought.',
        ),
        quote: const L10nText(
          'On je k’o stablo zasađeno pokraj voda tekućica što u svoje vrijeme plod donosi; lišće mu nikad ne vene, sve što radi dobrim urodi.',
          'And he shall be like a tree planted by the rivers of water, that bringeth forth his fruit in his season; his leaf also shall not wither; and whatsoever he doeth shall prosper.',
        ),
        reference: const L10nText('Psalam 1,3', 'Psalm 1:3'),
        place: const BiblePlace('Psalms', 'Psalmi', 1, 3),
      ),
      PictureSlide(
        id: 'psalm-8',
        drawing: psalmHeavens,
        title: const L10nText('Psalam 8: Što je čovjek?', 'Psalm 8: What is man?'),
        text: const L10nText(
          'Pod zvjezdanim nebom čovjek se osjeti sasvim malen. Ovaj se psalam tomu ne tuži, nego se čudi: Bog koji je stvorio sve to misli baš na mene.',
          'Under a starry sky a person feels very small. This psalm does not complain about that but marvels: the God who made all this thinks of me.',
        ),
        quote: const L10nText(
          'Gledam ti nebesa, djelo prstiju tvojih, mjesec i zvijezde što ih učvrsti – pa što je čovjek da ga se spominješ, sin čovječji te ga pohodiš?',
          'When I consider thy heavens, the work of thy fingers, the moon and the stars, which thou hast ordained; What is man, that thou art mindful of him? and the son of man, that thou visitest him?',
        ),
        reference: const L10nText('Psalam 8,4–5', 'Psalm 8:3–4'),
        place: const BiblePlace('Psalms', 'Psalmi', 8, 3, 8, 4),
      ),
      PictureSlide(
        id: 'psalm-23',
        drawing: psalmShepherd,
        title: const L10nText(
          'Psalam 23: Gospodin je pastir moj',
          'Psalm 23: The Lord is my shepherd',
        ),
        text: const L10nText(
          'Najpoznatiji psalam nastao je iz iskustva pastira. Ne obećava da neće biti tamnih dolina. Obećava da u njima nismo sami.',
          'The best known psalm grew out of a shepherd’s life. It does not promise that there will be no dark valleys. It promises that we are not alone in them.',
        ),
        quote: const L10nText(
          'Jahve je pastir moj: ni u čem ja ne oskudijevam … Pa da mi je i dolinom smrti proći, zla se ne bojim, jer si ti sa mnom.',
          'The Lord is my shepherd; I shall not want … Yea, though I walk through the valley of the shadow of death, I will fear no evil: for thou art with me.',
        ),
        reference: const L10nText('Psalam 23,1–4', 'Psalm 23:1–4'),
        place: const BiblePlace('Psalms', 'Psalmi', 23, 1),
      ),
      PictureSlide(
        id: 'psalm-42',
        drawing: psalmDeer,
        title: const L10nText('Psalam 42: Žeđ za Bogom', 'Psalm 42: Thirst for God'),
        text: const L10nText(
          'Netko daleko od kuće i od Hrama priznaje da mu je duša suha i potištena. Ne glumi da je sve dobro. Ali svojoj duši govori: „U Boga se uzdaj.” I to je molitva.',
          'Someone far from home and from the Temple admits that his soul is dry and downcast. He does not pretend all is well. But he tells his soul: “Hope in God.” That too is prayer.',
        ),
        quote: const L10nText(
          'Kao što košuta žudi za izvor-vodom, tako duša moja čezne, Bože, za tobom.',
          'As the hart panteth after the water brooks, so panteth my soul after thee, O God.',
        ),
        reference: const L10nText('Psalam 42,2', 'Psalm 42:1'),
        place: const BiblePlace('Psalms', 'Psalmi', 42, 1, 42, 2),
      ),
      PictureSlide(
        id: 'psalm-91',
        drawing: psalmWings,
        title: const L10nText(
          'Psalam 91: Pod njegovim krilima',
          'Psalm 91: Under his wings',
        ),
        text: const L10nText(
          'Kao što ptica raširi krila nad mladima, tako Bog štiti onoga tko se skloni k njemu. Ovaj se psalam stoljećima moli navečer, prije spavanja.',
          'As a bird spreads its wings over its young, so God shelters whoever takes refuge in him. For centuries this psalm has been prayed at night, before sleep.',
        ),
        quote: const L10nText(
          'Svojim će te krilima zaštititi i pod njegova ćeš se krila skloniti: Vjernost je njegova štit i obrana!',
          'He shall cover thee with his feathers, and under his wings shalt thou trust: his truth shall be thy shield and buckler.',
        ),
        reference: const L10nText('Psalam 91,4', 'Psalm 91:4'),
        place: const BiblePlace('Psalms', 'Psalmi', 91, 4),
      ),
      PictureSlide(
        id: 'psalm-121',
        drawing: psalmMountains,
        title: const L10nText(
          'Psalam 121: Odakle će mi doći pomoć?',
          'Psalm 121: Where will my help come from?',
        ),
        text: const L10nText(
          'Ovo su pjevali hodočasnici na putu u Jeruzalem. Cesta je bila duga i opasna, brda puna razbojnika. A oni su gledali još više od brda.',
          'Pilgrims sang this on the way to Jerusalem. The road was long and dangerous, the hills full of robbers. But they looked higher than the hills.',
        ),
        quote: const L10nText(
          'K brdima oči svoje uzdižem: odakle će mi doći pomoć? Pomoć je moja od Jahve koji stvori nebo i zemlju.',
          'I will lift up mine eyes unto the hills, from whence cometh my help. My help cometh from the Lord, which made heaven and earth.',
        ),
        reference: const L10nText('Psalam 121,1–2', 'Psalm 121:1–2'),
        place: const BiblePlace('Psalms', 'Psalmi', 121, 1),
      ),
      PictureSlide(
        id: 'psalm-139',
        drawing: psalmKnown,
        title: const L10nText('Psalam 139: Ti me poznaješ', 'Psalm 139: You know me'),
        text: const L10nText(
          'Bog zna kad sjednem i kad ustanem, i zna riječ prije nego što je izgovorim. To bi moglo plašiti, ali psalmist se raduje: onaj koji me tako poznaje, isti je onaj koji me s ljubavlju stvorio.',
          'God knows when I sit and when I rise, and he knows a word before I say it. That could be frightening, but the psalmist is glad: the one who knows me so well is the one who made me with love.',
        ),
        quote: const L10nText(
          'Hvala ti što sam stvoren tako čudesno, što su djela tvoja predivna.',
          'I will praise thee; for I am fearfully and wonderfully made: marvellous are thy works.',
        ),
        reference: const L10nText('Psalam 139,14', 'Psalm 139:14'),
        place: const BiblePlace('Psalms', 'Psalmi', 139, 14),
      ),
      PictureSlide(
        id: 'psalm-150',
        drawing: psalmPraise,
        title: const L10nText(
          'Psalam 150: Sve što diše',
          'Psalm 150: Everything that breathes',
        ),
        text: const L10nText(
          'Knjiga psalama prolazi kroz suze, pitanja i strah, a završava čistom hvalom. U zadnjem psalmu sviraju svi: rog, harfa, bubanj, frula i cimbali.',
          'The book of Psalms goes through tears, questions and fear, and ends in pure praise. In the last psalm everyone plays: horn, harp, drum, pipe and cymbals.',
        ),
        quote: const L10nText(
          'Sve što god diše Jahvu neka slavi! Aleluja!',
          'Let every thing that hath breath praise the Lord. Praise ye the Lord.',
        ),
        reference: const L10nText('Psalam 150,5', 'Psalm 150:6'),
        place: const BiblePlace('Psalms', 'Psalmi', 150, 6, 150, 5),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Salomon i mudrost', 'Solomon and Wisdom'),
    when: const L10nText('Oko 970.–930. pr. Kr.', 'Around 970–930 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'solomon-judges',
        drawing: solomonJudges,
        title: const L10nText('Salomonov sud', 'The judgment of Solomon'),
        text: const L10nText(
          'Bog je mladom kralju Salomonu ponudio što god želi, a on je zatražio mudro srce. Uskoro su pred njega došle dvije žene i svađale se čije je dijete. „Rasijecite ga”, rekao je, i prava se majka odmah odrekla djeteta samo da ostane živo. Tako se vidjelo čije je.',
          'God offered young King Solomon anything he wanted, and he asked for a wise heart. Soon two women came before him, arguing whose child it was. “Cut him in two,” he said, and the true mother at once gave the child up so that he might live. So it was clear whose he was.',
        ),
        quote: const L10nText(
          'Podaj svome sluzi pronicavo srce da može suditi tvom narodu, razlikovati dobro od zla.',
          'Give therefore thy servant an understanding heart to judge thy people, that I may discern between good and bad.',
        ),
        reference: const L10nText('1 Kraljevi 3,9', '1 Kings 3:9'),
        place: const BiblePlace('1 Kings', '1 Kraljevi', 3, 9),
      ),
      PictureSlide(
        id: 'solomon-temple',
        drawing: solomonTemple,
        title: const L10nText('Hram u Jeruzalemu', 'The Temple in Jerusalem'),
        text: const L10nText(
          'Salomon je sedam godina gradio Hram od kamena, cedra i zlata i u nj unio Kovčeg saveza. Ipak je na posveti molio ponizno: znao je da Bog ne stane ni u jednu građevinu.',
          'Solomon spent seven years building the Temple of stone, cedar and gold, and brought the Ark of the Covenant into it. Yet at its dedication he prayed humbly: he knew that no building can hold God.',
        ),
        quote: const L10nText(
          'Ta nebesa ni nebesa nad nebesima ne mogu ga obuhvatiti, a kamoli ovaj Dom što sam ga sagradio!',
          'Behold, the heaven and heaven of heavens cannot contain thee; how much less this house that I have builded?',
        ),
        reference: const L10nText('1 Kraljevi 8,27', '1 Kings 8:27'),
        place: const BiblePlace('1 Kings', '1 Kraljevi', 8, 27),
      ),
      PictureSlide(
        id: 'wisdom',
        drawing: wisdomTeacher,
        title: const L10nText('Mudre izreke', 'Proverbs'),
        text: const L10nText(
          'Izrael je mudrost skupljao u knjige: Mudre izreke uče kako živjeti, Propovjednik pita što u životu uopće ima smisla, a Pjesma nad pjesmama slavi ljubav muškarca i žene. Mudrost u Bibliji nije velika pamet, nego život s Bogom u malim, svakodnevnim odlukama.',
          'Israel gathered its wisdom into books: Proverbs teaches how to live, Ecclesiastes asks what in life has meaning at all, and the Song of Songs celebrates the love of man and woman. In the Bible wisdom is not cleverness but life with God in small, daily choices.',
        ),
        quote: const L10nText(
          'Uzdaj se u Jahvu svim srcem i ne oslanjaj se na vlastiti razbor. Misli na nj na svim svojim putovima i on će ispraviti tvoje staze.',
          'Trust in the Lord with all thine heart; and lean not unto thine own understanding. In all thy ways acknowledge him, and he shall direct thy paths.',
        ),
        reference: const L10nText('Mudre izreke 3,5–6', 'Proverbs 3:5–6'),
        place: const BiblePlace('Proverbs', 'Mudre izreke', 3, 5),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Job', 'Job'),
    when: const L10nText('Knjiga mudrosti', 'A book of wisdom'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'job-ashes',
        drawing: jobInAshes,
        title: const L10nText(
          'Zašto pravednik trpi?',
          'Why do the righteous suffer?',
        ),
        text: const L10nText(
          'Job je bio dobar čovjek i u jednom je danu izgubio imanje i djecu, a zatim i zdravlje. Prijatelji su ga uvjeravali da je sigurno nešto skrivio. Job to nije prihvatio. Plakao je, svađao se s Bogom i pitao zašto, ali se od njega nije okrenuo.',
          'Job was a good man, and in one day he lost his wealth and his children, and then his health. His friends insisted he must have done something wrong. Job would not accept it. He wept, argued with God and asked why, but he did not turn away from him.',
        ),
        quote: const L10nText(
          'Jahve dao, Jahve oduzeo! Blagoslovljeno ime Jahvino!',
          'The Lord gave, and the Lord hath taken away; blessed be the name of the Lord.',
        ),
        reference: const L10nText('Job 1,21', 'Job 1:21'),
        place: const BiblePlace('Job', 'Job', 1, 21),
      ),
      PictureSlide(
        id: 'job-whirlwind',
        drawing: jobWhirlwind,
        title: const L10nText(
          'Bog odgovara iz vihora',
          'God answers from the whirlwind',
        ),
        text: const L10nText(
          'Na kraju je Bog progovorio. Nije objasnio patnju, nego je Jobu pokazao zvijezde, more i divlje životinje, svijet mnogo veći od njegovih pitanja. A prijateljima je rekao da nisu govorili ispravno. Jobu je bilo dovoljno što se susreo s Bogom.',
          'In the end God spoke. He did not explain suffering, but showed Job the stars, the sea and the wild animals, a world far greater than his questions. And he told the friends that they had not spoken rightly. For Job it was enough that he had met God.',
        ),
        quote: const L10nText(
          'Po čuvenju tek poznavah te dosad, ali sada te oči moje vidješe.',
          'I have heard of thee by the hearing of the ear: but now mine eye seeth thee.',
        ),
        reference: const L10nText('Job 42,5', 'Job 42:5'),
        place: const BiblePlace('Job', 'Job', 42, 5),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText(
      'Ilija i podijeljeno kraljevstvo',
      'Elijah and the Divided Kingdom',
    ),
    when: const L10nText('Oko 930.–800. pr. Kr.', 'Around 930–800 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'kingdom-divided',
        drawing: kingdomDivided,
        title: const L10nText('Dva kraljevstva', 'Two kingdoms'),
        text: const L10nText(
          'Salomon je pod starost dopustio strane bogove, a narod je teretio porezima. Njegov je sin zaprijetio još težim jarmom, i deset se plemena odcijepilo. Tako su nastala dva kraljevstva: Izrael na sjeveru i Juda s Jeruzalemom na jugu.',
          'In his old age Solomon let in foreign gods and burdened the people with taxes. His son threatened an even heavier yoke, and ten tribes broke away. So there were two kingdoms: Israel in the north, and Judah with Jerusalem in the south.',
        ),
        quote: const L10nText(
          'Kakav dio mi imamo s Davidom? … U šatore, Izraele!',
          'What portion have we in David? … To your tents, O Israel.',
        ),
        reference: const L10nText('1 Kraljevi 12,16', '1 Kings 12:16'),
        place: const BiblePlace('1 Kings', '1 Kraljevi', 12, 16),
      ),
      PictureSlide(
        id: 'elijah-ravens',
        drawing: elijahRavens,
        title: const L10nText('Iliju hrane gavrani', 'Ravens feed Elijah'),
        text: const L10nText(
          'Kralj Ahab i kraljica Izebela uveli su u Izrael štovanje Baala. Prorok Ilija najavio je sušu i morao se skriti kraj potoka. Ondje su mu gavrani donosili hranu. Poslije ga je hranila siromašna udovica, a brašno u njezinu ćupu nije nestajalo.',
          'King Ahab and Queen Jezebel brought the worship of Baal into Israel. The prophet Elijah announced a drought and had to hide by a stream. There ravens brought him food. Later a poor widow fed him, and the flour in her jar never ran out.',
        ),
        quote: const L10nText(
          'Gavrani su mu jutrom donosili kruha, a večerom mesa; iz potoka je pio.',
          'And the ravens brought him bread and flesh in the morning, and bread and flesh in the evening; and he drank of the brook.',
        ),
        reference: const L10nText('1 Kraljevi 17,6', '1 Kings 17:6'),
        place: const BiblePlace('1 Kings', '1 Kraljevi', 17, 6),
      ),
      PictureSlide(
        id: 'elijah-carmel',
        drawing: elijahCarmel,
        title: const L10nText('Oganj na Karmelu', 'Fire on Mount Carmel'),
        text: const L10nText(
          'Ilija je sam stao protiv četiri stotine i pedeset Baalovih proroka. Oni su cijeli dan zazivali svoga boga, i ništa. Ilija je svoj žrtvenik još i polio vodom, a zatim kratko pomolio. S neba je pao oganj, a poslije je napokon došla i kiša.',
          'Elijah stood alone against four hundred and fifty prophets of Baal. All day they called on their god, and nothing happened. Elijah even poured water over his altar and then said a short prayer. Fire fell from heaven, and afterwards the rain came at last.',
        ),
        quote: const L10nText(
          'Sav narod se uplaši, ljudi padoše ničice i rekoše: „Jahve je Bog! Jahve je Bog!”',
          'And when all the people saw it, they fell on their faces: and they said, The Lord, he is the God; the Lord, he is the God.',
        ),
        reference: const L10nText('1 Kraljevi 18,39', '1 Kings 18:39'),
        place: const BiblePlace('1 Kings', '1 Kraljevi', 18, 39),
      ),
      PictureSlide(
        id: 'elijah-horeb',
        drawing: elijahHoreb,
        title: const L10nText('Šapat laganog lahora', 'A still small voice'),
        text: const L10nText(
          'Kraljica je zaprijetila Iliji smrću i on je pobjegao u pustinju, umoran od svega. Bog ga je najprije nahranio i pustio da se naspava. Zatim mu je na Horebu prošao mimo. Nije bio ni u vihoru, ni u potresu, ni u ognju, nego u tišini.',
          'The queen threatened Elijah with death and he fled into the desert, tired of everything. First God fed him and let him sleep. Then he passed by him on Horeb. He was not in the wind, nor in the earthquake, nor in the fire, but in the quiet.',
        ),
        quote: const L10nText(
          'Poslije potresa bio je oganj, ali Jahve nije bio u ognju; poslije ognja šapat laganog i blagog lahora.',
          'And after the earthquake a fire; but the Lord was not in the fire: and after the fire a still small voice.',
        ),
        reference: const L10nText('1 Kraljevi 19,12', '1 Kings 19:12'),
        place: const BiblePlace('1 Kings', '1 Kraljevi', 19, 12),
      ),
      PictureSlide(
        id: 'elijah-chariot',
        drawing: elijahChariot,
        title: const L10nText('Ognjena kola', 'The chariot of fire'),
        text: const L10nText(
          'Ilija je svoga nasljednika Elizeja našao za plugom i bacio na nj svoj plašt. Kad je došao kraj, Elizej ga nije htio ostaviti. Rastavila su ih ognjena kola, i Ilija je u vihoru uzet na nebo, a njegov je plašt ostao učeniku.',
          'Elijah had found his successor Elisha behind a plough and thrown his cloak over him. When the end came, Elisha would not leave him. A chariot of fire parted them, and Elijah was taken up to heaven in a whirlwind, and his cloak was left to his disciple.',
        ),
        quote: const L10nText(
          'I dok su tako išli i razgovarali, gle: ognjena kola i ognjeni konji stadoše među njih i Ilija u vihoru uziđe na nebo.',
          'And it came to pass, as they still went on, and talked, that, behold, there appeared a chariot of fire, and horses of fire, and parted them both asunder; and Elijah went up by a whirlwind into heaven.',
        ),
        reference: const L10nText('2 Kraljevi 2,11', '2 Kings 2:11'),
        place: const BiblePlace('2 Kings', '2 Kraljevi', 2, 11),
      ),
      PictureSlide(
        id: 'naaman',
        drawing: naamanJordan,
        title: const L10nText('Naaman u Jordanu', 'Naaman in the Jordan'),
        text: const L10nText(
          'Naaman, vojskovođa stranog kralja, imao je gubu. Mlada mu je zarobljena sluškinja savjetovala da pođe Elizeju. Prorok mu je poručio samo da se sedam puta okupa u Jordanu. Naaman se uvrijedio jer je bilo prejednostavno. Ipak je poslušao i ozdravio.',
          'Naaman, the commander of a foreign king, had leprosy. A young captive servant girl advised him to go to Elisha. The prophet merely sent word that he should wash seven times in the Jordan. Naaman was offended because it was too simple. But he obeyed and was healed.',
        ),
        quote: const L10nText(
          'Siđe, opra se sedam puta u Jordanu, prema riječi čovjeka Božjega; i tijelo mu posta opet kao u malog djeteta.',
          'Then went he down, and dipped himself seven times in Jordan, according to the saying of the man of God: and his flesh came again like unto the flesh of a little child, and he was clean.',
        ),
        reference: const L10nText('2 Kraljevi 5,14', '2 Kings 5:14'),
        place: const BiblePlace('2 Kings', '2 Kraljevi', 5, 14),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Jona', 'Jonah'),
    when: const L10nText(
      'Prorok iz 8. stoljeća pr. Kr.',
      'A prophet of the 8th century BC',
    ),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'jonah-harbour',
        drawing: jonahHarbour,
        title: const L10nText('Prorok koji bježi', 'The prophet who ran away'),
        text: const L10nText(
          'Bog je rekao Joni: „Idi u Ninivu i opomeni taj grad.” Ali Niniva je bila grad neprijatelja, i Jona nije htio. Otišao je u luku i ukrcao se na lađu koja je plovila na drugu stranu.',
          'God told Jonah: “Go to Nineveh and warn that city.” But Nineveh was the city of the enemy, and Jonah did not want to. He went to the harbour and boarded a ship sailing the other way.',
        ),
        quote: const L10nText(
          'Idi u Ninivu, grad veliki, i propovijedaj u njemu … A Jona ustade da pobjegne u Taršiš, daleko od Jahve.',
          'Arise, go to Nineveh, that great city, and cry against it … But Jonah rose up to flee unto Tarshish from the presence of the Lord.',
        ),
        reference: const L10nText('Jona 1,2–3', 'Jonah 1:2–3'),
        place: const BiblePlace('Jonah', 'Jona', 1, 2),
      ),
      PictureSlide(
        id: 'jonah-storm',
        drawing: jonahStorm,
        title: const L10nText('Oluja', 'The storm'),
        text: const L10nText(
          'Na moru ih je uhvatila strašna oluja. „Zbog mene je došla”, priznao je Jona. „Bacite me u more i smirit će se.” Teška srca su ga poslušali.',
          'At sea a terrible storm caught them. “It came because of me,” Jonah admitted. “Throw me into the sea and it will grow calm.” With heavy hearts they did as he said.',
        ),
        quote: const L10nText(
          'Ali Jahve podiže na moru silan vjetar i nastade nevrijeme veliko na moru te mišljahu da će se lađa razbiti.',
          'But the Lord sent out a great wind into the sea, and there was a mighty tempest in the sea, so that the ship was like to be broken.',
        ),
        reference: const L10nText('Jona 1,4', 'Jonah 1:4'),
        place: const BiblePlace('Jonah', 'Jona', 1, 4),
      ),
      PictureSlide(
        id: 'jonah-fish',
        drawing: jonahFish,
        title: const L10nText('Velika riba', 'The great fish'),
        text: const L10nText(
          'More se smirilo, a Jona je tonuo. Ali Bog ga nije zaboravio. Poslao je veliku ribu da ga proguta.',
          'The sea grew calm, and Jonah sank. But God had not forgotten him. He sent a big fish to swallow him.',
        ),
        quote: const L10nText(
          'Jahve zapovjedi velikoj ribi da proguta Jonu. Tri dana i tri noći ostade Jona u ribljoj utrobi.',
          'Now the Lord had prepared a great fish to swallow up Jonah. And Jonah was in the belly of the fish three days and three nights.',
        ),
        reference: const L10nText('Jona 2,1', 'Jonah 1:17'),
        place: const BiblePlace('Jonah', 'Jona', 1, 17, 2, 1),
      ),
      PictureSlide(
        id: 'jonah-prayer',
        drawing: jonahPrayer,
        title: const L10nText('Molitva iz dubine', 'A prayer from the deep'),
        text: const L10nText(
          'Tri dana i tri noći bio je Jona u ribi. Ondje, u najdubljem mraku, molio je i zahvaljivao. I Bog je zapovjedio ribi da ga izbaci na obalu. Isus će reći da će i on tri dana biti u zemlji, kao Jona u ribi.',
          'For three days and three nights Jonah was inside the fish. There, in the deepest dark, he prayed and gave thanks. And God told the fish to put him ashore. Jesus would say that he too would be three days in the earth, like Jonah in the fish.',
        ),
        quote: const L10nText(
          'Iz nevolje svoje zavapih Jahvi, i on me usliša.',
          'I cried by reason of mine affliction unto the Lord, and he heard me.',
        ),
        reference: const L10nText('Jona 2,3', 'Jonah 2:2'),
        place: const BiblePlace('Jonah', 'Jona', 2, 2, 2, 3),
      ),
      PictureSlide(
        id: 'jonah-city',
        drawing: jonahCity,
        title: const L10nText('Niniva se obratila', 'Nineveh repents'),
        text: const L10nText(
          'Sada je Jona otišao u Ninivu. Ljudi su ga poslušali, čak je i kralj sišao s prijestolja, i svi su se okrenuli od zla. Bog im je oprostio, a Jona se naljutio što je Bog dobar i prema neprijateljima. Knjiga završava pitanjem: zar mi ih ne bude žao?',
          'Now Jonah went to Nineveh. The people listened to him, even the king came down from his throne, and they all turned from evil. God forgave them, and Jonah was angry that God is good even to enemies. The book ends with a question: should I not pity them?',
        ),
        quote: const L10nText(
          'Znao sam da si ti Bog milostiv i milosrdan, spor na gnjev i bogat milosrđem.',
          'I knew that thou art a gracious God, and merciful, slow to anger, and of great kindness.',
        ),
        reference: const L10nText('Jona 4,2', 'Jonah 4:2'),
        place: const BiblePlace('Jonah', 'Jona', 4, 2),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Glas proroka', 'The Voice of the Prophets'),
    when: const L10nText('Oko 760.–587. pr. Kr.', 'Around 760–587 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'amos',
        drawing: amosJustice,
        title: const L10nText(
          'Amos: pravda kao rijeka',
          'Amos: justice like a river',
        ),
        text: const L10nText(
          'Amos je bio stočar kad ga je Bog pozvao. Gledao je bogataše koji pjevaju u svetištu, a siromaha prodaju za par sandala. Rekao im je da Bog takve pjesme ne želi slušati. Godine 722. Asirci su osvojili sjeverno kraljevstvo i odveli narod.',
          'Amos was a herdsman when God called him. He watched the rich sing in the sanctuary and sell the poor for a pair of sandals. He told them that God does not want to hear such songs. In 722 BC the Assyrians conquered the northern kingdom and took its people away.',
        ),
        quote: const L10nText(
          'Pravda nek’ poteče kao voda i pravica k’o bujica silna.',
          'But let judgment run down as waters, and righteousness as a mighty stream.',
        ),
        reference: const L10nText('Amos 5,24', 'Amos 5:24'),
        place: const BiblePlace('Amos', 'Amos', 5, 24),
      ),
      PictureSlide(
        id: 'isaiah-call',
        drawing: isaiahCall,
        title: const L10nText('Izaija: evo me', 'Isaiah: here I am'),
        text: const L10nText(
          'U Hramu je Izaija ugledao Boga na uzvišenom prijestolju i anđele koji pjevaju „Svet, svet, svet”. Uplašio se zbog svojih nečistih usana, a anđeo ih je dotaknuo žeravicom. Kad je Bog upitao tko će poći, Izaija se javio.',
          'In the Temple Isaiah saw God on a high throne and angels singing “Holy, holy, holy”. He was afraid because of his unclean lips, and an angel touched them with a burning coal. When God asked who would go, Isaiah answered.',
        ),
        quote: const L10nText(
          'Tad čuh glas Gospodnji: „Koga da pošaljem? I tko će nam poći?” Ja rekoh: „Evo me, mene pošalji!”',
          'Also I heard the voice of the Lord, saying, Whom shall I send, and who will go for us? Then said I, Here am I; send me.',
        ),
        reference: const L10nText('Izaija 6,8', 'Isaiah 6:8'),
        place: const BiblePlace('Isaiah', 'Izaija', 6, 8),
      ),
      PictureSlide(
        id: 'isaiah-peace',
        drawing: peacefulKingdom,
        title: const L10nText('Vuk uz janje', 'The wolf beside the lamb'),
        text: const L10nText(
          'Izaija je gledao ratove, ali i dalje od njih: Djevica će roditi sina i zvat će ga Emanuel, „s nama Bog”. On će biti Knez mira, a pod njim će se pomiriti i vuk i janje. Sedam stoljeća poslije ljudi će to čitati i misliti na Isusa.',
          'Isaiah saw wars, but he also saw beyond them: a virgin will bear a son and he will be called Immanuel, “God with us”. He will be the Prince of Peace, and under him even the wolf and the lamb will be reconciled. Seven centuries later people would read this and think of Jesus.',
        ),
        quote: const L10nText(
          'Vuk će prebivati s jagnjetom, ris ležati s kozlićem, tele i lavić zajedno će pasti, a djetešce njih će vodit’.',
          'The wolf also shall dwell with the lamb, and the leopard shall lie down with the kid; and the calf and the young lion and the fatling together; and a little child shall lead them.',
        ),
        reference: const L10nText('Izaija 11,6', 'Isaiah 11:6'),
        place: const BiblePlace('Isaiah', 'Izaija', 11, 6),
      ),
      PictureSlide(
        id: 'isaiah-servant',
        drawing: silentLamb,
        title: const L10nText('Sluga koji trpi', 'The suffering servant'),
        text: const L10nText(
          'U istoj knjizi stoje i pjesme o tajanstvenom Sluzi. Prezren je i ranjen, a ne brani se. Trpi za krivnju drugih i tako ih liječi. Prvi su kršćani u njemu prepoznali raspetog Isusa.',
          'The same book holds songs about a mysterious Servant. He is despised and wounded, and he does not defend himself. He suffers for the guilt of others and so heals them. The first Christians recognised in him the crucified Jesus.',
        ),
        quote: const L10nText(
          'Na njega pade kazna – radi našeg mira, njegove nas rane iscijeliše.',
          'The chastisement of our peace was upon him; and with his stripes we are healed.',
        ),
        reference: const L10nText('Izaija 53,5', 'Isaiah 53:5'),
        place: const BiblePlace('Isaiah', 'Izaija', 53, 5),
      ),
      PictureSlide(
        id: 'jeremiah',
        drawing: jeremiahPotter,
        title: const L10nText('Jeremija kod lončara', 'Jeremiah at the potter’s'),
        text: const L10nText(
          'Jeremija je gledao lončara: posuda mu se pokvarila, a on ju nije bacio, nego je od iste gline načinio novu. Tako i Bog želi s ljudima. Jeremiju nisu slušali, bacili su ga i u čatrnju. A on je ipak navijestio novi savez, upisan u srce.',
          'Jeremiah watched a potter: the vessel was spoiled, but he did not throw it away, he made a new one from the same clay. That is what God wants with people. They did not listen to Jeremiah and even threw him into a cistern. Still he announced a new covenant, written on the heart.',
        ),
        quote: const L10nText(
          'Kao ilovača u ruci lončarovoj, i vi ste u mojoj ruci, dome Izraelov.',
          'As the clay is in the potter’s hand, so are ye in mine hand, O house of Israel.',
        ),
        reference: const L10nText('Jeremija 18,6', 'Jeremiah 18:6'),
        place: const BiblePlace('Jeremiah', 'Jeremija', 18, 6),
      ),
      PictureSlide(
        id: 'jerusalem-falls',
        drawing: jerusalemFalls,
        title: const L10nText('Pad Jeruzalema', 'The fall of Jerusalem'),
        text: const L10nText(
          'Godine 587. dogodilo se ono čega se svatko bojao. Babilonski kralj Nabukodonozor razorio je Jeruzalem, spalio Hram i odveo narod u sužanjstvo. Nad ruševinama su nastale Tužaljke. Usred najcrnje od njih stoji rečenica nade.',
          'In 587 BC what everyone had feared came true. The Babylonian king Nebuchadnezzar destroyed Jerusalem, burned the Temple and led the people into captivity. Over the ruins the Lamentations were written. In the middle of the darkest of them stands a sentence of hope.',
        ),
        quote: const L10nText(
          'Dobrota Jahvina nije nestala, milosrđe njegovo nije presušilo. Oni se obnavljaju svako jutro: tvoja je vjernost velika!',
          'It is of the Lord’s mercies that we are not consumed, because his compassions fail not. They are new every morning: great is thy faithfulness.',
        ),
        reference: const L10nText('Tužaljke 3,22–23', 'Lamentations 3:22–23'),
        place: const BiblePlace('Lamentations', 'Tužaljke', 3, 22),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('U tuđoj zemlji', 'In a Foreign Land'),
    when: const L10nText('587.–538. pr. Kr.', '587–538 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'babylon-rivers',
        drawing: babylonRivers,
        title: const L10nText('Na rijekama Babilona', 'By the rivers of Babylon'),
        text: const L10nText(
          'Bez zemlje, bez kralja i bez Hrama narod je sjedio kraj tuđih rijeka i plakao. Ali baš ondje počeli su skupljati i zapisivati svete knjige. Shvatili su da je Bog i u Babilonu s njima.',
          'Without land, without a king and without a Temple, the people sat by foreign rivers and wept. But it was there that they began to collect and write down the holy books. They understood that God was with them in Babylon too.',
        ),
        quote: const L10nText(
          'Na obali rijeka babilonskih sjeđasmo i plakasmo spominjući se Siona.',
          'By the rivers of Babylon, there we sat down, yea, we wept, when we remembered Zion.',
        ),
        reference: const L10nText('Psalam 137,1', 'Psalm 137:1'),
        place: const BiblePlace('Psalms', 'Psalmi', 137, 1),
      ),
      PictureSlide(
        id: 'ezekiel-bones',
        drawing: ezekielBones,
        title: const L10nText('Dolina suhih kostiju', 'The valley of dry bones'),
        text: const L10nText(
          'Prorok Ezekiel u viđenju je stajao u dolini punoj suhih kostiju. Bog mu je rekao da im govori. Kosti su se sastavile, obukle u meso i kožu, i Duh ih je oživio. Tako će Bog podići narod koji misli da je mrtav.',
          'In a vision the prophet Ezekiel stood in a valley full of dry bones. God told him to speak to them. The bones came together, were clothed with flesh and skin, and the Spirit gave them life. In the same way God would raise a people that thought it was dead.',
        ),
        quote: const L10nText(
          'Evo, duh ću svoj udahnuti u vas i oživjet ćete!',
          'Behold, I will cause breath to enter into you, and ye shall live.',
        ),
        reference: const L10nText('Ezekiel 37,5', 'Ezekiel 37:5'),
        place: const BiblePlace('Ezekiel', 'Ezekiel', 37, 5),
      ),
      PictureSlide(
        id: 'fiery-furnace',
        drawing: fieryFurnace,
        title: const L10nText(
          'Trojica u užarenoj peći',
          'Three in the fiery furnace',
        ),
        text: const L10nText(
          'Nabukodonozor je dao podići zlatni kip i svatko mu se morao pokloniti. Tri mlada Židova, Šadrak, Mešak i Abed Nego, nisu htjeli, ni po cijenu života. Bacili su ih u peć. A kralj je u vatri ugledao četvoricu, i vatra im nije ništa mogla.',
          'Nebuchadnezzar had a golden statue raised, and everyone had to bow down to it. Three young Jews, Shadrach, Meshach and Abednego, would not, even at the cost of their lives. They were thrown into the furnace. But the king saw four men in the fire, and the fire could do nothing to them.',
        ),
        quote: const L10nText(
          'Bog naš, kome služimo, može nas izbaviti iz užarene peći … No ako toga i ne učini, znaj, o kralju: mi nećemo služiti tvojemu bogu.',
          'Our God whom we serve is able to deliver us from the burning fiery furnace … But if not, be it known unto thee, O king, that we will not serve thy gods.',
        ),
        reference: const L10nText('Daniel 3,17–18', 'Daniel 3:17–18'),
        place: const BiblePlace('Daniel', 'Daniel', 3, 17),
      ),
      PictureSlide(
        id: 'daniel-prayer',
        drawing: danielPrayer,
        title: const L10nText('Danielov otvoren prozor', 'Daniel’s open window'),
        text: const L10nText(
          'Kralj Darije zabranio je moliti se ikome osim njemu. Daniel je to čuo, otišao kući, otvorio prozor prema Jeruzalemu i kleknuo. Molio je tri puta na dan, kao i uvijek.',
          'King Darius forbade praying to anyone but himself. Daniel heard of it, went home, opened his window towards Jerusalem and knelt down. He prayed three times a day, as he always had.',
        ),
        quote: const L10nText(
          'Saznavši Daniel da je spis potpisan, otiđe u svoju kuću. Prozori gornje sobe bijahu otvoreni prema Jeruzalemu. Tu je on tri puta na dan padao na koljena blagoslivljajući, moleći i hvaleći Boga, kako je uvijek činio.',
          'Now when Daniel knew that the writing was signed, he went into his house; and his windows being open in his chamber toward Jerusalem, he kneeled upon his knees three times a day, and prayed, and gave thanks before his God, as he did aforetime.',
        ),
        reference: const L10nText('Daniel 6,11', 'Daniel 6:10'),
        place: const BiblePlace('Daniel', 'Daniel', 6, 10, 6, 11),
      ),
      PictureSlide(
        id: 'daniel-pit',
        drawing: danielPit,
        title: const L10nText('U lavskoj jami', 'Into the lions’ den'),
        text: const L10nText(
          'Zavidni su ga ljudi prijavili, pa su ga bacili u lavsku jamu. Kralj je bio žalostan, jer je volio Daniela, ali svoj zakon nije mogao opozvati.',
          'Jealous men reported him, and he was thrown into the lions’ den. The king was sad, for he was fond of Daniel, but he could not take back his own law.',
        ),
        quote: const L10nText(
          'Tada kralj naredi da dovedu Daniela i da ga bace u lavsku jamu. Kralj reče Danielu: „Bog tvoj, kome tako postojano služiš, neka te izbavi.”',
          'Then the king commanded, and they brought Daniel, and cast him into the den of lions. Now the king spake and said unto Daniel, Thy God whom thou servest continually, he will deliver thee.',
        ),
        reference: const L10nText('Daniel 6,17', 'Daniel 6:16'),
        place: const BiblePlace('Daniel', 'Daniel', 6, 16, 6, 17),
      ),
      PictureSlide(
        id: 'daniel-lions',
        drawing: danielLions,
        title: const L10nText('Mirna noć', 'A quiet night'),
        text: const L10nText(
          'Ali Bog je poslao anđela i zatvorio lavovima ralje. Cijelu noć nijedan nije dotaknuo Daniela.',
          'But God sent his angel and shut the mouths of the lions. All night long not one of them touched Daniel.',
        ),
        quote: const L10nText(
          'Moj je Bog poslao svog Anđela; zatvorio je ralje lavovima te mi ne naudiše, jer sam nedužan pred njim. Pa i pred tobom, o kralju, ja sam bez krivice.',
          'My God hath sent his angel, and hath shut the lions’ mouths, that they have not hurt me: forasmuch as before him innocency was found in me; and also before thee, O king, have I done no hurt.',
        ),
        reference: const L10nText('Daniel 6,23', 'Daniel 6:22'),
        place: const BiblePlace('Daniel', 'Daniel', 6, 22, 6, 23),
      ),
      PictureSlide(
        id: 'daniel-morning',
        drawing: danielMorning,
        title: const L10nText('Živ i zdrav', 'Alive and well'),
        text: const L10nText(
          'U zoru je kralj potrčao k jami. „Daniele, je li te tvoj Bog izbavio?” Daniel se javio živ i zdrav. Izvukli su ga, a kralj je po svoj zemlji dao slaviti Boga živoga.',
          'At dawn the king ran to the den. “Daniel, has your God saved you?” Daniel answered, alive and well. They pulled him out, and the king had the living God honoured throughout his land.',
        ),
        quote: const L10nText(
          'Evo naredbe koju donosim: u svemu mojem kraljevstvu neka se ljudi boje i neka dršću pred Bogom Danielovim: On je Bog živi, on ostaje dovijeka! Njegovo kraljevstvo neće propasti, njegovoj vlasti nema kraja!',
          'I make a decree, That in every dominion of my kingdom men tremble and fear before the God of Daniel: for he is the living God, and stedfast for ever, and his kingdom that which shall not be destroyed, and his dominion shall be even unto the end.',
        ),
        reference: const L10nText('Daniel 6,27', 'Daniel 6:26'),
        place: const BiblePlace('Daniel', 'Daniel', 6, 26, 6, 27),
      ),
      PictureSlide(
        id: 'esther',
        drawing: estherQueen,
        title: const L10nText('Kraljica Estera', 'Queen Esther'),
        text: const L10nText(
          'Židovka Estera postala je kraljica u Perziji. Kad je moćni Haman smislio pogubiti sve Židove, rođak Mordokaj poručio joj je da ne šuti. Pred kralja nije smio nitko nepozvan, kazna je bila smrt. Postila je tri dana, ušla i spasila svoj narod.',
          'Esther, a Jewish girl, became queen in Persia. When the powerful Haman plotted to destroy all the Jews, her cousin Mordecai urged her not to keep silent. No one could go to the king uncalled, on pain of death. She fasted for three days, went in and saved her people.',
        ),
        quote: const L10nText(
          'Tko zna nisi li se baš i popela do kraljevske časti zbog časa kao što je ovaj?',
          'And who knoweth whether thou art come to the kingdom for such a time as this?',
        ),
        reference: const L10nText('Estera 4,14', 'Esther 4:14'),
        place: const BiblePlace('Esther', 'Estera', 4, 14),
      ),
      PictureSlide(
        id: 'tobias',
        drawing: tobiasRaphael,
        title: const L10nText('Tobija i Rafael', 'Tobias and Raphael'),
        text: const L10nText(
          'Stari je Tobit oslijepio, pa je poslao sina Tobiju na dalek put. Pridružio mu se nepoznat suputnik. Pomogao mu je naći ženu Saru i lijek za očeve oči, a tek na kraju otkrio tko je. Knjiga o Tobiji nalazi se u katoličkoj Bibliji.',
          'Old Tobit went blind and sent his son Tobias on a long journey. An unknown companion joined him. He helped him find his wife Sarah and a cure for his father’s eyes, and only at the end revealed who he was. The Book of Tobit is part of the Catholic Bible.',
        ),
        quote: const L10nText(
          'Ja sam Rafael, jedan od sedam anđela koji stoje pred slavom Gospodnjom.',
          'I am Raphael, one of the seven angels who stand before the glory of the Lord.',
        ),
        reference: const L10nText('Tobija 12,15', 'Tobit 12:15'),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Povratak i čekanje', 'Return and Waiting'),
    when: const L10nText('538.–5. pr. Kr.', '538–5 BC'),
    testament: Testament.old,
    slides: [
      PictureSlide(
        id: 'second-temple',
        drawing: secondTemple,
        title: const L10nText('Opet kod kuće', 'Home again'),
        text: const L10nText(
          'Godine 538. perzijski kralj Kir dopustio je prognanicima povratak. Našli su ruševine i počeli iznova graditi Hram. Kad su položeni temelji, mladi su klicali od radosti, a stari, koji su pamtili prvi Hram, plakali su iza glasa.',
          'In 538 BC the Persian king Cyrus let the exiles go home. They found ruins and began to build the Temple again. When the foundations were laid, the young shouted for joy, and the old, who remembered the first Temple, wept aloud.',
        ),
        quote: const L10nText(
          'Jer je dobar, jer je vječna njegova ljubav prema Izraelu.',
          'Because he is good, for his mercy endureth for ever toward Israel.',
        ),
        reference: const L10nText('Ezra 3,11', 'Ezra 3:11'),
        place: const BiblePlace('Ezra', 'Ezra', 3, 11),
      ),
      PictureSlide(
        id: 'nehemiah',
        drawing: nehemiahWall,
        title: const L10nText('Nehemija gradi zid', 'Nehemiah builds the wall'),
        text: const L10nText(
          'Nehemija je na perzijskom dvoru čuo da Jeruzalem još nema zidina i zaplakao. Dobio je dopuštenje i vratio se. Susjedi su prijetili, pa su jednom rukom gradili, a drugom držali oružje. Zid je bio gotov za pedeset i dva dana. Zatim je svećenik Ezra narodu naglas čitao Zakon.',
          'At the Persian court Nehemiah heard that Jerusalem still had no walls, and he wept. He was given leave and went back. The neighbours threatened them, so they built with one hand and held a weapon in the other. The wall was finished in fifty-two days. Then the priest Ezra read the Law aloud to the people.',
        ),
        quote: const L10nText(
          'Ne žalostite se: radost Jahvina vaša je jakost.',
          'Neither be ye sorry; for the joy of the Lord is your strength.',
        ),
        reference: const L10nText('Nehemija 8,10', 'Nehemiah 8:10'),
        place: const BiblePlace('Nehemiah', 'Nehemija', 8, 10),
      ),
      PictureSlide(
        id: 'maccabees',
        drawing: maccabeesLight,
        title: const L10nText('Makabejci', 'The Maccabees'),
        text: const L10nText(
          'U drugom je stoljeću pr. Kr. grčki kralj Antioh zabranio židovsku vjeru i obeščastio Hram. Majka i njezinih sedam sinova radije su umrli nego zanijekali Boga. Juda Makabejac podigao je ustanak, a 164. pr. Kr. Hram je očišćen i svijećnjak opet gori. Knjige o Makabejcima nalaze se u katoličkoj Bibliji.',
          'In the second century BC the Greek king Antiochus banned the Jewish faith and defiled the Temple. A mother and her seven sons chose to die rather than deny God. Judas Maccabeus led a revolt, and in 164 BC the Temple was cleansed and the lampstand burned again. The books of Maccabees are part of the Catholic Bible.',
        ),
        quote: const L10nText(
          'Molim te, dijete, pogledaj nebo i zemlju i sve što je na njima, i znaj da je Bog sve to načinio ni od čega.',
          'I beg you, my child, look at the heaven and the earth and all that is in them, and know that God made them out of nothing.',
        ),
        reference: const L10nText('2 Makabejaca 7,28', '2 Maccabees 7:28'),
      ),
      PictureSlide(
        id: 'waiting',
        drawing: waitingForLight,
        title: const L10nText('Čekajući svjetlost', 'Waiting for the light'),
        text: const L10nText(
          'Proroci su utihnuli. Zemljom su zavladali Rimljani, a kralj Herod gradio je Hram i ubijao sve kojih se bojao. Mnogi su odustali od čekanja, ali mali su ljudi i dalje čitali stara obećanja: rodit će se dijete, i tama neće trajati zauvijek.',
          'The prophets had fallen silent. The Romans ruled the land, and King Herod rebuilt the Temple and killed everyone he feared. Many gave up waiting, but the little ones went on reading the old promises: a child will be born, and the dark will not last for ever.',
        ),
        quote: const L10nText(
          'Narod koji je u tmini hodio svjetlost vidje veliku; one što mrklu zemlju obitavahu svjetlost jarka obasja.',
          'The people that walked in darkness have seen a great light: they that dwell in the land of the shadow of death, upon them hath the light shined.',
        ),
        reference: const L10nText('Izaija 9,1', 'Isaiah 9:2'),
        place: const BiblePlace('Isaiah', 'Izaija', 9, 2, 9, 1),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Isus dolazi na svijet', 'Jesus Comes into the World'),
    when: const L10nText('Oko 6. pr. Kr. – 6. po Kr.', 'Around 6 BC – AD 6'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'zechariah',
        drawing: zechariahTemple,
        title: const L10nText('Zaharija u Hramu', 'Zechariah in the Temple'),
        text: const L10nText(
          'Stari svećenik Zaharija palio je tamjan u Hramu kad mu se ukazao anđeo Gabriel. Zaharija i Elizabeta dobit će sina, Ivana, koji će pripraviti put Gospodinu. Zaharija nije mogao vjerovati, pa je zanijemio sve dok se dječak nije rodio.',
          'The old priest Zechariah was burning incense in the Temple when the angel Gabriel appeared to him. Zechariah and Elizabeth would have a son, John, who would prepare the way for the Lord. Zechariah could not believe it, and he was struck dumb until the boy was born.',
        ),
        quote: const L10nText(
          'Ne boj se, Zaharija! Uslišana ti je molitva: žena će ti Elizabeta roditi sina. Nadjenut ćeš mu ime Ivan.',
          'Fear not, Zacharias: for thy prayer is heard; and thy wife Elisabeth shall bear thee a son, and thou shalt call his name John.',
        ),
        reference: const L10nText('Luka 1,13', 'Luke 1:13'),
        place: const BiblePlace('Luke', 'Luka', 1, 13),
      ),
      PictureSlide(
        id: 'annunciation',
        drawing: annunciation,
        title: const L10nText('Navještenje', 'The Annunciation'),
        text: const L10nText(
          'Šest mjeseci poslije Gabriel je došao u Nazaret, neznatno mjesto, djevojci Mariji. Rekao joj je da će po Duhu Svetom roditi Sina Božjega. Bog je čekao njezin odgovor. Marija je pitala kako, a onda rekla da.',
          'Six months later Gabriel came to Nazareth, a place of no importance, to a girl named Mary. He told her that through the Holy Spirit she would bear the Son of God. God waited for her answer. Mary asked how, and then she said yes.',
        ),
        quote: const L10nText(
          'Evo službenice Gospodnje, neka mi bude po tvojoj riječi!',
          'Behold the handmaid of the Lord; be it unto me according to thy word.',
        ),
        reference: const L10nText('Luka 1,38', 'Luke 1:38'),
        place: const BiblePlace('Luke', 'Luka', 1, 38),
      ),
      PictureSlide(
        id: 'visitation',
        drawing: visitation,
        title: const L10nText('Marija kod Elizabete', 'Mary visits Elizabeth'),
        text: const L10nText(
          'Marija je pohitjela u brda k rođakinji Elizabeti. Čim je Elizabeta čula pozdrav, dijete joj je zaigralo u utrobi. „Blagoslovljena ti među ženama!” povikala je. A Marija je zapjevala pjesmu koju Crkva i danas moli svaku večer.',
          'Mary hurried to the hills to her relative Elizabeth. As soon as Elizabeth heard her greeting, the child leaped in her womb. “Blessed are you among women!” she cried. And Mary sang the song that the Church still prays every evening.',
        ),
        quote: const L10nText(
          'Veliča duša moja Gospodina, klikće duh moj u Bogu, mome Spasitelju, što pogleda na neznatnost službenice svoje.',
          'My soul doth magnify the Lord, And my spirit hath rejoiced in God my Saviour. For he hath regarded the low estate of his handmaiden.',
        ),
        reference: const L10nText('Luka 1,46–48', 'Luke 1:46–48'),
        place: const BiblePlace('Luke', 'Luka', 1, 46),
      ),
      PictureSlide(
        id: 'josephs-dream',
        drawing: josephsDream,
        title: const L10nText('Josipov san', 'Joseph’s dream'),
        text: const L10nText(
          'Josip je bio zaručen s Marijom i nije razumio što se događa. Nije je htio osramotiti, pa ju je naumio potajice otpustiti. U snu mu je anđeo rekao istinu. Josip u Evanđelju ne izgovara nijednu riječ. Samo ustane i učini kako treba.',
          'Joseph was engaged to Mary and did not understand what was happening. He did not want to shame her and planned to let her go quietly. In a dream an angel told him the truth. In the Gospels Joseph does not speak a single word. He simply gets up and does what is right.',
        ),
        quote: const L10nText(
          'Josipe, sine Davidov, ne boj se uzeti k sebi Mariju, ženu svoju … Rodit će sina, a ti ćeš mu nadjenuti ime Isus jer će on spasiti narod svoj od grijeha njegovih.',
          'Joseph, thou son of David, fear not to take unto thee Mary thy wife … And she shall bring forth a son, and thou shalt call his name JESUS: for he shall save his people from their sins.',
        ),
        reference: const L10nText('Matej 1,20–21', 'Matthew 1:20–21'),
        place: const BiblePlace('Matthew', 'Matej', 1, 20),
      ),
      PictureSlide(
        id: 'nativity-journey',
        drawing: nativityJourney,
        title: const L10nText('Put u Betlehem', 'The road to Bethlehem'),
        text: const L10nText(
          'Car August htio je popisati cijeli svijet i svatko je morao u svoj grad. Tako je iz Nazareta krenuo i Josip, a s njim Marija, koja je čekala dijete. Put do Betlehema bio je dug.',
          'Caesar Augustus wanted the whole world counted, and everyone had to go to their own town. So Joseph set out from Nazareth, and with him Mary, who was expecting a child. It was a long way to Bethlehem.',
        ),
        quote: const L10nText(
          'Tako i Josip, budući da je bio iz doma i loze Davidove, uziđe iz Galileje, iz grada Nazareta, u Judeju – u grad Davidov, koji se zove Betlehem.',
          'And Joseph also went up from Galilee, out of the city of Nazareth, into Judea, unto the city of David, which is called Bethlehem.',
        ),
        reference: const L10nText('Luka 2,4', 'Luke 2:4'),
        place: const BiblePlace('Luke', 'Luka', 2, 4),
      ),
      PictureSlide(
        id: 'nativity-inn',
        drawing: nativityInn,
        title: const L10nText('Nema mjesta', 'No room'),
        text: const L10nText(
          'Dok su bili ondje, Mariji je došlo vrijeme da rodi. Ali u svratištu za njih nije bilo mjesta. Stoljećima prije prorok Mihej zapisao je da će baš iz malog Betlehema doći vladar Izraelov.',
          'While they were there, the time came for Mary to give birth. But there was no room for them at the inn. Centuries earlier the prophet Micah had written that the ruler of Israel would come from little Bethlehem.',
        ),
        quote: const L10nText(
          'A ti, Betleheme Efrato, najmanji među kneževstvima Judinim, iz tebe će mi izaći onaj koji će vladati Izraelom; njegov je iskon od davnina, od vječnih vremena.',
          'But thou, Beth-lehem Ephratah, though thou be little among the thousands of Judah, yet out of thee shall he come forth unto me that is to be ruler in Israel; whose goings forth have been from of old, from everlasting.',
        ),
        reference: const L10nText('Mihej 5,1', 'Micah 5:2'),
        place: const BiblePlace('Micah', 'Mihej', 5, 2, 5, 1),
      ),
      PictureSlide(
        id: 'nativity-manger',
        drawing: nativityManger,
        title: const L10nText('Dijete u jaslama', 'The child in the manger'),
        text: const L10nText(
          'Rodila je sina, povila ga i položila u jasle. Onaj kojega je svijet dugo čekao spavao je na slami. Riječ koja je stvorila zvijezde postala je dijete koje još ne zna govoriti.',
          'She gave birth to a son, wrapped him in cloths and laid him in a manger. The one the world had long been waiting for slept on straw. The Word that made the stars became a child who could not yet speak.',
        ),
        quote: const L10nText(
          'I Riječ tijelom postade i nastani se među nama i vidjesmo slavu njegovu.',
          'And the Word was made flesh, and dwelt among us.',
        ),
        reference: const L10nText('Ivan 1,14', 'John 1:14'),
        place: const BiblePlace('John', 'Ivan', 1, 14),
      ),
      PictureSlide(
        id: 'nativity-angel',
        drawing: nativityAngel,
        title: const L10nText('Pastiri u noći', 'Shepherds in the night'),
        text: const L10nText(
          'U tom su kraju pastiri noću čuvali stado. Odjednom ih je obasjala svjetlost i anđeo im je javio najveću vijest na svijetu. Nisu je prvi čuli ni kraljevi ni svećenici, nego oni koje nitko nije pitao.',
          'In that country shepherds were watching their flock by night. Suddenly a light shone around them, and an angel told them the greatest news in the world. The first to hear it were neither kings nor priests, but people no one ever asked.',
        ),
        quote: const L10nText(
          'Ne bojte se! Evo javljam vam blagovijest, veliku radost za sav narod! Danas vam se u gradu Davidovu rodio Spasitelj – Krist, Gospodin.',
          'Fear not: for, behold, I bring you good tidings of great joy, which shall be to all people. For unto you is born this day in the city of David a Saviour, which is Christ the Lord.',
        ),
        reference: const L10nText('Luka 2,10–11', 'Luke 2:10–11'),
        place: const BiblePlace('Luke', 'Luka', 2, 10),
      ),
      PictureSlide(
        id: 'simeon',
        drawing: simeonInTemple,
        title: const L10nText('Šimun i Ana u Hramu', 'Simeon and Anna in the Temple'),
        text: const L10nText(
          'Nakon četrdeset dana Marija i Josip donijeli su dijete u Hram. Stari Šimun cijeli je život čekao da ga vidi. Uzeo ga je u ruke i rekao da sada može umrijeti u miru. Mariji je prorekao i bol: mač će joj probosti dušu. A proročica Ana svima je pričala o djetetu.',
          'After forty days Mary and Joseph brought the child to the Temple. Old Simeon had waited all his life to see him. He took him in his arms and said that now he could die in peace. He also foretold Mary’s pain: a sword would pierce her soul. And the prophetess Anna told everyone about the child.',
        ),
        quote: const L10nText(
          'Sad otpuštaš slugu svojega, Gospodaru, po riječi svojoj, u miru! Ta vidješe oči moje spasenje tvoje.',
          'Lord, now lettest thou thy servant depart in peace, according to thy word: For mine eyes have seen thy salvation.',
        ),
        reference: const L10nText('Luka 2,29–31', 'Luke 2:29–31'),
        place: const BiblePlace('Luke', 'Luka', 2, 29),
      ),
      PictureSlide(
        id: 'magi',
        drawing: nativityMagi,
        title: const L10nText('Mudraci s Istoka', 'Wise men from the East'),
        text: const L10nText(
          'Mudraci s Istoka krenuli su za zvijezdom. Išla je pred njima sve dok nije stala nad mjestom gdje je bilo dijete. Poklonili su mu se i darovali mu zlato, tamjan i smirnu.',
          'Wise men from the East followed a star. It went ahead of them until it stopped over the place where the child was. They bowed down to him and gave him gold, frankincense and myrrh.',
        ),
        quote: const L10nText(
          'Kad ugledaše zvijezdu, obradovaše se radošću veoma velikom. Uđu u kuću, ugledaju dijete s Marijom, majkom njegovom, padnu ničice i poklone mu se.',
          'When they saw the star, they rejoiced with exceeding great joy. And when they were come into the house, they saw the young child with Mary his mother, and fell down, and worshipped him.',
        ),
        reference: const L10nText('Matej 2,10–11', 'Matthew 2:10–11'),
        place: const BiblePlace('Matthew', 'Matej', 2, 10),
      ),
      PictureSlide(
        id: 'flight-egypt',
        drawing: flightToEgypt,
        title: const L10nText('Bijeg u Egipat', 'The flight into Egypt'),
        text: const L10nText(
          'Herod se uplašio novorođenog kralja i dao pobiti betlehemske dječake. Ali anđeo je već upozorio Josipa. Iste su noći pobjegli u Egipat. Isus je kao dijete bio izbjeglica. Kad je Herod umro, vratili su se i nastanili u Nazaretu.',
          'Herod was afraid of the newborn king and had the boys of Bethlehem killed. But an angel had already warned Joseph. That same night they fled to Egypt. As a child Jesus was a refugee. When Herod died, they came back and settled in Nazareth.',
        ),
        quote: const L10nText(
          'On ustane, uzme noću dijete i majku njegovu te krene u Egipat.',
          'When he arose, he took the young child and his mother by night, and departed into Egypt.',
        ),
        reference: const L10nText('Matej 2,14', 'Matthew 2:14'),
        place: const BiblePlace('Matthew', 'Matej', 2, 14),
      ),
      PictureSlide(
        id: 'boy-temple',
        drawing: boyInTemple,
        title: const L10nText('Dvanaestogodišnji Isus', 'Jesus at twelve'),
        text: const L10nText(
          'Kad mu je bilo dvanaest godina, Isus je s roditeljima bio u Jeruzalemu za Pashu. Na povratku su primijetili da ga nema. Tri su ga dana tražili i našli u Hramu, među učiteljima, koji su se čudili njegovim odgovorima. Zatim se vratio s njima u Nazaret i bio im poslušan.',
          'When he was twelve, Jesus was in Jerusalem with his parents for Passover. On the way home they noticed he was missing. They searched for three days and found him in the Temple, among the teachers, who were amazed at his answers. Then he went back to Nazareth with them and obeyed them.',
        ),
        quote: const L10nText(
          'Zašto ste me tražili? Niste li znali da mi je biti u onome što je Oca mojega?',
          'How is it that ye sought me? wist ye not that I must be about my Father’s business?',
        ),
        reference: const L10nText('Luka 2,49', 'Luke 2:49'),
        place: const BiblePlace('Luke', 'Luka', 2, 49),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Isus započinje', 'Jesus Begins'),
    when: const L10nText('Oko 28. po Kr.', 'Around AD 28'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'baptism',
        drawing: baptismOfJesus,
        title: const L10nText('Krštenje na Jordanu', 'Baptism in the Jordan'),
        text: const L10nText(
          'Ivan Krstitelj na Jordanu je pozivao ljude na obraćenje i krstio ih. U red s grešnicima stao je i Isus. Kad je izašao iz vode, otvorila su se nebesa, Duh je sišao kao golub i čuo se Očev glas.',
          'By the Jordan John the Baptist called people to repent and baptised them. Jesus too stood in line with the sinners. When he came up out of the water, the heavens opened, the Spirit came down like a dove, and the Father’s voice was heard.',
        ),
        quote: const L10nText(
          'Ovo je Sin moj, Ljubljeni! U njemu mi sva milina!',
          'This is my beloved Son, in whom I am well pleased.',
        ),
        reference: const L10nText('Matej 3,17', 'Matthew 3:17'),
        place: const BiblePlace('Matthew', 'Matej', 3, 17),
      ),
      PictureSlide(
        id: 'temptation',
        drawing: temptationInDesert,
        title: const L10nText('Kušnja u pustinji', 'Temptation in the desert'),
        text: const L10nText(
          'Isus je četrdeset dana postio u pustinji. Đavao mu je ponudio kruh, slavu i svu moć svijeta, samo da ode lakšim putem. Tri mu je puta Isus odgovorio riječima iz Pisma. Gdje je Adam pao, on je ostao vjeran.',
          'Jesus fasted in the desert for forty days. The devil offered him bread, fame and all the power in the world, if only he would take the easier way. Three times Jesus answered with words from Scripture. Where Adam fell, he stayed faithful.',
        ),
        quote: const L10nText(
          'Ne živi čovjek samo o kruhu, nego o svakoj riječi što izlazi iz Božjih usta.',
          'Man shall not live by bread alone, but by every word that proceedeth out of the mouth of God.',
        ),
        reference: const L10nText('Matej 4,4', 'Matthew 4:4'),
        place: const BiblePlace('Matthew', 'Matej', 4, 4),
      ),
      PictureSlide(
        id: 'fishermen',
        drawing: callOfFishermen,
        title: const L10nText('Ribari ljudi', 'Fishers of men'),
        text: const L10nText(
          'Na Galilejskom je jezeru Isus pozvao Petra i Andriju, pa Jakova i Ivana. Bili su obični ribari i ostavili su mreže na obali. Poslije je pozvao i carinika Mateja, kojega nitko nije volio. Dvanaestoricu je izabrao da budu s njim.',
          'By the Sea of Galilee Jesus called Peter and Andrew, then James and John. They were ordinary fishermen, and they left their nets on the shore. Later he also called Matthew, a tax collector whom no one liked. He chose twelve to be with him.',
        ),
        quote: const L10nText(
          '„Hajdete za mnom, učinit ću vas ribarima ljudi!” Oni brzo ostave mreže i pođu za njim.',
          'Follow me, and I will make you fishers of men. And they straightway left their nets, and followed him.',
        ),
        reference: const L10nText('Matej 4,19–20', 'Matthew 4:19–20'),
        place: const BiblePlace('Matthew', 'Matej', 4, 19),
      ),
      PictureSlide(
        id: 'cana',
        drawing: canaWedding,
        title: const L10nText('Svadba u Kani', 'The wedding at Cana'),
        text: const L10nText(
          'Na svadbi u Kani ponestalo je vina. Marija je to primijetila prva i rekla Isusu. On je dao napuniti šest kamenih posuda vodom, i voda je postala vino, bolje od prvoga. Bilo je to njegovo prvo znamenje.',
          'At a wedding in Cana the wine ran out. Mary noticed first and told Jesus. He had six stone jars filled with water, and the water became wine, better than the first. It was his first sign.',
        ),
        quote: const L10nText(
          'Što god vam rekne, učinite!',
          'Whatsoever he saith unto you, do it.',
        ),
        reference: const L10nText('Ivan 2,5', 'John 2:5'),
        place: const BiblePlace('John', 'Ivan', 2, 5),
      ),
      PictureSlide(
        id: 'nicodemus',
        drawing: nicodemusAtNight,
        title: const L10nText('Noćni razgovor', 'A talk at night'),
        text: const L10nText(
          'Ugledni učitelj Nikodem došao je k Isusu noću, da ga nitko ne vidi. Isus mu je rekao da se čovjek mora roditi nanovo, iz vode i Duha. U tom je razgovoru izgovorena rečenica u koju stane cijela Biblija.',
          'The respected teacher Nicodemus came to Jesus at night so that no one would see him. Jesus told him that a person must be born again, of water and the Spirit. In that talk a sentence was spoken that holds the whole Bible.',
        ),
        quote: const L10nText(
          'Uistinu, Bog je tako ljubio svijet te je dao svoga Sina Jedinorođenca da nijedan koji u njega vjeruje ne propadne, nego da ima život vječni.',
          'For God so loved the world, that he gave his only begotten Son, that whosoever believeth in him should not perish, but have everlasting life.',
        ),
        reference: const L10nText('Ivan 3,16', 'John 3:16'),
        place: const BiblePlace('John', 'Ivan', 3, 16),
      ),
      PictureSlide(
        id: 'samaritan-woman',
        drawing: womanAtWell,
        title: const L10nText('Žena na zdencu', 'The woman at the well'),
        text: const L10nText(
          'U podne, po najvećoj vrućini, Isus je na zdencu zamolio Samarijanku za vode. Židovi i Samarijanci nisu razgovarali, a nju su i njezini izbjegavali. Isus je znao sve o njezinu životu i nije ju osudio. Ostavila je vrč i otrčala javiti cijelom selu.',
          'At noon, in the worst heat, Jesus asked a Samaritan woman at a well for a drink. Jews and Samaritans did not speak to each other, and even her own people avoided her. Jesus knew everything about her life and did not condemn her. She left her jar and ran to tell the whole village.',
        ),
        quote: const L10nText(
          'A tko bude pio vode koju ću mu ja dati, ne, neće ožednjeti nikada: voda koju ću mu ja dati postat će u njemu izvorom vode koja struji u život vječni.',
          'But whosoever drinketh of the water that I shall give him shall never thirst; but the water that I shall give him shall be in him a well of water springing up into everlasting life.',
        ),
        reference: const L10nText('Ivan 4,14', 'John 4:14'),
        place: const BiblePlace('John', 'Ivan', 4, 14),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Govor na gori', 'The Sermon on the Mount'),
    when: const L10nText('Oko 28.–29. po Kr.', 'Around AD 28–29'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'beatitudes',
        drawing: beatitudes,
        title: const L10nText('Blaženstva', 'The Beatitudes'),
        text: const L10nText(
          'Isus se popeo na goru, sjeo i počeo učiti. Svijet je govorio: sretni su bogati, jaki i siti. Isus je rekao obrnuto. Sretni su oni koji trebaju Boga i koji žive kao on.',
          'Jesus went up a mountain, sat down and began to teach. The world said: happy are the rich, the strong and the well fed. Jesus said the opposite. Happy are those who need God and who live as he does.',
        ),
        quote: const L10nText(
          'Blago siromasima duhom: njihovo je kraljevstvo nebesko! … Blago čistima srcem: oni će Boga gledati! Blago mirotvorcima: oni će se sinovima Božjim zvati!',
          'Blessed are the poor in spirit: for theirs is the kingdom of heaven … Blessed are the pure in heart: for they shall see God. Blessed are the peacemakers: for they shall be called the children of God.',
        ),
        reference: const L10nText('Matej 5,3–9', 'Matthew 5:3–9'),
        place: const BiblePlace('Matthew', 'Matej', 5, 3),
      ),
      PictureSlide(
        id: 'our-father',
        drawing: ourFather,
        title: const L10nText('Oče naš', 'Our Father'),
        text: const L10nText(
          'Učenici su vidjeli kako Isus moli i htjeli su i oni naučiti. Nije im dao dugu ni učenu molitvu. Naučio ih je da Boga zovu Ocem, da traže kruh za danas i da opraštaju.',
          'The disciples saw how Jesus prayed and wanted to learn too. He did not give them a long or learned prayer. He taught them to call God Father, to ask for bread for today and to forgive.',
        ),
        quote: const L10nText(
          'Oče naš, koji jesi na nebesima! Sveti se ime tvoje! Dođi kraljevstvo tvoje! Budi volja tvoja kako na nebu tako i na zemlji! Kruh naš svagdanji daj nam danas! I opusti nam duge naše kako i mi otpustismo dužnicima svojim! I ne uvedi nas u napast, nego izbavi nas od Zloga!',
          'Our Father which art in heaven, Hallowed be thy name. Thy kingdom come. Thy will be done in earth, as it is in heaven. Give us this day our daily bread. And forgive us our debts, as we forgive our debtors. And lead us not into temptation, but deliver us from evil.',
        ),
        reference: const L10nText('Matej 6,9–13', 'Matthew 6:9–13'),
        place: const BiblePlace('Matthew', 'Matej', 6, 9),
      ),
      PictureSlide(
        id: 'birds-lilies',
        drawing: birdsAndLilies,
        title: const L10nText('Ptice i ljiljani', 'Birds and lilies'),
        text: const L10nText(
          '„Ne budite zabrinuti”, rekao je Isus ljudima koji su imali mnogo razloga za brigu. Pokazao im je ptice i cvijeće. Ako Bog misli na njih, kako ne bi mislio na tebe? Sutrašnji će se dan brinuti sam za se.',
          '“Do not be anxious,” Jesus told people who had plenty of reasons to be. He showed them the birds and the flowers. If God thinks of them, how could he not think of you? Tomorrow will look after itself.',
        ),
        quote: const L10nText(
          'Pogledajte ptice nebeske! Ne siju, ne žanju niti sabiru u žitnice, pa ipak ih hrani vaš nebeski Otac. Zar niste vi vredniji od njih?',
          'Behold the fowls of the air: for they sow not, neither do they reap, nor gather into barns; yet your heavenly Father feedeth them. Are ye not much better than they?',
        ),
        reference: const L10nText('Matej 6,26', 'Matthew 6:26'),
        place: const BiblePlace('Matthew', 'Matej', 6, 26),
      ),
      PictureSlide(
        id: 'house-rock',
        drawing: houseOnRock,
        title: const L10nText('Kuća na stijeni', 'The house on the rock'),
        text: const L10nText(
          'Na kraju govora Isus je ispričao o dvjema kućama. Izvana su bile iste. Razliku je pokazala tek oluja. Nije dovoljno slušati lijepe riječi, treba na njima i graditi.',
          'At the end of the sermon Jesus told of two houses. From outside they looked the same. Only the storm showed the difference. It is not enough to listen to fine words, one must build on them.',
        ),
        quote: const L10nText(
          'Zapljušti kiša, navale bujice, duhnu vjetrovi i sruče se na tu kuću, ali ona ne pada. Jer – utemeljena je na stijeni.',
          'And the rain descended, and the floods came, and the winds blew, and beat upon that house; and it fell not: for it was founded upon a rock.',
        ),
        reference: const L10nText('Matej 7,25', 'Matthew 7:25'),
        place: const BiblePlace('Matthew', 'Matej', 7, 25),
      ),
      PictureSlide(
        id: 'sower',
        drawing: sowerInField,
        title: const L10nText('Sijač', 'The sower'),
        text: const L10nText(
          'Isus je najradije govorio u pričama. Sijač je bacao sjeme posvuda: na put, na kamen, u trnje i u dobru zemlju. Sjeme je bilo svugdje isto, Božja riječ. Pitanje je samo kakva je zemlja moje srce.',
          'Jesus liked best to speak in stories. A sower scattered seed everywhere: on the path, on stones, among thorns and on good soil. The seed was the same everywhere, the word of God. The only question is what kind of soil my heart is.',
        ),
        quote: const L10nText(
          'Nešto napokon pade na dobru zemlju i davaše plod: jedno stostruk, drugo šezdesetostruk, treće tridesetostruk.',
          'But other fell into good ground, and brought forth fruit, some an hundredfold, some sixtyfold, some thirtyfold.',
        ),
        reference: const L10nText('Matej 13,8', 'Matthew 13:8'),
        place: const BiblePlace('Matthew', 'Matej', 13, 8),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Isusove priče o milosrđu', 'Jesus’ Stories of Mercy'),
    when: const L10nText('Oko 29. po Kr.', 'Around AD 29'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'good-samaritan',
        drawing: goodSamaritan,
        title: const L10nText('Milosrdni Samarijanac', 'The Good Samaritan'),
        text: const L10nText(
          '„Tko je moj bližnji?” pitao je zakonoznanac. Isus mu je ispričao o čovjeku kojega su razbojnici ostavili polumrtva kraj puta. Svećenik i levit prošli su mimo. Zaustavio se Samarijanac, stranac i protivnik. „Idi pa i ti čini tako!” rekao je Isus.',
          '“Who is my neighbour?” asked a teacher of the law. Jesus told him of a man whom robbers left half dead by the road. A priest and a Levite walked past. The one who stopped was a Samaritan, a foreigner and an enemy. “Go and do the same,” said Jesus.',
        ),
        quote: const L10nText(
          'Neki Samarijanac putujući dođe do njega, vidje ga, sažali se pa mu pristupi i povije rane zalivši ih uljem i vinom.',
          'But a certain Samaritan, as he journeyed, came where he was: and when he saw him, he had compassion on him, And went to him, and bound up his wounds, pouring in oil and wine.',
        ),
        reference: const L10nText('Luka 10,33–34', 'Luke 10:33–34'),
        place: const BiblePlace('Luke', 'Luka', 10, 33),
      ),
      PictureSlide(
        id: 'lost-flock',
        drawing: lostFlock,
        title: const L10nText('Sto ovaca', 'A hundred sheep'),
        text: const L10nText(
          'Pobožni su ljudi prigovarali Isusu što jede s grešnicima. A on im je ispričao ovu priču. Bio jednom pastir koji je imao sto ovaca.',
          'The pious complained that Jesus ate with sinners. So he told them this story. There was once a shepherd who had a hundred sheep.',
        ),
        quote: const L10nText(
          'Stoga farizeji i pismoznanci mrmljahu: „Ovaj prima grešnike, i blaguje s njima.”',
          'And the Pharisees and scribes murmured, saying, This man receiveth sinners, and eateth with them.',
        ),
        reference: const L10nText('Luka 15,2', 'Luke 15:2'),
        place: const BiblePlace('Luke', 'Luka', 15, 2),
      ),
      PictureSlide(
        id: 'lost-alone',
        drawing: lostAlone,
        title: const L10nText('Jedna se izgubila', 'One is lost'),
        text: const L10nText(
          'Jednoga dana jedna se izgubila. Ostala je sama, daleko od stada. Devedeset i devet ih je još bilo na broju, i netko bi rekao da je to dovoljno.',
          'One day one of them got lost. It was all alone, far from the flock. Ninety-nine were still there, and some would say that was enough.',
        ),
        quote: const L10nText(
          'Tako ni Otac vaš, koji je na nebesima, neće da propadne ni jedan od ovih malenih.',
          'Even so it is not the will of your Father which is in heaven, that one of these little ones should perish.',
        ),
        reference: const L10nText('Matej 18,14', 'Matthew 18:14'),
        place: const BiblePlace('Matthew', 'Matej', 18, 14),
      ),
      PictureSlide(
        id: 'lost-search',
        drawing: lostSearch,
        title: const L10nText('Pastir traži', 'The shepherd searches'),
        text: const L10nText(
          'Pastir je ostavio devedeset i devet ovaca i krenuo za onom jednom. Nije odustao dok je nije našao.',
          'The shepherd left the ninety-nine and went after the one. He did not give up until he found it.',
        ),
        quote: const L10nText(
          'Tko to od vas, ako ima sto ovaca pa izgubi jednu od njih, ne ostavi onih devedeset i devet u pustinji te pođe za izgubljenom dok je ne nađe?',
          'What man of you, having an hundred sheep, if he lose one of them, doth not leave the ninety and nine in the wilderness, and go after that which is lost, until he find it?',
        ),
        reference: const L10nText('Luka 15,4', 'Luke 15:4'),
        place: const BiblePlace('Luke', 'Luka', 15, 4),
      ),
      PictureSlide(
        id: 'lost-found',
        drawing: lostFound,
        title: const L10nText('Našao ju je', 'He finds it'),
        text: const L10nText(
          'I našao ju je. Nije se ljutio na nju, samo se radovao. Isus je za sebe rekao da je on taj pastir.',
          'And he did find it. He was not angry with it, only glad. Jesus said of himself that he is that shepherd.',
        ),
        quote: const L10nText(
          'Ja sam pastir dobri. Pastir dobri život svoj polaže za ovce.',
          'I am the good shepherd: the good shepherd giveth his life for the sheep.',
        ),
        reference: const L10nText('Ivan 10,11', 'John 10:11'),
        place: const BiblePlace('John', 'Ivan', 10, 11),
      ),
      PictureSlide(
        id: 'lost-home',
        drawing: lostHome,
        title: const L10nText('Radost na nebu', 'Joy in heaven'),
        text: const L10nText(
          'Stavio ju je na ramena, odnio kući i pozvao prijatelje: „Radujte se sa mnom!” Tako se, kaže Isus, i nebo raduje svakome tko se vrati Bogu.',
          'He laid it on his shoulders, carried it home and called his friends: “Rejoice with me!” In the same way, says Jesus, heaven rejoices over everyone who turns back to God.',
        ),
        quote: const L10nText(
          'Kažem vam, tako će na nebu biti veća radost zbog jednog obraćena grešnika nego li zbog devedeset i devet pravednika kojima ne treba obraćenja.',
          'I say unto you, that likewise joy shall be in heaven over one sinner that repenteth, more than over ninety and nine just persons, which need no repentance.',
        ),
        reference: const L10nText('Luka 15,7', 'Luke 15:7'),
        place: const BiblePlace('Luke', 'Luka', 15, 7),
      ),
      PictureSlide(
        id: 'prodigal-pigs',
        drawing: prodigalWithPigs,
        title: const L10nText('Sin koji je otišao', 'The son who left'),
        text: const L10nText(
          'Mlađi je sin uzeo svoj dio nasljedstva, otišao daleko i sve potrošio. Kad je nastala glad, čuvao je svinje i bio gladniji od njih. Tada je došao k sebi i odlučio se vratiti, makar kao sluga.',
          'The younger son took his share of the inheritance, went far away and spent it all. When famine came, he looked after pigs and was hungrier than they were. Then he came to his senses and decided to go back, even as a servant.',
        ),
        quote: const L10nText(
          'Oče, sagriješih protiv Neba i pred tobom! Nisam više dostojan zvati se sinom tvojim.',
          'Father, I have sinned against heaven, and before thee, And am no more worthy to be called thy son.',
        ),
        reference: const L10nText('Luka 15,18–19', 'Luke 15:18–19'),
        place: const BiblePlace('Luke', 'Luka', 15, 18),
      ),
      PictureSlide(
        id: 'prodigal-returns',
        drawing: prodigalReturns,
        title: const L10nText('Otac koji trči', 'The father who runs'),
        text: const L10nText(
          'Nije stigao izreći pripremljene riječi. Otac ga je ugledao izdaleka i potrčao. Dao mu je najbolju haljinu, prsten i gozbu. Stariji se brat naljutio, a otac je izašao i po njega. Takav je Bog, kaže Isus.',
          'He had no time to say the words he had prepared. His father saw him from far away and ran. He gave him the best robe, a ring and a feast. The elder brother was angry, and the father went out to him too. That is what God is like, says Jesus.',
        ),
        quote: const L10nText(
          'Dok je još bio daleko, njegov ga otac ugleda, ganu se, potrča, pade mu oko vrata i izljubi ga.',
          'But when he was yet a great way off, his father saw him, and had compassion, and ran, and fell on his neck, and kissed him.',
        ),
        reference: const L10nText('Luka 15,20', 'Luke 15:20'),
        place: const BiblePlace('Luke', 'Luka', 15, 20),
      ),
      PictureSlide(
        id: 'pharisee',
        drawing: phariseeAndPublican,
        title: const L10nText(
          'Farizej i carinik',
          'The Pharisee and the tax collector',
        ),
        text: const L10nText(
          'Dvojica su došla u Hram moliti. Prvi je nabrajao svoja dobra djela i zahvaljivao što nije kao drugi. Drugi je stajao na kraju i nije se usudio ni pogledati gore. Kući je opravdan otišao onaj drugi.',
          'Two men came to the Temple to pray. The first listed his good deeds and gave thanks that he was not like others. The second stood at the back and did not dare to look up. It was the second who went home forgiven.',
        ),
        quote: const L10nText(
          'Bože milostiv budi meni grešniku!',
          'God be merciful to me a sinner.',
        ),
        reference: const L10nText('Luka 18,13', 'Luke 18:13'),
        place: const BiblePlace('Luke', 'Luka', 18, 13),
      ),
      PictureSlide(
        id: 'least-of-these',
        drawing: sheepAndGoats,
        title: const L10nText('Meni ste učinili', 'You did it to me'),
        text: const L10nText(
          'Isus je govorio i o kraju svijeta. Kralj neće pitati koliko smo znali ni što smo posjedovali. Pitat će jesmo li nahranili gladne, primili stranca, posjetili bolesne i zatvorene. U svakome od njih bio je on.',
          'Jesus also spoke about the end of the world. The King will not ask how much we knew or owned. He will ask whether we fed the hungry, welcomed the stranger, visited the sick and those in prison. In each of them it was he.',
        ),
        quote: const L10nText(
          'Što god učiniste jednomu od ove moje najmanje braće, meni učiniste!',
          'Inasmuch as ye have done it unto one of the least of these my brethren, ye have done it unto me.',
        ),
        reference: const L10nText('Matej 25,40', 'Matthew 25:40'),
        place: const BiblePlace('Matthew', 'Matej', 25, 40),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Čudesa i susreti', 'Miracles and Meetings'),
    when: const L10nText('Oko 28.–30. po Kr.', 'Around AD 28–30'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'paralytic',
        drawing: paralyticThroughRoof,
        title: const L10nText('Kroz krov', 'Through the roof'),
        text: const L10nText(
          'U Kafarnaumu su četvorica nosila uzetog prijatelja, ali se zbog gužve nije moglo do Isusa. Popeli su se na krov, otkrili ga i spustili nosiljku. Isus je vidio njihovu vjeru i dao bolesniku više nego što su tražili: najprije oproštenje, a zatim i zdravlje.',
          'In Capernaum four men carried a paralysed friend, but the crowd would not let them reach Jesus. They climbed onto the roof, opened it and lowered the mat. Jesus saw their faith and gave the man more than they had asked for: first forgiveness, and then health.',
        ),
        quote: const L10nText(
          'Vidjevši njihovu vjeru, kaže Isus uzetome: „Sinko! Otpuštaju ti se grijesi.”',
          'When Jesus saw their faith, he said unto the sick of the palsy, Son, thy sins be forgiven thee.',
        ),
        reference: const L10nText('Marko 2,5', 'Mark 2:5'),
        place: const BiblePlace('Mark', 'Marko', 2, 5),
      ),
      PictureSlide(
        id: 'jairus',
        drawing: jairusDaughter,
        title: const L10nText('Djevojko, ustani!', 'Little girl, arise!'),
        text: const L10nText(
          'Jairova je kći umirala. Dok je Isus išao k njoj, putem je ozdravio ženu koja je dvanaest godina krvarila. Tada je stigla vijest da je djevojčica umrla. „Ne boj se, samo vjeruj”, rekao je Isus ocu, ušao i uzeo je za ruku.',
          'The daughter of Jairus was dying. While Jesus was on his way, he healed a woman who had been bleeding for twelve years. Then the news came that the girl had died. “Do not be afraid, only believe,” Jesus told her father, and he went in and took her by the hand.',
        ),
        quote: const L10nText(
          '„Talita, kum!” što znači: „Djevojko! Zapovijedam ti, ustani!”',
          'Talitha cumi; which is, being interpreted, Damsel, I say unto thee, arise.',
        ),
        reference: const L10nText('Marko 5,41', 'Mark 5:41'),
        place: const BiblePlace('Mark', 'Marko', 5, 41),
      ),
      PictureSlide(
        id: 'storm-departure',
        drawing: stormDeparture,
        title: const L10nText('Na drugu obalu', 'To the other side'),
        text: const L10nText(
          'Jedne večeri Isus reče učenicima: „Prijeđimo na drugu obalu!” Ostavili su mnoštvo i otisnuli se na jezero, a pratile su ih i druge lađe.',
          'One evening Jesus said to his disciples: “Let us cross to the other side.” They left the crowd and set out on the lake, and other boats went with them.',
        ),
        quote: const L10nText(
          'Oni otpuste mnoštvo i povezu Isusa kako već bijaše u lađi. A pratile su ga i druge lađe.',
          'And when they had sent away the multitude, they took him even as he was in the ship. And there were also with him other little ships.',
        ),
        reference: const L10nText('Marko 4,36', 'Mark 4:36'),
        place: const BiblePlace('Mark', 'Marko', 4, 36),
      ),
      PictureSlide(
        id: 'storm-waves',
        drawing: stormWaves,
        title: const L10nText('Oluja na jezeru', 'The storm on the lake'),
        text: const L10nText(
          'Odjednom se podigla žestoka oluja. Valovi su udarali u lađu i već su je gotovo napunili vodom. Uplašili su se i iskusni ribari.',
          'All at once a fierce storm came up. The waves beat against the boat until it was almost full of water. Even experienced fishermen were afraid.',
        ),
        quote: const L10nText(
          'Najednom nasta žestoka oluja, na lađu navale valovi te su je već gotovo napunili.',
          'And there arose a great storm of wind, and the waves beat into the ship, so that it was now full.',
        ),
        reference: const L10nText('Marko 4,37', 'Mark 4:37'),
        place: const BiblePlace('Mark', 'Marko', 4, 37),
      ),
      PictureSlide(
        id: 'storm-asleep',
        drawing: stormAsleep,
        title: const L10nText('Isus spava', 'Jesus sleeps'),
        text: const L10nText(
          'A Isus je na krmi spavao, s glavom na uzglavku. Učenici su ga probudili i pitali ono što i mi pitamo kad nam je teško.',
          'But Jesus was asleep in the stern, his head on a cushion. The disciples woke him and asked what we too ask when times are hard.',
        ),
        quote: const L10nText(
          'Učitelju! Zar ne mariš što ginemo?',
          'Master, carest thou not that we perish?',
        ),
        reference: const L10nText('Marko 4,38', 'Mark 4:38'),
        place: const BiblePlace('Mark', 'Marko', 4, 38),
      ),
      PictureSlide(
        id: 'storm-command',
        drawing: stormCommand,
        title: const L10nText('Utihni!', 'Be still!'),
        text: const L10nText(
          'Isus je ustao, zaprijetio vjetru i progovorio moru, kao što se govori nemirnom djetetu.',
          'Jesus stood up, rebuked the wind and spoke to the sea, as one speaks to a restless child.',
        ),
        quote: const L10nText(
          'On se probudi, zaprijeti vjetru i reče moru: „Utihni! Umukni!” I smiri se vjetar i nasta velika utiha.',
          'And he arose, and rebuked the wind, and said unto the sea, Peace, be still. And the wind ceased, and there was a great calm.',
        ),
        reference: const L10nText('Marko 4,39', 'Mark 4:39'),
        place: const BiblePlace('Mark', 'Marko', 4, 39),
      ),
      PictureSlide(
        id: 'storm-calm',
        drawing: stormCalm,
        title: const L10nText('Velika tišina', 'A great calm'),
        text: const L10nText(
          'Vjetar je stao i nastala je velika tišina. „Zašto se bojite?” upitao ih je. „Zar još nemate vjere?” A oni su se pitali tko je on.',
          'The wind dropped and there was a great calm. “Why are you afraid?” he asked them. “Do you still have no faith?” And they wondered who he was.',
        ),
        quote: const L10nText(
          'Tko li je ovaj da mu se i vjetar i more pokoravaju?',
          'What manner of man is this, that even the wind and the sea obey him?',
        ),
        reference: const L10nText('Marko 4,41', 'Mark 4:41'),
        place: const BiblePlace('Mark', 'Marko', 4, 41),
      ),
      PictureSlide(
        id: 'loaves',
        drawing: loavesAndFish,
        title: const L10nText('Pet kruhova i dvije ribe', 'Five loaves and two fish'),
        text: const L10nText(
          'Više od pet tisuća ljudi bilo je gladno, a jedan je dječak imao pet kruhova i dvije ribe. Dao je sve što ima. Isus je zahvalio, razdijelio, i svi su se nasitili, a ostalo je još dvanaest košara. Poslije je rekao da je pravi kruh on sam.',
          'More than five thousand people were hungry, and one boy had five loaves and two fish. He gave all he had. Jesus gave thanks and shared it out, everyone ate their fill, and twelve baskets were left over. Afterwards he said that the true bread is he himself.',
        ),
        quote: const L10nText(
          'Ja sam kruh života. Tko dolazi k meni, neće ogladnjeti; tko vjeruje u mene, neće ožednjeti nikada.',
          'I am the bread of life: he that cometh to me shall never hunger; and he that believeth on me shall never thirst.',
        ),
        reference: const L10nText('Ivan 6,35', 'John 6:35'),
        place: const BiblePlace('John', 'Ivan', 6, 35),
      ),
      PictureSlide(
        id: 'walking-water',
        drawing: walkingOnWater,
        title: const L10nText('Hod po vodi', 'Walking on the water'),
        text: const L10nText(
          'Noću, na uzburkanom jezeru, Isus je učenicima došao hodeći po vodi. Petar mu je krenuo u susret. Dok je gledao Isusa, hodao je. Kad je pogledao vjetar, počeo je tonuti i zavapio najkraću molitvu.',
          'At night, on the rough lake, Jesus came to his disciples walking on the water. Peter set out to meet him. As long as he looked at Jesus, he walked. When he looked at the wind, he began to sink and cried out the shortest of prayers.',
        ),
        quote: const L10nText(
          '„Gospodine, spasi me!” Isus odmah pruži ruku, dohvati ga i kaže mu: „Malovjerni, zašto si posumnjao?”',
          'Lord, save me. And immediately Jesus stretched forth his hand, and caught him, and said unto him, O thou of little faith, wherefore didst thou doubt?',
        ),
        reference: const L10nText('Matej 14,30–31', 'Matthew 14:30–31'),
        place: const BiblePlace('Matthew', 'Matej', 14, 30),
      ),
      PictureSlide(
        id: 'peter-keys',
        drawing: peterAndKeys,
        title: const L10nText('Ti si Petar', 'You are Peter'),
        text: const L10nText(
          '„A vi, što vi kažete, tko sam ja?” upitao je Isus učenike. Šimun je odgovorio: „Ti si Krist, Sin Boga živoga.” Isus mu je dao novo ime, Petar, što znači stijena, i povjerio mu ključeve kraljevstva nebeskoga.',
          '“And you, who do you say I am?” Jesus asked his disciples. Simon answered: “You are the Christ, the Son of the living God.” Jesus gave him a new name, Peter, which means rock, and entrusted him with the keys of the kingdom of heaven.',
        ),
        quote: const L10nText(
          'Ti si Petar-Stijena i na toj stijeni sagradit ću Crkvu svoju i vrata paklena neće je nadvladati.',
          'Thou art Peter, and upon this rock I will build my church; and the gates of hell shall not prevail against it.',
        ),
        reference: const L10nText('Matej 16,18', 'Matthew 16:18'),
        place: const BiblePlace('Matthew', 'Matej', 16, 18),
      ),
      PictureSlide(
        id: 'transfiguration',
        drawing: transfiguration,
        title: const L10nText('Preobraženje', 'The Transfiguration'),
        text: const L10nText(
          'Isus je učenicima rekao da će trpjeti i umrijeti, i to ih je slomilo. Zato je trojicu poveo na visoku goru. Ondje mu je lice zasjalo kao sunce, a uz njega su stajali Mojsije i Ilija. Vidjeli su slavu prije križa, da bi je se u tami sjećali.',
          'Jesus told his disciples that he would suffer and die, and it broke their hearts. So he took three of them up a high mountain. There his face shone like the sun, and beside him stood Moses and Elijah. They saw the glory before the cross, so that they would remember it in the dark.',
        ),
        quote: const L10nText(
          'Ovo je Sin moj, Ljubljeni! U njemu mi sva milina! Slušajte ga!',
          'This is my beloved Son, in whom I am well pleased; hear ye him.',
        ),
        reference: const L10nText('Matej 17,5', 'Matthew 17:5'),
        place: const BiblePlace('Matthew', 'Matej', 17, 5),
      ),
      PictureSlide(
        id: 'children',
        drawing: childrenComeToJesus,
        title: const L10nText('Pustite djecu k meni', 'Let the children come'),
        text: const L10nText(
          'Ljudi su Isusu donosili djecu, a učenici su ih tjerali jer su smetali. Isus se na to naljutio. Zagrlio je djecu i blagoslovio ih. Kraljevstvo Božje ne zaslužuje se, nego prima, onako kako dijete prima dar.',
          'People brought children to Jesus, and the disciples sent them away as a nuisance. That made Jesus angry. He hugged the children and blessed them. The kingdom of God is not earned but received, the way a child receives a gift.',
        ),
        quote: const L10nText(
          'Pustite dječicu neka dolaze k meni; ne priječite im jer takvih je kraljevstvo Božje!',
          'Suffer the little children to come unto me, and forbid them not: for of such is the kingdom of God.',
        ),
        reference: const L10nText('Marko 10,14', 'Mark 10:14'),
        place: const BiblePlace('Mark', 'Marko', 10, 14),
      ),
      PictureSlide(
        id: 'bartimaeus',
        drawing: blindBartimaeus,
        title: const L10nText('Slijepi Bartimej', 'Blind Bartimaeus'),
        text: const L10nText(
          'Bartimej je sjedio kraj puta u Jerihonu i prosio. Čuo je da prolazi Isus i počeo vikati. Što su ga više ušutkivali, vikao je glasnije. Isus se zaustavio i upitao: „Što hoćeš da ti učinim?” „Da progledam.” I progledao je i pošao za njim.',
          'Bartimaeus sat by the road in Jericho, begging. He heard that Jesus was passing and began to shout. The more they hushed him, the louder he called. Jesus stopped and asked: “What do you want me to do for you?” “That I may see.” And he saw, and followed him.',
        ),
        quote: const L10nText(
          'Sine Davidov, Isuse, smiluj mi se!',
          'Jesus, thou Son of David, have mercy on me.',
        ),
        reference: const L10nText('Marko 10,47', 'Mark 10:47'),
        place: const BiblePlace('Mark', 'Marko', 10, 47),
      ),
      PictureSlide(
        id: 'zacchaeus',
        drawing: zacchaeusInTree,
        title: const L10nText('Zakej na smokvi', 'Zacchaeus in the tree'),
        text: const L10nText(
          'Zakej je bio bogat, nizak i omražen, jer je varao pri ubiranju poreza. Popeo se na stablo samo da vidi Isusa. A Isus ga je pozvao po imenu i došao mu u kuću. Zakej je pola imanja dao siromasima, a prevarenima vratio četverostruko.',
          'Zacchaeus was rich, short and hated, because he cheated when collecting taxes. He climbed a tree just to see Jesus. And Jesus called him by name and came to his house. Zacchaeus gave half of his goods to the poor and paid back four times over those he had cheated.',
        ),
        quote: const L10nText(
          'Ta Sin Čovječji dođe potražiti i spasiti izgubljeno!',
          'For the Son of man is come to seek and to save that which was lost.',
        ),
        reference: const L10nText('Luka 19,10', 'Luke 19:10'),
        place: const BiblePlace('Luke', 'Luka', 19, 10),
      ),
      PictureSlide(
        id: 'martha-mary',
        drawing: marthaAndMary,
        title: const L10nText('Marta i Marija', 'Martha and Mary'),
        text: const L10nText(
          'Isus je rado dolazio prijateljima u Betaniju. Marta je trčala oko posluživanja, a sestra Marija sjela mu je do nogu i slušala. Marta se požalila. Isus nije prezreo njezin trud, samo ju je podsjetio što je prvo.',
          'Jesus loved to visit his friends in Bethany. Martha was busy with all the serving, while her sister Mary sat at his feet and listened. Martha complained. Jesus did not despise her work, he only reminded her what comes first.',
        ),
        quote: const L10nText(
          'Marta, Marta! Brineš se i uznemiruješ za mnogo, a jedno je potrebno.',
          'Martha, Martha, thou art careful and troubled about many things: But one thing is needful.',
        ),
        reference: const L10nText('Luka 10,41–42', 'Luke 10:41–42'),
        place: const BiblePlace('Luke', 'Luka', 10, 41),
      ),
      PictureSlide(
        id: 'adulteress',
        drawing: adulteressForgiven,
        title: const L10nText('Tko je bez grijeha', 'Whoever is without sin'),
        text: const L10nText(
          'Doveli su pred Isusa ženu uhvaćenu u preljubu i htjeli je kamenovati. On se sagnuo i pisao po zemlji. Zatim je rekao jednu rečenicu, i otišli su jedan po jedan, najprije stariji. „Ni ja te ne osuđujem”, rekao joj je. „Idi i više ne griješi.”',
          'They brought before Jesus a woman caught in adultery and wanted to stone her. He bent down and wrote on the ground. Then he said one sentence, and they left one by one, the oldest first. “Neither do I condemn you,” he told her. “Go, and sin no more.”',
        ),
        quote: const L10nText(
          'Tko je od vas bez grijeha, neka prvi na nju baci kamen.',
          'He that is without sin among you, let him first cast a stone at her.',
        ),
        reference: const L10nText('Ivan 8,7', 'John 8:7'),
        place: const BiblePlace('John', 'Ivan', 8, 7),
      ),
      PictureSlide(
        id: 'lazarus',
        drawing: lazarusRaised,
        title: const L10nText('Lazare, izlazi!', 'Lazarus, come out!'),
        text: const L10nText(
          'Lazar, brat Marte i Marije, bio je već četiri dana u grobu. Pred grobom prijatelja Isus je zaplakao. Zatim ga je zazvao po imenu, i mrtvac je izašao. Zbog toga su neki povjerovali, a drugi odlučili da Isus mora umrijeti.',
          'Lazarus, the brother of Martha and Mary, had been in the tomb for four days. At his friend’s grave Jesus wept. Then he called him by name, and the dead man came out. Because of this some believed, and others decided that Jesus must die.',
        ),
        quote: const L10nText(
          'Ja sam uskrsnuće i život: tko u mene vjeruje, ako i umre, živjet će.',
          'I am the resurrection, and the life: he that believeth in me, though he were dead, yet shall he live.',
        ),
        reference: const L10nText('Ivan 11,25', 'John 11:25'),
        place: const BiblePlace('John', 'Ivan', 11, 25),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Muka i smrt', 'Suffering and Death'),
    when: const L10nText('Oko 30. po Kr.', 'Around AD 30'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'palm-sunday',
        drawing: palmSunday,
        title: const L10nText('Ulazak u Jeruzalem', 'The entry into Jerusalem'),
        text: const L10nText(
          'Isus je u Jeruzalem ušao na magarcu, kao što je najavio prorok Zaharija. Kraljevi u rat jašu na konju, a on dolazi u miru. Ljudi su prostirali haljine i mahali granama. Za nekoliko dana ista će ulica vikati: „Raspni ga!”',
          'Jesus entered Jerusalem on a donkey, as the prophet Zechariah had foretold. Kings ride to war on a horse, but he came in peace. People spread their cloaks and waved branches. Within a few days the same streets would shout: “Crucify him!”',
        ),
        quote: const L10nText(
          'Hosana Sinu Davidovu! Blagoslovljen Onaj koji dolazi u ime Gospodnje! Hosana u visinama!',
          'Hosanna to the Son of David: Blessed is he that cometh in the name of the Lord; Hosanna in the highest.',
        ),
        reference: const L10nText('Matej 21,9', 'Matthew 21:9'),
        place: const BiblePlace('Matthew', 'Matej', 21, 9),
      ),
      PictureSlide(
        id: 'cleansing',
        drawing: cleansingTemple,
        title: const L10nText('Isus čisti Hram', 'Jesus cleanses the Temple'),
        text: const L10nText(
          'U dvorištu Hrama trgovci su mijenjali novac i prodavali životinje. Tko je htio moliti, najprije je morao platiti. Isus je isprevrtao stolove i istjerao ih. Svećenički su glavari tada počeli tražiti način da ga ubiju.',
          'In the Temple court merchants were changing money and selling animals. Whoever wanted to pray first had to pay. Jesus overturned the tables and drove them out. From then on the chief priests looked for a way to kill him.',
        ),
        quote: const L10nText(
          'Dom će se moj zvati Dom molitve, a vi od njega činite pećinu razbojničku.',
          'My house shall be called the house of prayer; but ye have made it a den of thieves.',
        ),
        reference: const L10nText('Matej 21,13', 'Matthew 21:13'),
        place: const BiblePlace('Matthew', 'Matej', 21, 13),
      ),
      PictureSlide(
        id: 'footwashing',
        drawing: footwashing,
        title: const L10nText(
          'Isus pere noge učenicima',
          'Jesus washes his disciples’ feet',
        ),
        text: const L10nText(
          'Na posljednjoj je večeri Isus ustao, opasao se ručnikom i prao učenicima noge. To je bio posao najnižega sluge. Petar se bunio. A Isus im je ostavio novu zapovijed.',
          'At the last supper Jesus got up, tied a towel around himself and washed his disciples’ feet. That was the work of the lowest servant. Peter protested. And Jesus left them a new commandment.',
        ),
        quote: const L10nText(
          'Zapovijed vam novu dajem: ljubite jedni druge; kao što sam ja ljubio vas tako i vi ljubite jedni druge.',
          'A new commandment I give unto you, That ye love one another; as I have loved you, that ye also love one another.',
        ),
        reference: const L10nText('Ivan 13,34', 'John 13:34'),
        place: const BiblePlace('John', 'Ivan', 13, 34),
      ),
      PictureSlide(
        id: 'last-supper',
        drawing: easterSupper,
        title: const L10nText('Posljednja večera', 'The Last Supper'),
        text: const L10nText(
          'Bila je pashalna noć, spomen na izlazak iz Egipta. Isus je uzeo kruh, zahvalio, razlomio ga i dao učenicima, a zatim i čašu. Sada je on Jaganjac čija krv spašava. Njegove se riječi ponavljaju na svakoj misi.',
          'It was Passover night, in memory of the exodus from Egypt. Jesus took bread, gave thanks, broke it and gave it to his disciples, and then the cup. Now he is the Lamb whose blood saves. His words are repeated at every Mass.',
        ),
        quote: const L10nText(
          'Ovo je tijelo moje koje se za vas predaje. Ovo činite meni na spomen.',
          'This is my body which is given for you: this do in remembrance of me.',
        ),
        reference: const L10nText('Luka 22,19', 'Luke 22:19'),
        place: const BiblePlace('Luke', 'Luka', 22, 19),
      ),
      PictureSlide(
        id: 'gethsemane',
        drawing: easterGarden,
        title: const L10nText('U Getsemanskom vrtu', 'In the garden of Gethsemane'),
        text: const L10nText(
          'Zatim je otišao na Maslinsku goru i molio. Bojao se, i znoj mu je kapao kao krv. Zamolio je učenike da bdiju s njim, a oni su zaspali od žalosti.',
          'Then he went to the Mount of Olives and prayed. He was afraid, and his sweat fell like blood. He had asked his disciples to keep watch with him, but they fell asleep from sorrow.',
        ),
        quote: const L10nText(
          'Oče! Ako hoćeš, otkloni ovu čašu od mene. Ali ne moja volja, nego tvoja neka bude!',
          'Father, if thou be willing, remove this cup from me: nevertheless not my will, but thine, be done.',
        ),
        reference: const L10nText('Luka 22,42', 'Luke 22:42'),
        place: const BiblePlace('Luke', 'Luka', 22, 42),
      ),
      PictureSlide(
        id: 'judas',
        drawing: kissOfJudas,
        title: const L10nText('Judin poljubac', 'The kiss of Judas'),
        text: const L10nText(
          'Juda, jedan od dvanaestorice, prodao je Isusa za trideset srebrnika. Doveo je naoružane ljude i pokazao im ga poljupcem. Petar je potegao mač, ali Isus mu je rekao da ga spremi. Učenici su se razbježali.',
          'Judas, one of the twelve, sold Jesus for thirty pieces of silver. He brought armed men and pointed him out with a kiss. Peter drew a sword, but Jesus told him to put it away. The disciples ran.',
        ),
        quote: const L10nText(
          'Juda, poljupcem Sina Čovječjeg predaješ?',
          'Judas, betrayest thou the Son of man with a kiss?',
        ),
        reference: const L10nText('Luka 22,48', 'Luke 22:48'),
        place: const BiblePlace('Luke', 'Luka', 22, 48),
      ),
      PictureSlide(
        id: 'peter-denies',
        drawing: peterDenies,
        title: const L10nText('Petar i pijetao', 'Peter and the rooster'),
        text: const L10nText(
          'Petar je izdaleka pošao za njim i grijao se uz vatru u dvorištu. Tri su ga puta prepoznali i tri je puta rekao da Isusa ne poznaje. Zapjevao je pijetao, a Isus se okrenuo i pogledao ga.',
          'Peter followed at a distance and warmed himself by the fire in the courtyard. Three times they recognised him, and three times he said he did not know Jesus. The rooster crowed, and Jesus turned and looked at him.',
        ),
        quote: const L10nText(
          'I iziđe te gorko zaplaka.',
          'And Peter went out, and wept bitterly.',
        ),
        reference: const L10nText('Luka 22,62', 'Luke 22:62'),
        place: const BiblePlace('Luke', 'Luka', 22, 62),
      ),
      PictureSlide(
        id: 'pilate',
        drawing: jesusBeforePilate,
        title: const L10nText('Pred Pilatom', 'Before Pilate'),
        text: const L10nText(
          'Rimski upravitelj Pilat nije našao na Isusu nikakve krivnje. Dao ga je bičevati, a vojnici su mu iz ruganja stavili trnovu krunu i plašt. Svjetina je tražila da oslobodi razbojnika Barabu. Pilat je oprao ruke i predao Isusa da ga razapnu.',
          'The Roman governor Pilate found no guilt in Jesus. He had him scourged, and in mockery the soldiers gave him a crown of thorns and a cloak. The crowd wanted the robber Barabbas set free. Pilate washed his hands and handed Jesus over to be crucified.',
        ),
        quote: const L10nText(
          'Kraljevstvo moje nije od ovoga svijeta … Ja sam se zato rodio i došao na svijet da svjedočim za istinu.',
          'My kingdom is not of this world … To this end was I born, and for this cause came I into the world, that I should bear witness unto the truth.',
        ),
        reference: const L10nText('Ivan 18,36–37', 'John 18:36–37'),
        place: const BiblePlace('John', 'Ivan', 18, 36),
      ),
      PictureSlide(
        id: 'way-cross',
        drawing: wayOfTheCross,
        title: const L10nText('Križni put', 'The way of the cross'),
        text: const L10nText(
          'Isus je nosio križ kroz grad. Kad više nije mogao, vojnici su prisilili Šimuna iz Cirene da mu pomogne. Žene su plakale za njim, a on je i tada mislio na njih.',
          'Jesus carried his cross through the city. When he could do no more, the soldiers forced Simon of Cyrene to help him. Women wept for him, and even then he was thinking of them.',
        ),
        quote: const L10nText(
          'I noseći svoj križ, iziđe on na mjesto zvano Lubanjsko, hebrejski Golgota.',
          'And he bearing his cross went forth into a place called the place of a skull, which is called in the Hebrew Golgotha.',
        ),
        reference: const L10nText('Ivan 19,17', 'John 19:17'),
        place: const BiblePlace('John', 'Ivan', 19, 17),
      ),
      PictureSlide(
        id: 'crucifixion',
        drawing: easterCross,
        title: const L10nText('Raspeće', 'The crucifixion'),
        text: const L10nText(
          'Razapeli su ga na Golgoti između dvojice razbojnika. Molio je za one koji su ga ubijali, a jednomu od razbojnika obećao raj. Ivanu je povjerio svoju majku. U podne se smračilo, a oko tri sata poslijepodne rekao je: „Dovršeno je!” I umro je za nas.',
          'They crucified him on Golgotha between two robbers. He prayed for those who were killing him and promised paradise to one of the robbers. He entrusted his mother to John. At noon it grew dark, and about three in the afternoon he said: “It is finished.” And he died for us.',
        ),
        quote: const L10nText(
          'Oče, oprosti im, ne znaju što čine!',
          'Father, forgive them; for they know not what they do.',
        ),
        reference: const L10nText('Luka 23,34', 'Luke 23:34'),
        place: const BiblePlace('Luke', 'Luka', 23, 34),
      ),
      PictureSlide(
        id: 'burial',
        drawing: burialOfJesus,
        title: const L10nText('Polaganje u grob', 'Laid in the tomb'),
        text: const L10nText(
          'Josip iz Arimateje usudio se zatražiti Isusovo tijelo. S Nikodemom ga je zavio u platno i položio u nov grob u stijeni, a na ulaz navalio velik kamen. Bio je petak navečer. Subota je bila tiha i činilo se da je svemu kraj.',
          'Joseph of Arimathea dared to ask for the body of Jesus. With Nicodemus he wrapped it in linen and laid it in a new tomb in the rock, and rolled a great stone across the entrance. It was Friday evening. Saturday was silent, and everything seemed to be over.',
        ),
        quote: const L10nText(
          'Josip uze tijelo, povi ga u čisto platno i položi u svoj novi grob koji bijaše isklesao u stijeni. Dokotrlja velik kamen na grobna vrata i otiđe.',
          'And when Joseph had taken the body, he wrapped it in a clean linen cloth, And laid it in his own new tomb, which he had hewn out in the rock: and he rolled a great stone to the door of the sepulchre, and departed.',
        ),
        reference: const L10nText('Matej 27,59–60', 'Matthew 27:59–60'),
        place: const BiblePlace('Matthew', 'Matej', 27, 59),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Uskrsnuće', 'The Resurrection'),
    when: const L10nText('Oko 30. po Kr.', 'Around AD 30'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'empty-tomb',
        drawing: easterTomb,
        title: const L10nText('Prazan grob', 'The empty tomb'),
        text: const L10nText(
          'U nedjelju rano ujutro žene su donijele miomirise na grob. Kamen je bio odmaknut, a grob prazan. Dva čovjeka u sjajnoj odjeći pitala su ih zašto Živoga traže ovdje.',
          'Early on Sunday morning the women brought spices to the tomb. The stone had been rolled away and the tomb was empty. Two men in shining clothes asked them why they were looking for the living one here.',
        ),
        quote: const L10nText(
          'Što tražite Živoga među mrtvima? Nije ovdje, nego uskrsnu!',
          'Why seek ye the living among the dead? He is not here, but is risen.',
        ),
        reference: const L10nText('Luka 24,5–6', 'Luke 24:5–6'),
        place: const BiblePlace('Luke', 'Luka', 24, 5),
      ),
      PictureSlide(
        id: 'risen',
        drawing: easterRisen,
        title: const L10nText('Marijo!', 'Mary!'),
        text: const L10nText(
          'Marija Magdalena plakala je u vrtu. Netko joj je prišao i ona je mislila da je vrtlar. A on ju je zazvao po imenu i tada ga je prepoznala. Isus je živ. Prva je to javila apostolima.',
          'Mary Magdalene was weeping in the garden. Someone came up to her, and she thought it was the gardener. Then he called her by name, and she knew him. Jesus is alive. She was the first to tell the apostles.',
        ),
        quote: const L10nText(
          'Kaže joj Isus: „Marijo!” Ona se okrene te će mu hebrejski: „Rabbuni!” – što znači: „Učitelju!”',
          'Jesus saith unto her, Mary. She turned herself, and saith unto him, Rabboni; which is to say, Master.',
        ),
        reference: const L10nText('Ivan 20,16', 'John 20:16'),
        place: const BiblePlace('John', 'Ivan', 20, 16),
      ),
      PictureSlide(
        id: 'emmaus',
        drawing: emmausSupper,
        title: const L10nText('Učenici u Emausu', 'The road to Emmaus'),
        text: const L10nText(
          'Dvojica učenika tužno su odlazila iz Jeruzalema. Pridružio im se neznanac i putem im tumačio Pisma. Navečer su ga zamolili da ostane. Kad je razlomio kruh, prepoznali su Isusa, a on im je iščeznuo s očiju. Iste su noći potrčali natrag.',
          'Two disciples were sadly leaving Jerusalem. A stranger joined them and explained the Scriptures to them on the way. In the evening they asked him to stay. When he broke the bread, they recognised Jesus, and he vanished from their sight. That same night they ran back.',
        ),
        quote: const L10nText(
          'Nije li gorjelo srce u nama dok nam je putem govorio, dok nam je otkrivao Pisma?',
          'Did not our heart burn within us, while he talked with us by the way, and while he opened to us the scriptures?',
        ),
        reference: const L10nText('Luka 24,32', 'Luke 24:32'),
        place: const BiblePlace('Luke', 'Luka', 24, 32),
      ),
      PictureSlide(
        id: 'thomas',
        drawing: doubtingThomas,
        title: const L10nText('Toma', 'Thomas'),
        text: const L10nText(
          'Isus je došao među apostole kroz zatvorena vrata i dao im Duha da opraštaju grijehe. Toma nije bio ondje i rekao je da neće vjerovati dok ne dotakne rane. Osam dana poslije Isus je opet došao, zbog njega. Toma je izrekao najljepše priznanje vjere.',
          'Jesus came among the apostles through closed doors and gave them the Spirit to forgive sins. Thomas was not there and said he would not believe until he touched the wounds. Eight days later Jesus came again, for him. Thomas then spoke the finest confession of faith.',
        ),
        quote: const L10nText(
          '„Gospodin moj i Bog moj!” Reče mu Isus: „Budući da si me vidio, povjerovao si. Blaženi koji ne vidješe, a vjeruju!”',
          'My Lord and my God. Jesus saith unto him, Thomas, because thou hast seen me, thou hast believed: blessed are they that have not seen, and yet have believed.',
        ),
        reference: const L10nText('Ivan 20,28–29', 'John 20:28–29'),
        place: const BiblePlace('John', 'Ivan', 20, 28),
      ),
      PictureSlide(
        id: 'lake-breakfast',
        drawing: breakfastByLake,
        title: const L10nText('Doručak na obali', 'Breakfast on the shore'),
        text: const L10nText(
          'Učenici su cijelu noć lovili i ništa nisu ulovili. U zoru ih je netko s obale poslao da bace mrežu još jednom, i bila je puna. Na obali je Isus već pekao ribu. Triput je pitao Petra voli li ga, jednom za svako zatajenje.',
          'The disciples fished all night and caught nothing. At dawn someone on the shore told them to cast the net once more, and it was full. On the shore Jesus was already cooking fish. Three times he asked Peter whether he loved him, once for each denial.',
        ),
        quote: const L10nText(
          '„Gospodine, ti sve znaš! Tebi je poznato da te volim.” Kaže mu Isus: „Pasi ovce moje!”',
          'Lord, thou knowest all things; thou knowest that I love thee. Jesus saith unto him, Feed my sheep.',
        ),
        reference: const L10nText('Ivan 21,17', 'John 21:17'),
        place: const BiblePlace('John', 'Ivan', 21, 17),
      ),
      PictureSlide(
        id: 'ascension',
        drawing: ascension,
        title: const L10nText('Uzašašće', 'The Ascension'),
        text: const L10nText(
          'Četrdeset je dana Isus dolazio među svoje. Zatim ih je izveo na goru, blagoslovio ih i uzdignuo se na nebo. Nije ih ostavio same: poslao ih je svim narodima i obećao da ostaje s njima.',
          'For forty days Jesus came among his own. Then he led them up a mountain, blessed them and was taken up to heaven. He did not leave them alone: he sent them to all nations and promised to stay with them.',
        ),
        quote: const L10nText(
          'Pođite dakle i učinite mojim učenicima sve narode … I evo, ja sam s vama u sve dane – do svršetka svijeta.',
          'Go ye therefore, and teach all nations … and, lo, I am with you alway, even unto the end of the world.',
        ),
        reference: const L10nText('Matej 28,19–20', 'Matthew 28:19–20'),
        place: const BiblePlace('Matthew', 'Matej', 28, 19),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Prva Crkva', 'The Early Church'),
    when: const L10nText('Oko 30.–62. po Kr.', 'Around AD 30–62'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'pentecost',
        drawing: pentecost,
        title: const L10nText('Duhovi', 'Pentecost'),
        text: const L10nText(
          'Marija i apostoli bili su zajedno i molili. Odjednom je zašumio silan vjetar i nad svakim se pokazao plamen. Oni koji su se iz straha zaključavali izašli su na trg i propovijedali, i svatko ih je razumio na svojem jeziku. Babel je bio ozdravljen. Toga ih se dana krstilo oko tri tisuće.',
          'Mary and the apostles were together in prayer. Suddenly a mighty wind roared and a flame appeared above each of them. Those who had locked themselves in out of fear went out into the square and preached, and everyone understood them in their own language. Babel was healed. That day about three thousand were baptised.',
        ),
        quote: const L10nText(
          'I pokažu im se kao neki ognjeni razdijeljeni jezici te siđe po jedan na svakoga od njih. Svi se napuniše Duha Svetoga.',
          'And there appeared unto them cloven tongues like as of fire, and it sat upon each of them. And they were all filled with the Holy Ghost.',
        ),
        reference: const L10nText('Djela apostolska 2,3–4', 'Acts 2:3–4'),
        place: const BiblePlace('Acts', 'Djela apostolska', 2, 3),
      ),
      PictureSlide(
        id: 'first-christians',
        drawing: firstChristians,
        title: const L10nText('Prvi kršćani', 'The first Christians'),
        text: const L10nText(
          'Molili su zajedno, lomili kruh po kućama i dijelili sve što imaju, pa među njima nije bilo siromaha. Ljudi su ih gledali i svakim im se danom netko pridružio.',
          'They prayed together, broke bread in their homes and shared all they had, so no one among them was in need. People watched them, and every day someone joined them.',
        ),
        quote: const L10nText(
          'Bijahu postojani u nauku apostolskom, u zajedništvu, lomljenju kruha i molitvama.',
          'And they continued stedfastly in the apostles’ doctrine and fellowship, and in breaking of bread, and in prayers.',
        ),
        reference: const L10nText('Djela apostolska 2,42', 'Acts 2:42'),
        place: const BiblePlace('Acts', 'Djela apostolska', 2, 42),
      ),
      PictureSlide(
        id: 'lame-man',
        drawing: lameManHealed,
        title: const L10nText('Ustani i hodaj', 'Rise and walk'),
        text: const L10nText(
          'Kraj vrata Hrama prosio je čovjek hrom od rođenja. Petar i Ivan nisu imali novca. Dali su mu ono što jesu imali. Čovjek je skočio na noge i ušao s njima u Hram, poskakujući i hvaleći Boga.',
          'By the gate of the Temple a man lame from birth was begging. Peter and John had no money. They gave him what they did have. The man leaped to his feet and went into the Temple with them, jumping and praising God.',
        ),
        quote: const L10nText(
          'Srebra i zlata nema u mene, ali što imam – to ti dajem: u ime Isusa Krista Nazarećanina hodaj!',
          'Silver and gold have I none; but such as I have give I thee: In the name of Jesus Christ of Nazareth rise up and walk.',
        ),
        reference: const L10nText('Djela apostolska 3,6', 'Acts 3:6'),
        place: const BiblePlace('Acts', 'Djela apostolska', 3, 6),
      ),
      PictureSlide(
        id: 'stephen',
        drawing: stephen,
        title: const L10nText('Stjepan, prvi mučenik', 'Stephen, the first martyr'),
        text: const L10nText(
          'Đakon Stjepan služio je siromasima i neustrašivo govorio o Isusu. Izveli su ga iz grada i kamenovali. Umro je kao njegov Gospodin, opraštajući. Haljine ubojica čuvao je mladić po imenu Savao.',
          'The deacon Stephen served the poor and spoke fearlessly of Jesus. They dragged him out of the city and stoned him. He died like his Lord, forgiving. The killers’ cloaks were watched by a young man named Saul.',
        ),
        quote: const L10nText(
          'Gospodine, ne uzmi im ovo za grijeh!',
          'Lord, lay not this sin to their charge.',
        ),
        reference: const L10nText('Djela apostolska 7,60', 'Acts 7:60'),
        place: const BiblePlace('Acts', 'Djela apostolska', 7, 60),
      ),
      PictureSlide(
        id: 'damascus',
        drawing: damascus,
        title: const L10nText('Svjetlost pred Damaskom', 'The light near Damascus'),
        text: const L10nText(
          'Savao je progonio kršćane. Na putu u Damask oborila ga je svjetlost i čuo je glas. Isus nije rekao „moju Crkvu”, nego „mene”. Tri dana nije vidio. Zatim ga je Ananija krstio, i progonitelj je postao Pavao, apostol naroda.',
          'Saul was persecuting the Christians. On the road to Damascus a light threw him down and he heard a voice. Jesus did not say “my Church” but “me”. For three days he could not see. Then Ananias baptised him, and the persecutor became Paul, the apostle to the nations.',
        ),
        quote: const L10nText(
          '„Savle, Savle, zašto me progoniš?” On upita: „Tko si, Gospodine?” A on će: „Ja sam Isus kojega ti progoniš!”',
          'Saul, Saul, why persecutest thou me? And he said, Who art thou, Lord? And the Lord said, I am Jesus whom thou persecutest.',
        ),
        reference: const L10nText('Djela apostolska 9,4–5', 'Acts 9:4–5'),
        place: const BiblePlace('Acts', 'Djela apostolska', 9, 4),
      ),
      PictureSlide(
        id: 'cornelius',
        drawing: cornelius,
        title: const L10nText('Vrata otvorena svima', 'A door open to all'),
        text: const L10nText(
          'Petar je mislio da je Isus došao samo Židovima. Bog ga je viđenjem poslao u kuću rimskog satnika Kornelija. Dok je govorio, Duh Sveti sišao je i na strance. Petar je razumio i dao ih krstiti.',
          'Peter thought that Jesus had come only for the Jews. In a vision God sent him to the house of the Roman centurion Cornelius. While he was speaking, the Holy Spirit came down on the foreigners too. Peter understood and had them baptised.',
        ),
        quote: const L10nText(
          'Sad uistinu shvaćam da Bog nije pristran, nego – u svakom je narodu njemu mio onaj koji ga se boji i čini pravdu.',
          'Of a truth I perceive that God is no respecter of persons: But in every nation he that feareth him, and worketh righteousness, is accepted with him.',
        ),
        reference: const L10nText('Djela apostolska 10,34–35', 'Acts 10:34–35'),
        place: const BiblePlace('Acts', 'Djela apostolska', 10, 34),
      ),
      PictureSlide(
        id: 'peter-freed',
        drawing: peterFreed,
        title: const L10nText('Anđeo u tamnici', 'An angel in the prison'),
        text: const L10nText(
          'Kralj Herod Agripa dao je ubiti apostola Jakova, a Petra okovati između dvojice vojnika. Crkva je cijelu noć molila. Petar je spavao. Probudio ga je anđeo, lanci su pali, a vrata se sama otvorila.',
          'King Herod Agrippa had the apostle James killed and Peter chained between two soldiers. The Church prayed all night. Peter was asleep. An angel woke him, the chains fell off, and the doors opened by themselves.',
        ),
        quote: const L10nText(
          'Pojavi se anđeo Gospodnji te svjetlost obasja ćeliju. Anđeo udari Petra u rebra, probudi ga i reče: „Ustaj brzo!” I spadoše mu verige s ruku.',
          'The angel of the Lord came upon him, and a light shined in the prison: and he smote Peter on the side, and raised him up, saying, Arise up quickly. And his chains fell off from his hands.',
        ),
        reference: const L10nText('Djela apostolska 12,7', 'Acts 12:7'),
        place: const BiblePlace('Acts', 'Djela apostolska', 12, 7),
      ),
      PictureSlide(
        id: 'philippi',
        drawing: philippiPrison,
        title: const L10nText('Pjesma u ponoć', 'A song at midnight'),
        text: const L10nText(
          'Pavao je na tri velika putovanja nosio Evanđelje po Maloj Aziji i Grčkoj. U Filipima su njega i Silu izbičevali i zatvorili. U ponoć su pjevali. Potres je otvorio vrata, ali oni nisu pobjegli, i tamničar se spasio s cijelom obitelji.',
          'On three great journeys Paul carried the Gospel through Asia Minor and Greece. In Philippi he and Silas were flogged and locked up. At midnight they sang. An earthquake opened the doors, but they did not run, and the jailer was saved with his whole family.',
        ),
        quote: const L10nText(
          'Vjeruj u Gospodina Isusa i spasit ćeš se – ti i dom tvoj!',
          'Believe on the Lord Jesus Christ, and thou shalt be saved, and thy house.',
        ),
        reference: const L10nText('Djela apostolska 16,31', 'Acts 16:31'),
        place: const BiblePlace('Acts', 'Djela apostolska', 16, 31),
      ),
      PictureSlide(
        id: 'athens',
        drawing: athens,
        title: const L10nText('Pavao u Ateni', 'Paul in Athens'),
        text: const L10nText(
          'Među hramovima Atene Pavao je našao žrtvenik s natpisom „Nepoznatom Bogu”. Učenim je Grcima rekao: Toga vam Boga ja navješćujem. Neki su se rugali kad je spomenuo uskrsnuće, neki su povjerovali.',
          'Among the temples of Athens Paul found an altar inscribed “To the Unknown God”. He told the learned Greeks: that is the God I bring you. Some mocked when he mentioned the resurrection, some believed.',
        ),
        quote: const L10nText(
          'Ta nije daleko ni od koga od nas. U njemu doista živimo, mičemo se i jesmo.',
          'He be not far from every one of us: For in him we live, and move, and have our being.',
        ),
        reference: const L10nText('Djela apostolska 17,27–28', 'Acts 17:27–28'),
        place: const BiblePlace('Acts', 'Djela apostolska', 17, 27),
      ),
      PictureSlide(
        id: 'shipwreck',
        drawing: shipwreck,
        title: const L10nText('Brodolom', 'Shipwreck'),
        text: const L10nText(
          'Pavla su uhitili i lađom poslali caru u Rim. Oluja ih je bacala četrnaest dana. Pavao je hrabrio sve na lađi, njih dvjesto sedamdeset i šest. Lađa se razbila kraj Malte, ali svi su živi stigli na obalu. U Rimu je i pod stražom navješćivao Krista.',
          'Paul was arrested and sent by ship to the emperor in Rome. A storm tossed them for fourteen days. Paul encouraged everyone on board, two hundred and seventy-six people. The ship broke up off Malta, but all reached the shore alive. In Rome, even under guard, he preached Christ.',
        ),
        quote: const L10nText(
          'Zato razvedrite se, ljudi! Vjerujem Bogu: bit će kako mi je rečeno.',
          'Wherefore, sirs, be of good cheer: for I believe God, that it shall be even as it was told me.',
        ),
        reference: const L10nText('Djela apostolska 27,25', 'Acts 27:25'),
        place: const BiblePlace('Acts', 'Djela apostolska', 27, 25),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Pisma apostola', 'The Letters of the Apostles'),
    when: const L10nText('Oko 50.–100. po Kr.', 'Around AD 50–100'),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'romans',
        drawing: paulWrites,
        title: const L10nText('Tko će protiv nas?', 'Who can be against us?'),
        text: const L10nText(
          'Pavao je zajednicama pisao pisma, neka i iz tamnice. Rimljanima je objasnio da nitko sam sebe ne može spasiti: spašava nas Kristova ljubav, a mi je primamo vjerom. A od te ljubavi ništa nas ne može odvojiti.',
          'Paul wrote letters to the communities, some of them from prison. To the Romans he explained that no one can save himself: Christ’s love saves us, and we receive it by faith. And nothing can separate us from that love.',
        ),
        quote: const L10nText(
          'Uvjeren sam doista: ni smrt ni život, ni anđeli ni vlasti, ni sadašnjost ni budućnost, ni sile, ni dubina ni visina, ni ikoji drugi stvor neće nas moći rastaviti od ljubavi Božje u Kristu Isusu Gospodinu našem.',
          'For I am persuaded, that neither death, nor life, nor angels, nor principalities, nor powers, nor things present, nor things to come, Nor height, nor depth, nor any other creature, shall be able to separate us from the love of God, which is in Christ Jesus our Lord.',
        ),
        reference: const L10nText('Rimljanima 8,38–39', 'Romans 8:38–39'),
        place: const BiblePlace('Romans', 'Rimljanima', 8, 38),
      ),
      PictureSlide(
        id: 'hymn-love',
        drawing: greatestIsLove,
        title: const L10nText('Najveća je ljubav', 'The greatest is love'),
        text: const L10nText(
          'U Korintu su se kršćani natjecali tko ima veći dar. Pavao im je napisao najljepše retke o ljubavi. Bez nje je i najveće djelo prazan zvuk. A ljubav nije samo osjećaj, nego ono što činimo kad je teško.',
          'In Corinth the Christians competed over who had the greater gift. Paul wrote them the most beautiful lines about love. Without it even the greatest deed is an empty sound. And love is not only a feeling, but what we do when it is hard.',
        ),
        quote: const L10nText(
          'Ljubav je velikodušna, dobrostiva je ljubav, ne zavidi … sve pokriva, sve vjeruje, svemu se nada, sve podnosi … A sada: ostaju vjera, ufanje i ljubav – to troje – ali najveća je među njima ljubav.',
          'Charity suffereth long, and is kind; charity envieth not … Beareth all things, believeth all things, hopeth all things, endureth all things … And now abideth faith, hope, charity, these three; but the greatest of these is charity.',
        ),
        reference: const L10nText('1 Korinćanima 13,4–13', '1 Corinthians 13:4–13'),
        place: const BiblePlace('1 Corinthians', '1 Korinćanima', 13, 4),
      ),
      PictureSlide(
        id: 'good-fight',
        drawing: goodFight,
        title: const L10nText('Dobar boj', 'The good fight'),
        text: const L10nText(
          'Efežanima je Pavao opisao opremu za svaki dan: štit vjere, kacigu spasenja i mač Duha, koji je Božja riječ. Prema predaji, Petar i Pavao ubijeni su u Rimu za cara Nerona, oko 64. godine. Pred kraj je Pavao Timoteju napisao ovu rečenicu.',
          'To the Ephesians Paul described the equipment for every day: the shield of faith, the helmet of salvation and the sword of the Spirit, which is the word of God. Tradition says that Peter and Paul were both killed in Rome under the emperor Nero, around the year 64. Near the end Paul wrote Timothy this sentence.',
        ),
        quote: const L10nText(
          'Dobar sam boj bio, trku završio, vjeru sačuvao.',
          'I have fought a good fight, I have finished my course, I have kept the faith.',
        ),
        reference: const L10nText('2 Timoteju 4,7', '2 Timothy 4:7'),
        place: const BiblePlace('2 Timothy', '2 Timoteju', 4, 7),
      ),
      PictureSlide(
        id: 'god-is-love',
        drawing: godIsLove,
        title: const L10nText('Bog je ljubav', 'God is love'),
        text: const L10nText(
          'Pisali su i Petar, Jakov, Juda i Ivan. Jakov opominje da vjera bez djela nije živa. A Ivan je, prema predaji, doživio duboku starost i uvijek ponavljao isto: ljubite jedni druge. U tri je riječi rekao tko je Bog.',
          'Peter, James, Jude and John wrote too. James warns that faith without works is not alive. And John, tradition says, lived to a great age and kept repeating the same thing: love one another. In three words he said who God is.',
        ),
        quote: const L10nText(
          'Bog je ljubav i tko ostaje u ljubavi, u Bogu ostaje, i Bog u njemu.',
          'God is love; and he that dwelleth in love dwelleth in God, and God in him.',
        ),
        reference: const L10nText('1 Ivanova 4,16', '1 John 4:16'),
        place: const BiblePlace('1 John', '1 Ivanova', 4, 16),
      ),
    ],
  ),
  PictureChapter(
    title: const L10nText('Otkrivenje', 'Revelation'),
    when: const L10nText(
      'Oko 95. po Kr. i kraj vremena',
      'Around AD 95 and the end of time',
    ),
    testament: Testament.newer,
    slides: [
      PictureSlide(
        id: 'patmos',
        drawing: patmos,
        title: const L10nText('Ivan na Patmosu', 'John on Patmos'),
        text: const L10nText(
          'Ivan je zbog vjere bio prognan na otok Patmos. Ondje je u viđenju ugledao uskrslog Krista. Zapisao je knjigu punu slika za kršćane koje su progonili, da znaju kako priča završava: zlo neće pobijediti.',
          'Because of his faith John was exiled to the island of Patmos. There, in a vision, he saw the risen Christ. He wrote a book full of images for Christians who were being persecuted, so that they would know how the story ends: evil will not win.',
        ),
        quote: const L10nText(
          'Ne boj se! Ja sam Prvi i Posljednji, i Živi! Mrtav bijah, a evo živim u vijeke vjekova.',
          'Fear not; I am the first and the last: I am he that liveth, and was dead; and, behold, I am alive for evermore.',
        ),
        reference: const L10nText('Otkrivenje 1,17–18', 'Revelation 1:17–18'),
        place: const BiblePlace('Revelation', 'Otkrivenje', 1, 17),
      ),
      PictureSlide(
        id: 'knocking',
        drawing: knocksAtDoor,
        title: const L10nText(
          'Stojim na vratima i kucam',
          'I stand at the door and knock',
        ),
        text: const L10nText(
          'Isus je po Ivanu pisao sedmerim crkvama. Neke je pohvalio, a jednoj rekao da je mlaka, ni topla ni hladna. Ipak nije otišao. On ne provaljuje, nego kuca, a vrata se otvaraju iznutra.',
          'Through John, Jesus wrote to seven churches. Some he praised, and one he called lukewarm, neither hot nor cold. Yet he did not go away. He does not break in, he knocks, and the door opens from the inside.',
        ),
        quote: const L10nText(
          'Evo, na vratima stojim i kucam; posluša li tko glas moj i otvori mi vrata, unići ću k njemu i večerati s njim i on sa mnom.',
          'Behold, I stand at the door, and knock: if any man hear my voice, and open the door, I will come in to him, and will sup with him, and he with me.',
        ),
        reference: const L10nText('Otkrivenje 3,20', 'Revelation 3:20'),
        place: const BiblePlace('Revelation', 'Otkrivenje', 3, 20),
      ),
      PictureSlide(
        id: 'lamb-throne',
        drawing: lambOnThrone,
        title: const L10nText('Jaganjac na prijestolju', 'The Lamb on the throne'),
        text: const L10nText(
          'Na nebeskom prijestolju Ivan nije vidio lava ni vojskovođu, nego Jaganjca koji je bio zaklan i živi. Pred njim je stajalo mnoštvo iz svih naroda, s palmama u rukama, i svi su pjevali.',
          'On the throne of heaven John saw neither a lion nor a general, but a Lamb that had been slain and lives. Before it stood a crowd from every nation, with palms in their hands, and they were all singing.',
        ),
        quote: const L10nText(
          'Vidjeh: eno velikoga mnoštva, što ga nitko ne mogaše izbrojiti, iz svakoga naroda, i plemena, i puka, i jezika! Stoje pred prijestoljem i pred Jaganjcem.',
          'I beheld, and, lo, a great multitude, which no man could number, of all nations, and kindreds, and people, and tongues, stood before the throne, and before the Lamb.',
        ),
        reference: const L10nText('Otkrivenje 7,9', 'Revelation 7:9'),
        place: const BiblePlace('Revelation', 'Otkrivenje', 7, 9),
      ),
      PictureSlide(
        id: 'woman-sun',
        drawing: womanInTheSun,
        title: const L10nText(
          'Žena odjevena suncem',
          'The woman clothed with the sun',
        ),
        text: const L10nText(
          'Na nebu se pokazala žena koja rađa, a pred njom zmaj, stara zmija iz edenskog vrta. Zmaj je izgubio. U toj ženi Crkva vidi Božji narod i Mariju. Tako se ispunjava obećanje s početka Biblije.',
          'In heaven appeared a woman giving birth, and before her a dragon, the old serpent of the garden of Eden. The dragon lost. In that woman the Church sees the people of God and Mary. So the promise from the beginning of the Bible comes true.',
        ),
        quote: const L10nText(
          'I znamenje veliko pokaza se na nebu: Žena odjevena suncem, mjesec joj pod nogama, a na glavi vijenac od dvanaest zvijezda.',
          'And there appeared a great wonder in heaven; a woman clothed with the sun, and the moon under her feet, and upon her head a crown of twelve stars.',
        ),
        reference: const L10nText('Otkrivenje 12,1', 'Revelation 12:1'),
        place: const BiblePlace('Revelation', 'Otkrivenje', 12, 1),
      ),
      PictureSlide(
        id: 'new-jerusalem',
        drawing: newJerusalem,
        title: const L10nText(
          'Novo nebo i nova zemlja',
          'A new heaven and a new earth',
        ),
        text: const L10nText(
          'Biblija je počela u vrtu, a završava u gradu usred kojega je opet vrt: rijeka i stablo života. Više nitko nije izgnan. Bog stanuje s ljudima, a vrata se grada nikad ne zatvaraju.',
          'The Bible began in a garden, and it ends in a city with a garden in its midst: a river and the tree of life. No one is exiled any more. God lives with his people, and the gates of the city are never shut.',
        ),
        quote: const L10nText(
          'I otrt će im svaku suzu s očiju te smrti više neće biti, ni tuge, ni jauka, ni boli … „Evo, sve činim novo!”',
          'And God shall wipe away all tears from their eyes; and there shall be no more death, neither sorrow, nor crying … Behold, I make all things new.',
        ),
        reference: const L10nText('Otkrivenje 21,4–5', 'Revelation 21:4–5'),
        place: const BiblePlace('Revelation', 'Otkrivenje', 21, 4),
      ),
      PictureSlide(
        id: 'come-lord',
        drawing: comeLordJesus,
        title: const L10nText('Dođi, Gospodine Isuse!', 'Come, Lord Jesus!'),
        text: const L10nText(
          'Zadnja molitva u Bibliji kratka je i puna čežnje. Priča još nije gotova: sada je u njoj i tvoje mjesto. Prošao si cijelu Bibliju u slikama. Otvori je sada i čitaj od početka, ili kreni od Evanđelja po Marku.',
          'The last prayer in the Bible is short and full of longing. The story is not over: now there is a place in it for you. You have gone through the whole Bible in pictures. Open it now and read from the beginning, or start with the Gospel of Mark.',
        ),
        quote: const L10nText(
          'Svjedok za sve ovo govori: „Da, dolazim ubrzo!” Amen! Dođi, Gospodine Isuse!',
          'He which testifieth these things saith, Surely I come quickly. Amen. Even so, come, Lord Jesus.',
        ),
        reference: const L10nText('Otkrivenje 22,20', 'Revelation 22:20'),
        place: const BiblePlace('Revelation', 'Otkrivenje', 22, 20),
      ),
    ],
  ),
];
