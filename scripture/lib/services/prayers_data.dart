/// Curated prayer and novena content, in Croatian (primary) and English.
///
/// Croatian texts follow published Croatian Catholic sources:
/// devetnica Duhu Svetomu (Bitno.net), devetnica Božjemu milosrđu
/// (Dnevnik sv. Faustine Kowalske, Dn 1209-1229), velika devetnica
/// svetom Josipu (Bitno.net), devetnica bl. Alojziju Stepincu (HKM),
/// devetnica sv. Anti Padovanskom (HKM), devetnica sv. Judi Tadeju
/// (Bitno.net), devetnica sv. Riti (HKM) i devetnica Gospi Lurdskoj
/// (župski molitvenici), and the classic prayers as published on
/// Molitva.hr / Bitno.net / HKM. English is the standard traditional
/// wording.
library;

part 'prayer_collection.dart';
part 'novena_collection.dart';

class L10nText {
  final String hr;
  final String en;

  const L10nText(this.hr, this.en);

  /// Croatian when [isHr] is true, English otherwise.
  String by(bool isHr) => isHr ? hr : en;
}

/// A standalone prayer that can be prayed any number of times.
class PrayerTextData {
  final String id;
  final L10nText title;
  final L10nText subtitle;
  final L10nText body;

  const PrayerTextData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.body,
  });
}

/// One day of a novena.
class NovenaDayData {
  final L10nText theme;
  final L10nText body;

  const NovenaDayData({required this.theme, required this.body});
}

/// A nine-day novena. [opening] is prayed before and [closing] after the
/// day text, so every day shares the same frame while the day itself varies.
class NovenaData {
  final String id;
  final L10nText title;
  final L10nText subtitle;
  final L10nText description;
  final L10nText? opening;
  final L10nText? closing;
  final List<NovenaDayData> days;

  const NovenaData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    this.opening,
    this.closing,
    required this.days,
  });
}

class PrayersContent {
  PrayersContent._();

  static const prayers = <PrayerTextData>[
    PrayerTextData(
      id: 'francis',
      title: L10nText('Molitva sv. Franje', 'Prayer of St. Francis'),
      subtitle: L10nText('sv. Franjo Asiški', 'St. Francis of Assisi'),
      body: L10nText(
        'Gospodine, učini me oruđem svoga mira.\n'
            'Gdje je mržnja, da donosim ljubav.\n'
            'Gdje je uvreda, da donosim oproštenje.\n'
            'Gdje je nesloga, da donosim jedinstvo.\n'
            'Gdje je zabluda, da donosim istinu.\n'
            'Gdje je sumnja, da donosim vjeru.\n'
            'Gdje je očaj, da donosim nadu.\n'
            'Gdje je tama, da donosim svjetlo.\n'
            'Gdje je žalost, da donosim radost.\n'
            '\n'
            'O Gospodine, daj da ne tražim toliko\n'
            'da budem tješen, nego da tješim,\n'
            'da budem razumljen, nego da razumijem,\n'
            'da budem ljubljen, nego da ljubim.\n'
            '\n'
            'Jer daje se primajući,\n'
            'opraštajući se biva oprošteno,\n'
            'umirući se biva rođeno za vječni život.\n'
            'Amen.',
        'Lord, make me an instrument of your peace.\n'
            'Where there is hatred, let me sow love.\n'
            'Where there is injury, pardon.\n'
            'Where there is discord, unity.\n'
            'Where there is error, truth.\n'
            'Where there is doubt, faith.\n'
            'Where there is despair, hope.\n'
            'Where there is darkness, light.\n'
            'Where there is sadness, joy.\n'
            '\n'
            'O Divine Master, grant that I may not so much seek\n'
            'to be consoled as to console,\n'
            'to be understood as to understand,\n'
            'to be loved as to love.\n'
            '\n'
            'For it is in giving that we receive,\n'
            'it is in pardoning that we are pardoned,\n'
            'and it is in dying that we are born to eternal life.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'anima_christi',
      title: L10nText('Dušo Kristova', 'Anima Christi'),
      subtitle: L10nText(
        'molitva duhovne pričesti',
        'a prayer of spiritual communion',
      ),
      body: L10nText(
        'Dušo Kristova, posveti me.\n'
            'Tijelo Kristovo, spasi me.\n'
            'Krvi Kristova, napoj me.\n'
            'Vodo iz prsi Kristovih, operi me.\n'
            'Muko Kristova, okrijepi me.\n'
            'O dobri Isuse, usliši me.\n'
            'Među rane svoje sakrij me.\n'
            'Ne dopusti da se odijelim od tebe.\n'
            'Od neprijatelja zlobnoga brani me.\n'
            'U času smrti moje pozovi me.\n'
            'I zapovjedi mi da dođem k tebi,\n'
            'da te sa svetima svojim hvalim\n'
            'po sve vijeke vjekova.\n'
            'Amen.',
        'Soul of Christ, sanctify me.\n'
            'Body of Christ, save me.\n'
            'Blood of Christ, inebriate me.\n'
            'Water from the side of Christ, wash me.\n'
            'Passion of Christ, strengthen me.\n'
            'O good Jesus, hear me.\n'
            'Within your wounds hide me.\n'
            'Never permit me to be separated from you.\n'
            'From the malignant enemy defend me.\n'
            'In the hour of my death call me,\n'
            'and bid me come unto you,\n'
            'that with your saints I may praise you\n'
            'for ever and ever.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'angelus',
      title: L10nText('Anđeosko zvono', 'The Angelus'),
      subtitle: L10nText(
        'molitva u čast Utjelovljenja',
        'the midday prayer on the Incarnation',
      ),
      body: L10nText(
        'Anđeo Gospodnji navijestio Mariji.\n'
            'I ona je začela po Duhu Svetom.\n'
            'Zdravo Marijo…\n'
            '\n'
            'Evo službenice Gospodnje.\n'
            'Neka mi bude po riječi tvojoj.\n'
            'Zdravo Marijo…\n'
            '\n'
            'I Riječ je tijelom postala.\n'
            'I prebivala među nama.\n'
            'Zdravo Marijo…\n'
            '\n'
            'Moli za nas, sveta Bogorodice.\n'
            'Da dostojni postanemo obećanja Kristovih.\n'
            '\n'
            'Pomolimo se: Milost tvoju, molimo te, Gospodine, ulij u duše naše,\n'
            'da mi koji smo po anđelovu navještenju spoznali utjelovljenje\n'
            'Krista, Sina tvoga, po muci njegovoj i križu k slavi uskrsnuća\n'
            'privedeni budemo.\n'
            'Po istom Kristu Gospodinu našem.\n'
            'Amen.',
        'The Angel of the Lord declared unto Mary.\n'
            'And she conceived by the Holy Spirit.\n'
            'Hail Mary…\n'
            '\n'
            'Behold the handmaid of the Lord.\n'
            'Be it done unto me according to your word.\n'
            'Hail Mary…\n'
            '\n'
            'And the Word was made flesh.\n'
            'And dwelt among us.\n'
            'Hail Mary…\n'
            '\n'
            'Pray for us, O holy Mother of God.\n'
            'That we may be made worthy of the promises of Christ.\n'
            '\n'
            'Let us pray: Pour forth, we beseech you, O Lord, your grace into\n'
            'our hearts, that we to whom the Incarnation of Christ your Son was\n'
            'made known by the message of an angel, may by his Passion and Cross\n'
            'be brought to the glory of his Resurrection.\n'
            'Through the same Christ our Lord.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'suscipe',
      title: L10nText('Uzmi, Gospodine', 'Suscipe'),
      subtitle: L10nText(
        'molitva predanja sv. Ignacija Lojolskog',
        'the surrender prayer of St. Ignatius of Loyola',
      ),
      body: L10nText(
        'Uzmi, Gospodine, i primi svu moju slobodu,\n'
            'moju pamet, moj razum i svu moju volju,\n'
            'sve što imam i što posjedujem.\n'
            'Ti si mi to dao; Tebi, Gospodine, sve vraćam.\n'
            'Sve je tvoje, raspolaži sa svime po svojoj volji.\n'
            'Daj mi samo svoju ljubav i milost,\n'
            'i to mi je dosta.\n'
            'Amen.',
        'Take, Lord, and receive all my liberty,\n'
            'my memory, my understanding, and my entire will,\n'
            'all that I have and possess.\n'
            'You have given all to me; to you, O Lord, I return it.\n'
            'All is yours; dispose of it wholly according to your will.\n'
            'Give me only your love and your grace,\n'
            'for that is enough for me.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'guardian_angel',
      title: L10nText('Anđelu čuvaru', 'To My Guardian Angel'),
      subtitle: L10nText(
        'jutarnja i večernja molitva',
        'a morning and evening prayer',
      ),
      body: L10nText(
        'Anđele Božji, čuvaru moj,\n'
            'na Božju objavu tebe meni dade.\n'
            'Tebe molim da me čuvaš,\n'
            'upravljaš i pokoravaš.\n'
            'Amen.',
        'Angel of God, my guardian dear,\n'
            "to whom God's love commits me here,\n"
            'ever this day be at my side,\n'
            'to light and guard, to rule and guide.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'our_father',
      title: L10nText('Oče naš', 'Our Father'),
      subtitle: L10nText(
        'Gospodnja molitva',
        'the prayer the Lord himself taught',
      ),
      body: L10nText(
        'Oče naš, koji jesi na nebesima,\n'
            'sveti se ime tvoje.\n'
            'Dođi kraljevstvo tvoje.\n'
            'Budi volja tvoja kako na nebu tako i na zemlji.\n'
            'Kruh naš svagdanji daj nam danas\n'
            'i otpusti nam duge naše\n'
            'kako i mi otpuštamo dužnicima našim.\n'
            'I ne uvedi nas u napast,\n'
            'nego izbavi nas od zla.\n'
            'Amen.',
        'Our Father, who art in heaven,\n'
            'hallowed be thy name;\n'
            'thy kingdom come;\n'
            'thy will be done on earth as it is in heaven.\n'
            'Give us this day our daily bread,\n'
            'and forgive us our trespasses\n'
            'as we forgive those who trespass against us;\n'
            'and lead us not into temptation,\n'
            'but deliver us from evil.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'hail_mary',
      title: L10nText('Zdravo Marijo', 'Hail Mary'),
      subtitle: L10nText(
        'pozdrav anđela Gabrijela i Elizabete',
        'the greeting of the angel and of Elizabeth',
      ),
      body: L10nText(
        'Zdravo Marijo, milosti puna, Gospodin s tobom,\n'
            'blagoslovljena ti među ženama\n'
            'i blagoslovljen plod utrobe tvoje, Isus.\n'
            'Sveta Marijo, Majko Božja,\n'
            'moli za nas grješnike\n'
            'sada i na času smrti naše.\n'
            'Amen.',
        'Hail Mary, full of grace, the Lord is with thee;\n'
            'blessed art thou among women,\n'
            'and blessed is the fruit of thy womb, Jesus.\n'
            'Holy Mary, Mother of God,\n'
            'pray for us sinners,\n'
            'now and at the hour of our death.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'creed',
      title: L10nText('Vjerovanje', 'The Creed'),
      subtitle: L10nText(
        'kratka ispovijest kršćanske vjere',
        'the short profession of Christian faith',
      ),
      body: L10nText(
        'Vjerujem u Boga, Oca svemogućega,\n'
            'Stvoritelja neba i zemlje.\n'
            'I u Isusa Krista, Sina njegova jedinoga,\n'
            'Gospodina našega,\n'
            'koji je začet po Duhu Svetom,\n'
            'rođen od Marije Djevice,\n'
            'mučen pod Poncijem Pilatom,\n'
            'raspet, umro i pokopan;\n'
            'sašao nad pakao;\n'
            'treći dan uskrsnuo od mrtvih;\n'
            'uzašao na nebesa,\n'
            'sjedi o desnu Boga Oca svemogućega;\n'
            'odonud će doći suditi žive i mrtve.\n'
            '\n'
            'Vjerujem u Duha Svetoga,\n'
            'svetu Crkvu katoličku,\n'
            'općinstvo svetih,\n'
            'oproštenje grijeha,\n'
            'uskrsnuće tijela i život vječni.\n'
            'Amen.',
        'I believe in God, the Father almighty,\n'
            'Creator of heaven and earth,\n'
            'and in Jesus Christ, his only Son, our Lord,\n'
            'who was conceived by the Holy Spirit,\n'
            'born of the Virgin Mary,\n'
            'suffered under Pontius Pilate,\n'
            'was crucified, died and was buried;\n'
            'he descended into hell;\n'
            'on the third day he rose again from the dead;\n'
            'he ascended into heaven\n'
            'and is seated at the right hand of God the Father almighty;\n'
            'from there he will come to judge the living and the dead.\n'
            '\n'
            'I believe in the Holy Spirit,\n'
            'the holy catholic Church,\n'
            'the communion of saints,\n'
            'the forgiveness of sins,\n'
            'the resurrection of the body,\n'
            'and life everlasting.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'glory_be',
      title: L10nText('Slava Ocu', 'Glory Be'),
      subtitle: L10nText(
        'mala doksologija',
        'the lesser doxology',
      ),
      body: L10nText(
        'Slava Ocu i Sinu i Duhu Svetomu.\n'
            'Kako bijaše na početku,\n'
            'tako i sada i vazda\n'
            'i u vijeke vjekova.\n'
            'Amen.',
        'Glory be to the Father,\n'
            'and to the Son, and to the Holy Spirit,\n'
            'as it was in the beginning,\n'
            'is now, and ever shall be,\n'
            'world without end.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'act_of_contrition',
      title: L10nText('Čin kajanja', 'Act of Contrition'),
      subtitle: L10nText(
        'prije ispovijedi ili na kraju dana',
        'before confession or at the end of the day',
      ),
      body: L10nText(
        'Moj Bože, žao mi je od svega srca\n'
            'što sam te uvrijedio,\n'
            'jer si ti dobar i svake ljubavi dostojan;\n'
            'tvrdo odlučujem, s tvojom pomoći,\n'
            'grijeha se kloniti,\n'
            'prilika za grijeh izbjegavati\n'
            'i zadovoljštinu činiti.\n'
            'Po rani Gospodina našega Isusa Krista\n'
            'smiluj mi se, Gospodine,\n'
            'i oprosti moje grijehe.\n'
            'Amen.',
        'O my God, I am heartily sorry\n'
            'for having offended you,\n'
            'and I detest all my sins\n'
            'because I dread the loss of heaven and the pains of hell,\n'
            'but most of all because they offend you, my God,\n'
            'who are all good and worthy of all my love.\n'
            'I firmly resolve, with the help of your grace,\n'
            'to confess my sins, to do penance,\n'
            'and to amend my life.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'confession',
      title: L10nText('Ispovijedam se', 'Confiteor'),
      subtitle: L10nText(
        'prigodom ispovijedi i na početku svete mise',
        'at confession and at the beginning of Mass',
      ),
      body: L10nText(
        'Ispovijedam se Bogu svemogućemu\n'
            'i vama, braćo i sestre,\n'
            'da sagriješih vrlo mnogo\n'
            'mišlju, riječju, djelom i propustom;\n'
            'moj grijeh, moj grijeh, moj preveliki grijeh.\n'
            '\n'
            'Zato molim blaženu Mariju vazda Djevicu,\n'
            'sve anđele i svece\n'
            'i vas, braćo i sestre,\n'
            'da se molite za me\n'
            'Gospodinu, Bogu našemu.',
        'I confess to almighty God\n'
            'and to you, my brothers and sisters,\n'
            'that I have greatly sinned,\n'
            'in my thoughts and in my words,\n'
            'in what I have done and in what I have failed to do;\n'
            'through my fault, through my fault,\n'
            'through my most grievous fault.\n'
            '\n'
            'Therefore I ask blessed Mary ever-Virgin,\n'
            'all the angels and saints,\n'
            'and you, my brothers and sisters,\n'
            'to pray for me to the Lord our God.',
      ),
    ),
    PrayerTextData(
      id: 'morning_offering',
      title: L10nText('Jutarnja molitva', 'Morning Offering'),
      subtitle: L10nText(
        'posveta dana Bogu',
        'the offering of the day to God',
      ),
      body: L10nText(
        'O moj Bože, u ime Gospodina Isusa Krista\n'
            'prikazujem ti danas sve svoje molitve,\n'
            'radove, patnje i radosti,\n'
            'da ih sjedinim s onim što ih je Gospodin Isus\n'
            'prikazao tebi, te da ti ih po Srcu Isusovu\n'
            'posve prikazujem.\n'
            'Sve za duše u čistilištu,\n'
            'za grješnike i za sve koji su mi povjereni.\n'
            'Sveti anđeli čuvari, vi me danas neprestano\n'
            'pratite i opslužujte vršenje moga krštenja.\n'
            'Sveta Marijo, danas te izabirem\n'
            'za svoju majku i kraljicu.\n'
            'Sveto Trojstvo, ti vladaj u mom umu,\n'
            'u mojoj volji, u mom životu.\n'
            'Amen.',
        'O my God, in union with the Heart of Jesus,\n'
            'I offer you today all my prayers,\n'
            'works, sufferings and joys,\n'
            'and I unite them with all that your Son Jesus\n'
            'offered to you on earth,\n'
            'that through him they may be yours and be pleasing to you.\n'
            'I offer them for the souls in purgatory,\n'
            'for sinners, and for all souls entrusted to me.\n'
            'Holy guardian angels, watch over me today\n'
            'and help me keep my baptismal promises.\n'
            'Holy Mary, I choose you today\n'
            'for my mother and queen.\n'
            'Holy Trinity, rule in my mind,\n'
            'in my will and in my whole life.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'exam_of_conscience',
      title: L10nText(
        'Ispit savjesti',
        'Examination of Conscience',
      ),
      subtitle: L10nText(
        'kratki večernji ispit: Bog, bližnji, ja',
        'a short nightly review: God, neighbour, myself',
      ),
      body: L10nText(
        'U ime Oca i Sina i Duha Svetoga. Amen.\n'
            '\n'
            'PRVO: ZAHVALNOST\n'
            'Gospodine, zahvaljujem ti za sve darove ovoga dana,\n'
            'za ljubav koju si mi pokazao po ljudima,\n'
            'za svaki trenutak koji si mi darovao.\n'
            '\n'
            'DRUGO: ČINOVI DOBRA, RIJEČI I DJELA\n'
            'Pogledaj ovaj dan. Gdje sam ljubio?\n'
            'Kada sam, umjesto ljubavi, izabrao sebe i svoj interes?\n'
            'Kada sam, pod težinom umora ili briga,\n'
            'zaboravio na tebe i na bližnje?\n'
            '\n'
            'Gdje se u meni začela misao, riječ ili djelo,\n'
            'što su te uvrijedili?\n'
            'Gdje sam propustio dobro koje sam mogao učiniti?\n'
            '\n'
            'TREĆE: OPROŠTENJE I ODLUKA\n'
            'Bože, kajem se i molim te za oproštenje.\n'
            'Sve to preporučujem tvojemu milosrđu\n'
            'i sutra ga hoću izmiriti,\n'
            'ako treba i ispovijedi.\n'
            '\n'
            'Uzmi, Gospodine, sve moje grijehe\n'
            'i daj mi milost što ljubiti tebe\n'
            'i slijediti te.\n'
            '\n'
            'Oče naš… Zdravo Marijo… Slava Ocu…\n'
            '\n'
            'Blagoslivljam i zahvaljujem Bogu\n'
            'za sve što sam danas primio.\n'
            'Amen.',
        'In the name of the Father, and of the Son,\n'
            'and of the Holy Spirit. Amen.\n'
            '\n'
            'FIRST: THANKSGIVING\n'
            'Lord, I thank you for the gifts of this day,\n'
            'for the love you showed me through other people,\n'
            'for every moment you gave me.\n'
            '\n'
            'SECOND: ACTS, WORDS AND DEEDS\n'
            'Look back on this day. Where did I love?\n'
            'When did I choose myself and my own interest\n'
            'instead of love?\n'
            'Where, under the weight of tiredness or worry,\n'
            'did I forget you and my neighbour?\n'
            '\n'
            'Where did a thought, a word or a deed begin in me\n'
            'that offended you?\n'
            'Where did I fail to do the good I could have done?\n'
            '\n'
            'THIRD: FORGIVENESS AND RESOLUTION\n'
            'O God, I am sorry, and I ask your forgiveness.\n'
            'I entrust all of it to your mercy\n'
            'and I will make amends tomorrow,\n'
            'with confession if needed.\n'
            '\n'
            'Take, Lord, all my sins,\n'
            'and give me the grace to love and follow you.\n'
            '\n'
            'Our Father… Hail Mary… Glory be…\n'
            '\n'
            'I bless and thank God\n'
            'for everything I have received today.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'thanksgiving',
      title: L10nText('Molitva zahvale', 'Act of Thanksgiving'),
      subtitle: L10nText(
        'za svaki dan, osobito kad nije lako',
        'for every day, especially the difficult ones',
      ),
      body: L10nText(
        'Bogu Ocu zahvaljujem što me je stvorio,\n'
            'što me je po krštenju učinio svojim sinom,\n'
            'što je poslao Sina da mi bude Spasitelj\n'
            'i Duha Svetoga da mi bude Utješitelj;\n'
            'što me hrani riječju i Tijelom Sina svoga,\n'
            'što mi po Mariji pokazuje put savršene ljubavi;\n'
            'što svojom Crkvom sa mnom upravlja i vodi me k sebi.\n'
            '\n'
            'Za sve to: hvala ti, Bože.\n'
            'Zahvaljujem ti, Bože,\n'
            'i za nevolje po kojima me čistiš i jačaš moju vjeru,\n'
            'i za miloste po kojima me tješiš.\n'
            'Ustima i srcem pjevam hvale tebi,\n'
            'Gospodinu svoga života.\n'
            'Hvala ti za ljude koji su mi bili dar.\n'
            '\n'
            'Hvala ti i za rodbinu, prijatelje i za zdravlje.\n'
            'Hvala ti za sve što se ne vidi i ne zna,\n'
            'a što ti, u svojoj brizi, daješ meni ljubljenome.\n'
            'Budi blagoslovljen, Bože, u vijeke. Amen.',
        'I thank God the Father for creating me,\n'
            'for making me his son in baptism,\n'
            'for sending his Son to be my Saviour\n'
            'and the Holy Spirit to be my Comforter;\n'
            'for feeding me with his word and the Body of his Son,\n'
            'for showing me the way of perfect love through Mary,\n'
            'and for guiding me through his Church to himself.\n'
            '\n'
            'For all of this: thank you, God.\n'
            'I thank you, O God,\n'
            'for the trials that purify me and strengthen my faith,\n'
            'and for the graces that console me.\n'
            'With lips and heart I sing your praise,\n'
            'O Lord of my life.\n'
            'Thank you for the people who have been a gift to me.\n'
            '\n'
            'Thank you for my family, my friends and my health.\n'
            'Thank you for all that is unseen and unknown,\n'
            'which you, in your care, give to me, your beloved.\n'
            'Blessed are you, O God, for ever. Amen.',
      ),
    ),
    PrayerTextData(
      id: 'grace_before_meals',
      title: L10nText('Molitva prije jela', 'Grace Before Meals'),
      subtitle: L10nText(
        'blagoslov stola',
        'the blessing of the table',
      ),
      body: L10nText(
        'Blagoslovi, Bože, nas i ove svoje darove,\n'
            'koje ćemo po tvojoj darežljivosti blagovati.\n'
            'Po Isusu Kristu, Gospodinu našemu.\n'
            'Amen.',
        'Bless us, O Lord, and these thy gifts,\n'
            'which we are about to receive\n'
            'from thy bounty, through Christ our Lord.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'grace_after_meals',
      title: L10nText('Molitva poslije jela', 'Grace After Meals'),
      subtitle: L10nText(
        'zahvala za darovane darove',
        'thanksgiving for the gifts received',
      ),
      body: L10nText(
        'Zahvaljujemo ti, svemogući vječni Bože,\n'
            'na svim dobročinstvima tvojim,\n'
            'koji živiš i kraljuješ u vijeke vjekova.\n'
            'Amen.\n'
            '\n'
            'Dostoj se, Gospodine, sve koji nam dobro čine\n'
            'poradi imena tvojega nagraditi životom vječnim.\n'
            'Amen.\n'
            '\n'
            'Duše svih vjernih mrtvih\n'
            'po milosrđu Božjem neka počivaju u miru.\n'
            'Amen.',
        'We give you thanks, almighty and eternal God,\n'
            'for all your gifts,\n'
            'for you live and reign for ever and ever.\n'
            'Amen.\n'
            '\n'
            'May you reward with eternal life, O Lord,\n'
            'all those who do good to us\n'
            'for the sake of your name.\n'
            'Amen.\n'
            '\n'
            'May the souls of all the faithful departed,\n'
            'through the mercy of God,\n'
            'rest in peace.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'memorare',
      title: L10nText('Spomeni se', 'Memorare'),
      subtitle: L10nText(
        'molitva sv. Bernarda Mariji',
        'the prayer of St. Bernard to Our Lady',
      ),
      body: L10nText(
        'Spomeni se, o preblaga Djevice Marijo,\n'
            'kako se nije nikada čulo\n'
            'da si ikoga zapustila\n'
            'koji se k tebi u zaštitu utekao,\n'
            'tvoju pomoć zatražio i tvoj zagovor zamolio.\n'
            'Ovim pouzdanjem obodren\n'
            'utječem se i ja k tebi, Djevice djevica;\n'
            'k tebi, Majko, dolazim.\n'
            'Pred tobom, eto, stojim ja, grješnik, i uzdišem.\n'
            'Nemoj, Majko vječne Riječi,\n'
            'prezreti mojih riječi,\n'
            'već ih milostivo poslušaj i usliši.\n'
            'Amen.',
        'Remember, O most gracious Virgin Mary,\n'
            'that never was it known\n'
            'that anyone who fled to thy protection,\n'
            'implored thy help,\n'
            'or sought thy intercession was left unaided.\n'
            'Inspired by this confidence,\n'
            'I fly unto thee, O Virgin of virgins, my Mother.\n'
            'To thee do I come, before thee I stand,\n'
            'sinful and sorrowful.\n'
            'O Mother of the Word Incarnate,\n'
            'despise not my petitions,\n'
            'but in thy mercy hear and answer me.\n'
            'Amen.',
      ),
    ),
    PrayerTextData(
      id: 'lourdes_ave',
      title: L10nText(
        'Gospi Lurdska',
        'Our Lady of Lourdes',
      ),
      subtitle: L10nText(
        'zaziv bezgrješnoga začeća',
        'the invocation of the Immaculate Conception',
      ),
      body: L10nText(
        'O, Marijo, bez grijeha začeta,\n'
            'moli za nas koji se tebi utječemo!\n'
            '(3x)',
        'O Mary, conceived without sin,\n'
            'pray for us who have recourse to thee!\n'
            '(3x)',
      ),
    ),
    PrayerTextData(
      id: 'jesus_prayer',
      title: L10nText(
        'Molitva srca',
        'the Jesus Prayer',
      ),
      subtitle: L10nText(
        'kratka molitva u ritmu disanja, Evanđelje po Luki 18, 38',
        'a short prayer in the rhythm of breathing, Luke 18:38',
      ),
      body: L10nText(
        'Isuse, Sine Davidov, smiluj mi se!\n'
            '\n'
            'Može se moliti u ritmu disanja:\n'
            'pri udisaju — Isuse, Sine Davidov,\n'
            'pri izdisaju — smiluj mi se!\n'
            '\n'
            'Ponavljaj ju polagano, više puta u nizu,\n'
            'ne brojeći, ne mjereći.',
        'Jesus, Son of David, have mercy on me!\n'
            '\n'
            'It may be prayed in the rhythm of breathing:\n'
            'breathing in — Jesus, Son of David,\n'
            'breathing out — have mercy on me!\n'
            '\n'
            'Repeat it slowly, again and again,\n'
            'without counting or measuring.',
      ),
    ),
    PrayerTextData(
      id: 'st_michael',
      title: L10nText(
        'Molitva svetom Mihaelu',
        'Prayer to St. Michael',
      ),
      subtitle: L10nText(
        'zaštita u napasti',
        'protection in temptation',
      ),
      body: L10nText(
        'Sveti Mihaele arkanđele, brani nas u boju;\n'
            'protiv zloće i zasjeda đavolskih budi nam obrana.\n'
            'Neka ga Bog ukori, ponizno molimo,\n'
            'a ti, Vojvodo nebeskog vojska,\n'
            'svojom silom mu zbaci u pakao silu duša,\n'
            'koje svijetom lutaju na propast.\n'
            'Amen.',
        'St. Michael the Archangel, defend us in battle;\n'
            'be our defense against the wickedness and snares of the devil.\n'
            'May God rebuke him, we humbly pray;\n'
            'and do thou, O Prince of the heavenly hosts,\n'
            'by the power of God thrust into hell Satan\n'
            'and all the evil spirits who prowl about the world\n'
            'seeking the ruin of souls.\n'
            'Amen.',
      ),
    ),
    ..._additionalPrayers,
  ];

  static const litanies = _litanies;

  static const novenas = <NovenaData>[
    NovenaData(
      id: 'holy_spirit',
      title: L10nText('Devetnica Duhu Svetomu', 'Novena to the Holy Spirit'),
      subtitle: L10nText(
        'prva devetnica u povijesti Crkve',
        'the first novena in the history of the Church',
      ),
      description: L10nText(
        'Apostoli su nakon Kristova Uzašašća devet dana ustrajno molili u '
            'gornjoj sobi, čekajući \u{201E}Silu odozgor". Svaki dan počinje '
            'zazivom '
            'Duha Svetoga, a može se moliti za svaku nakanu.',
        'After Christ\'s Ascension the apostles prayed for nine days in the '
            'upper room, awaiting the "power from on high". Each day opens with '
            'the invocation of the Holy Spirit; the novena may be prayed for any '
            'intention.',
      ),
      opening: L10nText(
        'ZAZIV DUHA SVETOGA\n'
            '\n'
            'O dođi, Stvorče, Duše Svet, pohodi duše vjernika,\n'
            'poteci višnjom milosti u grudi štono stvori ih.\n'
            'Ti nazivaš se Tješitelj, blagodat Boga svevišnjega,\n'
            'studenac živi, ljubav, plam i pomazanje duhovno.\n'
            '\n'
            'Darova sedam razdaješ, ti, prste desne Očeve,\n'
            'od vječnog Oca obećan, ti puniš usta besjedom.\n'
            'Zapali svjetlo u srcu, zadahni dušu ljubavlju,\n'
            'u nemoćima tjelesnim potkrepljuj nas bez prestanka.\n'
            '\n'
            'Dušmana od nas otjeraj i postojani mir nam daj,\n'
            'ispred nas idi, vodi nas da svakog zla se klonimo.\n'
            'Daj Oca da upoznamo i Krista, Sina njegova,\n'
            'i u te, Duha njihova, da vjerujemo sveudilj.\n'
            '\n'
            'Sva slava Ocu vječnomu i uskrslomu Sinu mu,\n'
            'sa Tješiteljem Presvetim nek bude sad i uvijeke.\n'
            'Amen.\n'
            '\n'
            'MOLITVA\n'
            '\n'
            'Dahni u mene, Duše Sveti, da moje misli budu svete.\n'
            'Pokreni me, Duše Sveti, da moj posao bude posvećen.\n'
            'Privuci moje srce da zavoli samo ono što je sveto.\n'
            'Zaštiti me, Duše Sveti, da mogu uvijek biti svet/a.',
        'INVOCATION OF THE HOLY SPIRIT\n'
            '\n'
            'Come, Holy Spirit, Creator blest, and in our souls take up your '
            'rest;\n'
            'come and fill the hearts you have made.\n'
            'O Comforter of the needy, gift of God most high,\n'
            'living fount, fire, and loving unction of the soul.\n'
            '\n'
            'You give your seven holy gifts, finger of the Father\'s right '
            'hand;\n'
            'promised of the Father, you open our lips with your word.\n'
            'Kindle a light in our minds, pour love into our hearts,\n'
            'and in our weakness sustain us without end.\n'
            '\n'
            'Drive the foe far from us, grant us abiding peace,\n'
            'go before us, lead us, that we may shun all ill.\n'
            'Grant us to know the Father and Christ his Son,\n'
            'and ever to believe in you, the Spirit of them both.\n'
            '\n'
            'All glory be to God the Father and to his risen Son,\n'
            'with the Paraclete supreme, now and forever.\n'
            'Amen.\n'
            '\n'
            'PRAYER\n'
            '\n'
            'Breathe into me, Holy Spirit, that my thoughts may be holy.\n'
            'Move me, Holy Spirit, that my work may be holy.\n'
            'Attract my heart, that I may love only what is holy.\n'
            'Strengthen me, Holy Spirit, that I may always be holy.',
      ),
      days: [
        NovenaDayData(
          theme: L10nText('Gost moje duše', 'Guest of my soul'),
          body: L10nText(
            'Duše Sveti, daru Božji mojoj duši. Ne znam kako da izrazim '
                'sreću koja me ispunja, znajući da si moj najdraži gost i da je '
                'božanski život u meni. Kao nabujalom vodom moja je duša '
                'preplavljena mirom, ljubavlju i dubokim razmatranjem o Tebi, '
                'razmišljanjem o Tvom neiscrpnom obilju ljubavi, darova, vrlina, '
                'plodova i blaženstava. Mislim o Tvojoj dobroti koja te navodi '
                'da se nastaniš u meni. Ti sve imaš, Ti sve možeš, Ti mi sve '
                'daješ, usprkos mojoj bijedi. Blagoslivljam te, slavim te, '
                'zahvaljujem ti i sve od Tebe očekujem. Sve mi podari, o Duše '
                'Sveti.\n'
                'Slava Ocu…',
            'Holy Spirit, gift of God to my soul. I do not know how to '
                'express the happiness that fills me, knowing that you are my '
                'dearest guest and that the divine life is within me. Like a '
                'flood of water my soul is overwhelmed with peace, love and '
                'deep reflection upon you, upon your inexhaustible abundance of '
                'love, gifts, virtues, fruits and beatitudes. I think of your '
                'goodness which moves you to dwell within me. You have all, you '
                'can do all, you give me all despite my misery. I bless you, I '
                'praise you, I thank you, and I expect everything from you. '
                'Grant me everything, O Holy Spirit.\n'
                'Glory be…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Sedam darova', 'The seven gifts'),
          body: L10nText(
            'Duše Sveti, Ti božanski darovatelju, u najdubljoj poniznosti, '
                'ali svom snagom svojih najdubljih želja, molim te da mi '
                'podariš svojih sedam darova, naročito mudrost i milosrđe. '
                'Umnoži u meni ove darove da se razviju u svoj punini, da moja '
                'duša u svemu bude poslušna Tebi, učitelju duha, i da stalno '
                'živim od Tvojih darova u razmatranju Tebe i Presvetog '
                'Trojstva.\n'
                'Slava Ocu…',
            'Holy Spirit, divine giver of gifts, with the deepest humility, '
                'yet with all the strength of my most heartfelt desires, I beg '
                'you to grant me your seven gifts, especially wisdom and mercy. '
                'Multiply these gifts in me so that they may grow to their '
                'fullness, so that my soul may be in all things obedient to '
                'you, master of the spirit, and that I may live constantly by '
                'your gifts in contemplation of you and of the Most Holy '
                'Trinity.\n'
                'Glory be…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Žeđa za svetošću', 'Thirst for holiness'),
          body: L10nText(
            'Duše Sveti, učitelju i posvetitelju moje duše, molim te s '
                'neumornom upornošću da me učiš istini, da govoriš mom srcu, da '
                'me posvetiš, njegujući moju dušu kao što si njegovao dušu '
                'Bezgrešne, svoje zaručnice, i duše mučenika i svetaca. Ja '
                'beskrajno žudim za svetošću, ne zbog sebe, već da mogu slaviti '
                'Tebe, učitelju nad učiteljima, Sveto Trojstvo, sjaju Crkve, '
                'uzore duša. Ne postoji bolji način da se postane pravi apostol '
                'doli postizanjem svetosti, jer bez svetosti ne postiže se '
                'ništa. Duše Sveti, čuj moju molitvu i usliši moju želju.\n'
                'Slava Ocu…',
            'Holy Spirit, teacher and sanctifier of my soul, I pray to you '
                'with tireless persistence: teach me the truth, speak to my '
                'heart, and make me holy, nurturing my soul as you nurtured the '
                'soul of the Immaculate, your spouse, and the souls of the '
                'martyrs and the saints. I yearn infinitely for holiness, not '
                'for my own sake, but that I may glorify you, teacher of '
                'teachers, Holy Trinity, radiance of the Church, model of '
                'souls. There is no better way to become a true apostle than '
                'by attaining holiness, for without holiness nothing is '
                'attained. Holy Spirit, hear my prayer and grant my desire.\n'
                'Glory be…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Zahvalnost i spoznaja', 'Gratitude and knowledge'),
          body: L10nText(
            'Duše Sveti, istino i preblažena svjetlosti, skoro si potpuno '
                'nepoznat većini ljudi. Nikada o Tebi ne mislimo, rastrgani '
                'mnogim brigama, opijeni duhom svijeta, nepažljivi na Tvoju '
                'brigu i nježnost. Kakve li nezahvalnosti! Saberi, Božanski '
                'Duše, ove moje skromne osjećaje kao zadovoljštinu za žalosno '
                'zapostavljanje i kao molbu da mi podariš svjetlo, kao i svom '
                'svećenstvu i vjernicima.\n'
                'Slava Ocu…',
            'Holy Spirit, truth and most blessed light, you are almost '
                'completely unknown to the majority of people. We never think '
                'of you, torn apart by many cares, intoxicated by the spirit '
                'of the world, heedless of your care and tenderness. What '
                'ingratitude! Gather, O divine Spirit, these my humble feelings '
                'as reparation for a sorrowful neglect, and as a plea that you '
                'grant me your light, as well as to all priests and the '
                'faithful.\n'
                'Glory be…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Vatra ljubavi', 'Fire of love'),
          body: L10nText(
            'Duše Sveti, ljubavi i milino Oca i Sina, mirisni cvijete '
                'Božje svetosti, božanska vatro zapaljena u meni, daruj mi novo '
                'srce, odstrani svaku mrlju i sjenu, spali svaku nečistoću i '
                'učini me sličnim slici Sina Božjeg. Duše Plameni, koji si se '
                'udostojao osobno prebivati u meni da bi me posvetio, zapali u '
                'meni vatru ljubavi, svojim plamenom prožmi i obuhvati čitavu '
                'moju dušu, slomi svaku sklonost grijehu, usmjeri me '
                'apostolskim stazama, podari mi milost da budem plamen i da '
                'izgaram čistom i vječnom ljubavlju.\n'
                'Slava Ocu…',
            'Holy Spirit, love and sweetness of the Father and the Son, '
                'fragrant blossom of God\'s holiness, divine fire kindled within '
                'me: grant me a new heart, remove every stain and shadow, burn '
                'away every impurity and make me like the image of the Son of '
                'God. Fiery Spirit, who deigned to dwell personally within me '
                'to sanctify me, kindle in me the fire of your love; penetrate '
                'and enfold my whole soul with your flame, break every '
                'inclination to sin, lead me along apostolic paths, and grant '
                'me the grace to be a flame burning with pure and everlasting '
                'love.\n'
                'Glory be…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Snaga mučenika', 'Strength of the martyrs'),
          body: L10nText(
            'Duše kreposti, koji si mučenicima udijelio snagu da mogu '
                'umirati radosni radi Gospodina Isusa, usadi mi božansku snagu '
                'u svoj punini. Sažeži moju obamrlost i nebrigu, učini me jakim '
                'da mogu prihvatiti sve što Gospodin od mene traži, ne '
                'obazirući se pritom na žrtve i teškoće, za slavu Tvoju i za '
                'duhovnu i materijalnu blagodat sve braće. Daj mi snagu da '
                'nastavim sa žarom i ne odustanem od započetog. Daruj mi '
                'hrabrost i snagu da postojano branim Crkvu, da se pred svima '
                'učvrsti jedinstvo vjere i poslušnost papi i biskupima. Daruj '
                'mi polet u apostolatu, da ga sačuvam do kraja pod cijenu '
                'bilokojeg mučeništva duše ili tijela. Božanski Duše, zaštiti '
                'me svojom svemoći, podrži me svojom krepošću i obuhvati me '
                'svojom nesavladivom snagom.\n'
                'Slava Ocu…',
            'Spirit of virtue, who gave the martyrs the strength to die '
                'joyfully for the Lord Jesus, implant in me divine strength in '
                'its fullness. Burn away my lethargy and indifference, make me '
                'strong so that I may accept everything the Lord asks of me, '
                'regardless of sacrifices and hardships, for your glory and for '
                'the spiritual and material good of all my brothers. Give me '
                'the strength to continue with zeal and never abandon what I '
                'have begun. Grant me courage and strength to defend the Church '
                'steadfastly, that the unity of faith and obedience to the Pope '
                'and the bishops may be strengthened before all. Grant me '
                'ardour in the apostolate, that I may preserve it to the end at '
                'the cost of any martyrdom of soul or body. Divine Spirit, '
                'protect me with your omnipotence, sustain me with your virtue '
                'and enfold me with your invincible strength.\n'
                'Glory be…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Svjetlo istine', 'Light of truth'),
          body: L10nText(
            'Duše istine i svjetla, vatro i žare svjetlosti, svjetlosti '
                'najblaženija, rasprši i ukloni iz mene sjene grijeha i sumnji. '
                'Obasjaj i rasvijetli savršenom bistrinom dubinu moje duše, da '
                'uvijek otklanjam svaki grijeh, da snažno prionem uz učenje '
                'Crkve, da hodim u Tvom svjetlu. Obavijen Tvojom svetom '
                'svjetlošću, da uvijek ostanem u Tvojoj istini i jasnoj '
                'svjetlosti.\n'
                'Slava Ocu…',
            'Spirit of truth and light, fire and glow of light, most '
                'blessed light: scatter and remove from me the shadows of sin '
                'and of doubt. Illuminate and brighten the depths of my soul '
                'with perfect clarity, that I may always shun every sin, cling '
                'strongly to the teaching of the Church, and walk in your '
                'light. Clothed in your holy light, may I always remain in your '
                'truth and clear brightness.\n'
                'Glory be…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Čistoća i posvećenje', 'Purity and sanctification'),
          body: L10nText(
            'O Duše čistitelju, očisti me od svake mrlje. Posveti me i '
                'podari mi Isusove vrline, ista Njegova nagnuća i '
                'raspoloženja, da u meni prebiva isti Duh Isusov. U dušu moju '
                'udahni istu ljubav prema Isusu, koju je Otac udahnuo svom '
                'božanskom Sinu i daj mi istu privrženost koju Otac osjeća '
                'prema svom ljubljenom Sinu Isusu.\n'
                'Slava Ocu…',
            'O purifying Spirit, cleanse me from every stain. Sanctify me '
                'and grant me the virtues of Jesus, his very inclinations and '
                'dispositions, so that the same Spirit of Jesus may dwell '
                'within me. Breathe into my soul the same love for Jesus which '
                'the Father breathed into his divine Son, and give me the same '
                'affection that the Father feels for his beloved Son Jesus.\n'
                'Glory be…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Planina svetosti', 'The mountain of holiness'),
          body: L10nText(
            'Duše Sveti, zaklinjem te, obasjaj moj razum jasnom svjetlošću '
                'koja će služiti meni i svima koji se meni budu obraćali i koja '
                'će utvrditi moj slabi duh darom ljubavi i snage. Božanski '
                'posvetitelju, vodi me prema planini svetosti, stalnim '
                'vježbanjem u strpljivosti i poslušnosti Tvojim nakanama. Ti si '
                'svetost i ja ti trebam omogućiti da živiš u meni, udovoljavajući '
                'Tvom nastojanju prema savršenstvu. Božanski obnovitelju, obnovi '
                'sve, odagnaj zlo, svaku opasnost, svaku zloću, obnovi u meni '
                'sve, sve čisto, sve sveto. Božanski životvorče, duše duše moje, '
                'daj mi snage da svjedočim i uvijek zajedno s Tobom slavim '
                'božanskog Sina, da živim za Njegovu slavu i umrem u Njegovoj '
                'ljubavi. Božanski darovaoče, daj mi svoje darove da razmatram '
                'Boga u svjetlu Njegova tajanstva, da shvatim pravu vrijednost '
                'života i stvari, da sve ljubim čistom ljubavlju, kao u Nebu.\n'
                'Amen. Slava Ocu…',
            'Holy Spirit, I implore you, illumine my reason with the clear '
                'light that will serve me and all who turn to me, and '
                'strengthen my weak spirit with the gift of love and of '
                'strength. Divine sanctifier, lead me toward the mountain of '
                'holiness through constant exercise of patience and obedience '
                'to your intentions. You are holiness itself, and I must allow '
                'you to live in me, yielding to your striving toward '
                'perfection. Divine renewer, renew all things, drive away evil, '
                'every danger, every malice; renew everything in me, all pure, '
                'all holy. Divine giver of life, soul of my soul, give me the '
                'strength to testify and always glorify the divine Son together '
                'with you, to live for his glory and to die in his love. Divine '
                'giver of gifts, grant me your gifts that I may contemplate God '
                'in the light of his mystery, understand the true worth of life '
                'and of things, and love all things with a pure love, as in '
                'Heaven.\n'
                'Amen. Glory be…',
          ),
        ),
      ],
    ),
    NovenaData(
      id: 'divine_mercy',
      title: L10nText('Devetnica Božjemu milosrđu', 'Divine Mercy Novena'),
      subtitle: L10nText(
        'prema Dnevniku sv. Faustine Kowalske',
        'from the Diary of St. Faustina Kowalska',
      ),
      description: L10nText(
        'Isus je sv. Faustini obećao da će devetnicom dovoditi duše izvoru '
            'svoga milosrđa. Nakane za svaki dan odredio je sam Isus (Dn '
            '1210-1229), a svaki dan se moli i Krunica Božjega milosrđa.',
        'Jesus promised St. Faustina that through this novena souls would '
            'be brought to the fountain of his mercy. He himself set the '
            'intention for each day (Diary 1210-1229); the Chaplet of Divine '
            'Mercy is prayed every day.',
      ),
      closing: L10nText(
        'KRUNICA BOŽJEGA MILOSRĐA (Dn 475-476)\n'
            '\n'
            'Oče naš… Zdravo Marijo… Vjerovanje…\n'
            'Velika zrnca: Vječni Oče, prikazujem ti tijelo i krv, dušu i '
            'božanstvo preljubljenoga Sina tvojega, Gospodina našega Isusa '
            'Krista, kao zadovoljštinu za grijehe naše i cijeloga svijeta.\n'
            'Mala zrnca (deset puta): Po njegovoj pregorkoj muci, budi '
            'milosrdan nama i cijelomu svijetu.\n'
            'Završetak: Sveti Bože, sveti jaki Bože, sveti besmrtni Bože, '
            'smiluj se nama i cijelomu svijetu! (3x)\n'
            '\n'
            'Isuse, uzdam se u tebe! (3x)',
        'THE CHAPLET OF DIVINE MERCY (Diary 475-476)\n'
            '\n'
            'Our Father… Hail Mary… The Creed…\n'
            'On the large beads: Eternal Father, I offer you the Body and '
            'Blood, Soul and Divinity of your dearly beloved Son, our Lord '
            'Jesus Christ, in atonement for our sins and those of the whole '
            'world.\n'
            'On the small beads (ten times): For the sake of his sorrowful '
            'Passion, have mercy on us and on the whole world.\n'
            'Concluding prayer: Holy God, Holy Mighty One, Holy Immortal One, '
            'have mercy on us and on the whole world! (3x)\n'
            '\n'
            'Jesus, I trust in you! (3x)',
      ),
      days: [
        NovenaDayData(
          theme: L10nText(
            'Cijelo čovječanstvo i grješnici',
            'All mankind, especially sinners',
          ),
          body: L10nText(
            '„Danas mi dovedi cijelo čovječanstvo, a osobito sve grješnike i '
                'uroni ih u more mojega milosrđa. Time me tješiš u gorkoj '
                'žalosti u koju me utapa gubitak duša." (Dn 1210)\n'
                '\n'
                'Premilosrdni Isuse, kome je vlastito smilovati se i oprostiti '
                'nam, ne gledaj naše grijehe već naše pouzdanje u Tvoju '
                'beskrajnu dobrotu, primi nas u stan svoga premilosrdnog Srca i '
                'ne puštaj nas iz njega dovijeka. To te molimo po Tvojoj '
                'ljubavi po kojoj si Jedno s Ocem i Duhom Svetim.\n'
                '\n'
                'Vječni Oče, pogledaj svojim milosrdnim pogledom svekoliko '
                'čovječanstvo – osobito bijedne grješnike – zatvoreno u '
                'premilosrdno Srce Isusovo. Po Njegovoj pregorkoj muci pokaži '
                'nam svoje milosrđe da bi svemoć Tvoga milosrđa mogli slaviti '
                'u sve vijeke vjekova. Amen. (Dn 1211)',
            '"Today bring to me all mankind, especially all sinners, and '
                'immerse them in the ocean of my mercy. In this way you will '
                'console me in the bitter grief into which the loss of souls '
                'plunges me." (Diary 1210)\n'
                '\n'
                'Most Merciful Jesus, whose very nature is to have compassion '
                'on us and to forgive us, do not look upon our sins but upon '
                'our trust in your infinite goodness; receive us into the abode '
                'of your Most Compassionate Heart and never let us escape '
                'from it. We ask this of you by your love which unites you to '
                'the Father and the Holy Spirit.\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon all mankind and '
                'especially upon poor sinners, all enclosed in the Most '
                'Compassionate Heart of Jesus. By his sorrowful Passion show us '
                'your mercy, that we may praise the omnipotence of your mercy '
                'for ever and ever. Amen. (Diary 1211)',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Svećenici i redovnici', 'Priests and religious'),
          body: L10nText(
            '„Danas mi dovedi duše svećenika i redovnika i uroni ih u moje '
                'neizmjerno milosrđe. One su mi dale snagu podnijeti pregorku '
                'muku. Po njima se kao kroz rukavce izlijeva moje milosrđe na '
                'čitavo čovječanstvo." (Dn 1212)\n'
                '\n'
                'Premilosrdni Isuse, od kojega dolazi svako dobro, umnoži u '
                'nama milosti da činimo hvale vrijedna djela milosrđa kako bi '
                'oni koji nas gledaju slavili milosrdnog Oca koji je na '
                'nebesima.\n'
                '\n'
                'Vječni Oče, pogledaj svojim milosrdnim pogledom izabrane '
                'poslenike u svome vinogradu, duše svećenika i duše redovnika '
                'i obdari ih snagom svoga blagoslova. Poradi ljubavi Srca Sina '
                'Tvoga u koje su uronjene, daj im jakost i Svojim ih svjetlom '
                'prosvijetli da mogu druge privesti na put spasenja da svi '
                'zajedno pjevamo slavu Tvom neizmjernom milosrđu u vijeke '
                'vjekova. Amen. (Dn 1213)',
            '"Today bring to me the souls of priests and religious, and '
                'immerse them in my infinite mercy. It was they who gave me '
                'the strength to endure my bitter Passion. Through them, as '
                'through channels, my mercy flows out upon mankind." '
                '(Diary 1212)\n'
                '\n'
                'Most Merciful Jesus, from whom all that is good proceeds, '
                'increase your grace in us, that we may perform worthy works '
                'of mercy, so that all who look upon us may glorify the Father '
                'of Mercy who is in heaven.\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon the chosen ones '
                'in your vineyard, the souls of priests and religious, and '
                'endow them with the strength of your blessing. For the love '
                'of the Heart of your Son in which they are immersed, grant '
                'them your strength and enlighten them with your light, that '
                'they may lead others on the way of salvation, so that all '
                'together may sing the praise of your boundless mercy for ever '
                'and ever. Amen. (Diary 1213)',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
            'Pobožne i vjerne duše',
            'Devout and faithful souls',
          ),
          body: L10nText(
            '„Danas mi dovedi sve pobožne i vjerne duše i uroni ih u more '
                'mojega milosrđa. Te su me duše tješile na križnome putu i '
                'bile kapi okrjepe usred mora gorčine." (Dn 1214)\n'
                '\n'
                'Premilosrdni Isuse, koji svima bogato dijeliš milosti iz '
                'riznice svoga milosrđa, primi nas u stan svoga premilosrdnog '
                'Srca i ne puštaj nas iz njega do kraja vjekova. To Te molimo '
                'po Tvojoj neizmjernoj ljubavi koja plamti u Tvome Srcu '
                'prema Nebeskom Ocu.\n'
                '\n'
                'Vječni Oče, pogledaj svojim milosrdnim pogledom na vjerne '
                'duše kao na bogatu baštinu svoga Sina i po Njegovoj pregorkoj '
                'muci daruj im svoj blagoslov i prati ih Svojom stalnom '
                'zaštitom da ne izgube milost i blago svete vjere, nego da sa '
                'svim mnoštvom anđela i svetih slave Tvoje neizmjerno '
                'milosrđe u vijeke vjekova. Amen. (Dn 1215)',
            '"Today bring to me all devout and faithful souls, and immerse '
                'them in the ocean of my mercy. These souls brought me '
                'consolation on the Way of the Cross; they were a drop of '
                'refreshment amid bitterness." (Diary 1214)\n'
                '\n'
                'Most Merciful Jesus, who bestow your bounty generously upon '
                'all from the treasury of your mercy, receive us into the '
                'abode of your Most Compassionate Heart and never let us '
                'escape from it. We beg this of you by that most wondrous '
                'love of yours with which your Heart burns for the Heavenly '
                'Father.\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon the faithful '
                'souls, the inheritance of your Son, and for his sorrowful '
                'Passion grant them your blessing and surround them with your '
                'constant protection, that they may not lose the grace and '
                'treasure of the holy faith, but with all the hosts of angels '
                'and saints may glorify your boundless mercy for endless '
                'ages. Amen. (Diary 1215)',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
            'Duše koje ne poznaju Boga',
            'Those who do not know God',
          ),
          body: L10nText(
            '„Danas mi dovedi duše pogana i onih koji me još nisu upoznali. '
                'I na njih sam mislio u svojoj gorkoj muci. Njihov je budući '
                'žar tješio moje srce. Uroni ih u more mojega milosrđa." '
                '(Dn 1216)\n'
                '\n'
                'Premilosrdni Isuse, koji si svjetlo cijeloga svijeta, primi u '
                'stan Svoga preblagoga Srca duše nevjernika i onih koji Te '
                'još ne poznaju. Neka ih obasjaju zrake Tvoje milosti da i '
                'oni zajedno s nama slave čudo Tvoga milosrđa i ne puštaj ih '
                'iz nutrine Svoga premilosrdnog Srca.\n'
                '\n'
                'Vječni Oče, pogledaj svojim milosrdnim pogledom na duše '
                'nevjer(nika) i onih koji Te još ne poznaju; i one se nalaze u '
                'premilosrdnom Srcu Isusovu. Privuci ih k svjetlu Evanđelja. Te '
                'duše ne znaju kako je velika sreća ljubiti Tebe. Učini da i '
                'one slave neizmjerno Tvoje milosrđe u vijeke vjekova. Amen. '
                '(Dn 1217)',
            '"Today bring to me the souls of the pagans and of those who '
                'do not yet know me. During my bitter Passion I thought of '
                'them also, and their future zeal comforted my Heart. Immerse '
                'them in the ocean of my mercy." (Diary 1216)\n'
                '\n'
                'Most Compassionate Jesus, you are the Light of the whole '
                'world; receive into the abode of your Most Compassionate '
                'Heart the souls of unbelievers and of those who do not yet '
                'know you. Let the rays of your grace enlighten them, that '
                'they too may together with us glorify the wonders of your '
                'mercy, and do not let them escape from the shelter of your '
                'Most Compassionate Heart.\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon the souls of '
                'unbelievers and of those who do not yet know you; they too '
                'are enclosed in the Most Compassionate Heart of Jesus. Draw '
                'them to the light of the Gospel. These souls do not know '
                'what great happiness it is to love you. Grant that they too '
                'may glorify the bounty of your mercy for endless ages. '
                'Amen. (Diary 1217)',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Odijeljena braća', 'Our separated brethren'),
          body: L10nText(
            '„Danas mi dovedi duše heretika i odmetnika i uroni ih u more '
                'mojega milosrđa. U gorkoj muci razdirale su mi tijelo i srce – '
                'moju Crkvu. Kada se oni vraćaju u jedinstvo Crkve, zacjeljuju '
                'moje rane i ublažavaju moje muke."\n'
                '\n'
                'Premilosrdni Isuse, dobroto sama, Ti ne kratiš svjetlo onima '
                'što Te mole, primi u stan Svoga premilosrdnog Srca duše '
                'krivovjeraca i odmetnika i privuci ih svojim svjetlom u '
                'jedinstvo Crkve; ne puštaj ih iz stana preblagog Srca Svoga '
                'da i one slave darežljivost Tvoga milosrđa. (Dn 1219)\n'
                '\n'
                'Vječni Oče, pogledaj svojim milosrdnim pogledom duše '
                'krivovjeraca i odmetnika koje su potratile Tvoja dobra i '
                'zloupotrijebile Tvoje milosti ustrajući tvrdoglavo u svojim '
                'zabludama. Ne gledaj na njihovo odmetništvo nego na ljubav '
                'svoga Sina i na pregorku Njegovu muku koju je podnio za njih '
                'jer se i one nalaze zatvorene u premilostivom Isusovu Srcu. '
                'Daj da i one slave Tvoje veliko milosrđe u vijeke vjekova. '
                'Amen. (Dn 1219)',
            '"Today bring to me the souls of heretics and schismatics, and '
                'immerse them in the ocean of my mercy. During my bitter '
                'Passion they tore at my Body and Heart, that is, my Church. '
                'As they return to unity with the Church my wounds heal and '
                'in this way they alleviate my Passion." (Diary 1218)\n'
                '\n'
                'Most Merciful Jesus, who are goodness itself, and who refuse '
                'light to no one who asks it of you, receive into the abode '
                'of your Most Compassionate Heart the souls of heretics and '
                'schismatics; draw them by your light into the unity of the '
                'Church, and do not let them escape from the abode of your '
                'Most Compassionate Heart, that they too may glorify the '
                'bounty of your mercy. (Diary 1219)\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon the souls of '
                'heretics and schismatics, who have squandered your blessings '
                'and misused your graces by obstinately persevering in their '
                'errors. Do not look upon their errors, but upon the love of '
                'your own Son and upon his bitter Passion which he underwent '
                'for their sake, for they too are enclosed in the Most '
                'Compassionate Heart of Jesus. Grant that they too may '
                'glorify your great mercy for endless ages. Amen. (Diary 1219)',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
            'Ponizne duše i mala djeca',
            'Humble souls and little children',
          ),
          body: L10nText(
            '„Danas mi dovedi tihe i ponizne duše i duše male djece i uroni '
                'ih u more mojega milosrđa. Te su duše najsličnije mojemu '
                'srcu. One su me krijepile u mojoj gorkoj smrtnoj muci; vidio '
                'sam ih kao zemaljske anđele što bdiju uz moje oltare. Na njih '
                'izlijevam rijeke svojih milosti. Samo ponizna duša sposobna '
                'je primiti moje milosti. Poniznim dušama darujem svoje '
                'povjerenje." (Dn 1220)\n'
                '\n'
                'Premilosrdni Isuse koji si rekao: „Učite od mene jer sam blaga '
                'i ponizna srca" – primi u stan Svoga premilosrdnog Srca '
                'blage, ponizne duše i duše male djece. Te duše ushićuju '
                'čitavo nebo i radost su Ocu Nebeskomu, stručci cvijeća pred '
                'Božjim prijestoljem čijim se mirisom Bog opaja. Te su duše '
                'odvjeka imale utočište u preblagom Srcu Isusovu i bez '
                'prestanka i za sve vjekove pjevaju himan ljubavi i '
                'milosrđa. (Dn 1221)\n'
                '\n'
                'Vječni Oče, pogledaj Svojim milosrdnim pogledom na blage, '
                'ponizne i duše male djece zakriljene ljubavlju premilosrdnog '
                'Srca Isusova. Ove su duše nalik Sinu Tvomu, a njihov se '
                'miris uzdiže sa zemlje i dopire do Tvoga prijestolja. Oče '
                'milosrđa i svekolike dobrote, molim Te po ljubavi i '
                'naklonosti prema ovim dušama, blagoslovi sav svijet da sve '
                'duše zajedno pjevaju slavu Tvomu milosrđu u vijeke vjekova. '
                'Amen. (Dn 1223)',
            '"Today bring to me the souls of the meek and humble, and the '
                'souls of little children, and immerse them in my mercy. '
                'These souls are the closest to my Heart. They comforted me '
                'during my bitter Passion; I saw them as earthly angels who '
                'would guard my altars. Upon them I pour out floods of '
                'graces. Only the humble soul is capable of receiving my '
                'grace; to humble souls I give my confidence." (Diary 1220)\n'
                '\n'
                'Most Merciful Jesus, who yourself have said: "Learn from me, '
                'for I am meek and humble of heart" – receive into the abode '
                'of your Most Compassionate Heart all meek and humble souls, '
                'and the souls of little children. These souls delight all '
                'heaven and are the special joy of the Heavenly Father; they '
                'are the bouquet of flowers placed before God\'s throne, '
                'whose fragrance delights God himself. These souls have an '
                'abode in your Most Compassionate Heart, and they sing, '
                'unceasingly and for all eternity, the hymn of love and '
                'mercy. (Diary 1221)\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon the meek and '
                'humble souls and upon little children, sheltered in the '
                'love of the Most Compassionate Heart of Jesus. These souls '
                'are like your Son, and their fragrance rises from the earth '
                'up to your throne. O Father of mercy and of all goodness, I '
                'beg you, by the love you bear these souls and by your '
                'delight in them, bless the whole world, that all souls '
                'together may sing the praise of your mercy for endless '
                'ages. Amen. (Diary 1223)',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
            'Duše koje šire milosrđe',
            'Souls who venerate God\'s mercy',
          ),
          body: L10nText(
            '„Danas mi dovedi duše koje posebno časte i slave moje milosrđe '
                'i uroni ih u moje milosrđe. Te su duše najčešće oplakivale '
                'moju muku i one su najdublje prodrle u moj duh. One su živo '
                'ogledalo mojega milosrdnog srca. Te duše svijetlit će u '
                'budućemu životu posebnom svjetlošću. Ni jedna od njih neće '
                'propasti u ognju paklenom, u času njihove smrti posebno ću '
                'se brinuti za svaku od njih." (Dn 1224)\n'
                '\n'
                'Premilosrdni Isuse, primi u stan Svoga blagoga Srca koje je '
                'sama ljubav, duše koje te posebno časte i slave veličinu '
                'Tvoga milosrđa. Ove su duše moćne Božjom silom. Posred '
                'nebrojenih muka i protivština idu naprijed s pouzdanjem u '
                'Tvoje milosrđe. Ove duše sjedinjene s Isusom nose cijelo '
                'čovječanstvo na svojim ramenima. Tim dušama nećeš biti '
                'strogi Sudac, nego će ih Tvoje milosrđe obuhvatiti u času '
                'smrti.\n'
                '\n'
                'Vječni Oče, pogledaj svojim milosrdnim pogledom duše koje '
                'slave i časte Tvoju najveću osobitost, Tvoje neizmjerno '
                'milosrđe, i one se nalaze u premilosrdnom Srcu Isusovu. Ove '
                'su duše živo Evanđelje, njihove ruke su pune milosrdnih '
                'djela, a radosnom dušom pjevaju pjesmu milosrđa '
                'Najuzvišenijemu. Molim Te, Gospodine Bože, iskaži im svoje '
                'milosrđe prema nadi i pouzdanju koje su u Tebe polagali. '
                'Neka se na njima ispuni Isusovo obećanje: „Duše koje časte '
                'moje neizmjerno milosrđe – branit ću za života, a osobito u '
                'času smrti, kao svoju čast." (Dn 1225)',
            '"Today bring to me the souls who especially venerate and '
                'glorify my mercy, and immerse them in my mercy. These souls '
                'grieved most over my Passion and entered most deeply into '
                'my spirit. They are living images of my Compassionate '
                'Heart. These souls will shine with a special brightness in '
                'the next life. Not one of them will go into the fire of '
                'hell; at the hour of death I will attend to each one\'s '
                'special defense as to my own glory." (Diary 1224)\n'
                '\n'
                'Most Merciful Jesus, whose Heart is Love itself, receive '
                'into the abode of your Most Compassionate Heart the souls '
                'of those who particularly venerate and extol the greatness '
                'of your mercy. These souls are mighty with the very power '
                'of God himself. In the midst of all afflictions and '
                'adversities they go forward, trusting in your mercy. United '
                'to Jesus, they carry all mankind on their shoulders. To '
                'these souls you will not be a strict Judge but a merciful '
                'one; your mercy will embrace them at the hour of death.\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon the souls who '
                'glorify and venerate your greatest attribute, your '
                'infinite mercy, and who are enclosed in the Most '
                'Compassionate Heart of Jesus. These souls are a living '
                'Gospel; their hands are full of deeds of mercy, and their '
                'hearts, overflowing with joy, sing a hymn of mercy to the '
                'Most High. I beg you, O Lord, show them your mercy '
                'according to the hope and trust they have placed in you; '
                'and let the promise of Jesus come true in them: "The souls '
                'that venerate my infinite mercy I will defend during their '
                'lifetime, and especially in the hour of death, as my own '
                'glory." (Diary 1225)',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Duše u čistilištu', 'Souls in purgatory'),
          body: L10nText(
            '„Danas mi dovedi duše koje su u tamnici čistilišta i uroni ih '
                'u ponor mojega milosrđa. Neka rijeke moje krvi ohlade njihov '
                'oganj. Te duše posebno ljubim jer daju zadovoljštinu mojoj '
                'pravednosti. U tvojoj je moći donijeti im olakšanje. Uzmi iz '
                'blaga moje Crkve sve oproste i prikazuj za njih… O, kada bi '
                'znala njihove muke, neprestano bi za njih prinosila '
                'duhovnu milostinju i plaćala njihove dugove mojoj '
                'pravednosti." (Dn 1226)\n'
                '\n'
                'Premilosrdni Isuse, koji si sam rekao da Ti je milosrđe milo, '
                'u stan Svoga preblagog Srca dovodim duše iz čistilišta – '
                'duše koje su Ti osobito drage, a koje ipak moraju vraćati '
                'dug Tvojoj pravednosti – neka mlazovi Krvi i Vode koji su '
                'potekli iz Tvoga Srca ugase oganj čistilišnih muka da bi se '
                'i ondje slavila moć Tvoga milosrđa.\n'
                '\n'
                'Vječni Oče, pogledaj svojim milosrdnim pogledom duše koje '
                'trpe u čistilištu, a zatvorene su u premilosrdno Srce '
                'Isusovo. Molim Te, po pregorkoj muci Sina Tvoga, Isusa '
                'Krista, i po neizmjernoj gorčini koja je obuzela Njegovu '
                'presvetu dušu, pokaži svoje milosrđe dušama koje su pod '
                'Tvojim pravednim pogledom. Na njih upravi svoj pogled samo '
                'kroz rane Isusa, Sina Tvoga premiloga, jer vjerujemo da '
                'Tvojoj dobroti i smilovanju nema kraja. (Dn 1227)',
            '"Today bring to me the souls who are detained in purgatory, '
                'and immerse them in the abyss of my mercy. Let the torrents '
                'of my blood cool down their scorching flames. These souls '
                'are greatly loved by me, for they make satisfaction to my '
                'justice. It is in your power to bring them relief. Draw all '
                'the indulgences from the treasury of my Church and offer '
                'them in their behalf… Oh, if you only knew the torments '
                'they suffer, you would continually offer for them the alms '
                'of the spirit and pay off their debt to my justice." '
                '(Diary 1226)\n'
                '\n'
                'Most Merciful Jesus, you yourself have said that you desire '
                'mercy, so I bring into the abode of your Most Compassionate '
                'Heart the souls in purgatory – souls who are dear to you '
                'and who must yet render retribution to your divine justice. '
                'May the streams of Blood and Water which gushed forth from '
                'your Heart put out the flames of purgatory, that there too '
                'the power of your mercy may be celebrated.\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon the souls '
                'suffering in purgatory, who are enclosed in the Most '
                'Compassionate Heart of Jesus. I beg you, by the sorrowful '
                'Passion of your Son, Jesus, and by all the bitterness with '
                'which his most holy Soul was flooded, show your mercy to '
                'the souls who stand under the eye of your justice. Look '
                'upon them only through the wounds of Jesus, your most '
                'beloved Son; for we believe that your goodness and mercy '
                'have no limit. (Diary 1227)',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Ozeble duše', 'Lukewarm souls'),
          body: L10nText(
            '„Danas mi dovedi ozeble duše i uroni ih u ponor mojega '
                'milosrđa. Te duše najbolnije ranjavaju srce moje. Moja je '
                'duša u Maslinskome vrtu doživjela najveće gađenje zbog '
                'ozeble duše. One su bile povod mojim riječima: „Oče, ukloni '
                'ovaj kalež, ako je to volja Tvoja." Za njih je moje milosrđe '
                'posljednja slamka spasa." (Dn 1228)\n'
                '\n'
                'Premilosrdni Isuse, koji si samo smilovanje, u Tvoje '
                'premilosrdno Srce dovodim ozeble duše. Neka se zagriju na '
                'vatri Tvoje čiste ljubavi ove ohladnjele duše nalik '
                'leševima koje izazivaju Tvoje gađenje. O Isuse '
                'premilosrdni, svojim svemoćnim milosrđem privuci ih u sam '
                'žar svoje ljubavi – obdari ih svetom ljubavlju, jer Ti sve '
                'možeš!\n'
                '\n'
                'Vječni Oče, pogledaj svojim milosrdnim pogledom na '
                'ohladnjele duše zatvorene u Tvome premilosrdnom Srcu. Molim '
                'Te, po pregorkoj muci Sina Tvojega i trosatnom Njegovu '
                'umiranju na križu, dopusti da i one slave bezdane Tvoga '
                'milosrđa… (Dn 1229)',
            '"Today bring to me the souls who have become lukewarm, and '
                'immerse them in the abyss of my mercy. These souls wound my '
                'Heart most painfully. My soul suffered the most dreadful '
                'loathing in the Garden of Olives because of lukewarm souls. '
                'It was they who were the cause of my crying out: "Father, '
                'take this cup away from me, if it be your will." For them '
                'the last hope of salvation is to flee to my mercy." '
                '(Diary 1228)\n'
                '\n'
                'Most Compassionate Jesus, you are Compassion itself; I '
                'bring lukewarm souls into the abode of your Most '
                'Compassionate Heart. In this fire of your pure love let '
                'these tepid souls, who, like corpses, filled you with such '
                'loathing, be once again set aflame. O Most Compassionate '
                'Jesus, exercise the omnipotence of your mercy and draw them '
                'into the very ardor of your love; bestow upon them the gift '
                'of holy love, for you can do all things!\n'
                '\n'
                'Eternal Father, turn your merciful gaze upon the lukewarm '
                'souls enclosed in your Most Compassionate Heart. Father of '
                'Mercy, I beg you by the bitter Passion of your Son and by '
                'his three-hour agony on the cross: let them, too, glorify '
                'the abyss of your mercy… (Diary 1229)',
          ),
        ),
      ],
    ),
    NovenaData(
      id: 'st_joseph',
      title: L10nText('Devetnica sv. Josipu', 'Novena to St. Joseph'),
      subtitle: L10nText(
        'zaštitniku Crkve, obitelji i radnika',
        'patron of the Church, families and workers',
      ),
      description: L10nText(
        'Sveti Josipe, poočime Gospodina Isusa Krista i zaručniče Blažene '
            'Djevice Marije, moli se devet dana, dan po dan, za svaku nakanu.',
        'St. Joseph, foster father of the Lord Jesus Christ and spouse '
            'of the Blessed Virgin Mary, is invoked for nine days, one day '
            'at a time, for any intention.',
      ),
      opening: L10nText(
        'Sveti Josipe, poočime našega Gospodina Isusa Krista! Ja, '
            'siromašni grješnik, položio sam veliko povjerenje u tvoj moćan '
            'zagovor i znam da ti ne će biti uskraćena od Isusa nijedna '
            'molba. Budući da sada imam posebnu potrebu, odlučio sam se da te '
            'tijekom devet dana ustrajno zazivam, da po tvom zagovoru nađem '
            'uslišanje kod Boga.',
        'St. Joseph, foster father of our Lord Jesus Christ! I, a poor '
            'sinner, place great confidence in your powerful intercession, '
            'and I know that Jesus will refuse you nothing. Since I have a '
            'special need now, I have resolved to invoke you earnestly for '
            'nine days, that through your intercession I may find a hearing '
            'with God.',
      ),
      closing: L10nText(
        'Oče naš…\n'
            'Zdravo Marijo…\n'
            'Slava Ocu…\n'
            '\n'
            'LITANIJE SVETOM JOSIPU\n'
            '\n'
            '$_stJosephLitanyHr\n'
            '\n'
            'Moli za nas, sveti Josipe,\n'
            'da dostojni postanemo obećanja Kristovih.',
        'Our Father…\n'
            'Hail Mary…\n'
            'Glory be…\n'
            '\n'
            'LITANY OF SAINT JOSEPH\n'
            '\n'
            '$_stJosephLitanyEn\n'
            '\n'
            'Pray for us, St. Joseph,\n'
            'that we may be made worthy of the promises of Christ.',
      ),
      days: [
        NovenaDayData(
          theme: L10nText('Skrušeno povjerenje', 'Humble trust'),
          body: L10nText(
            'Sa skrušenim srcem dolazim ti, sveti Josipe, dobrostivi '
                'Poočime Isusa Krista. Pouzdano ti se obraćam za tvoj zagovor '
                'kod Boga da se ispune moje zamolbe, ukoliko se ne protive '
                'Božjoj volji. Sveti Josipe, moje je povjerenje tako veliko '
                'da smatram kako Bog ne može odbiti moje želje kad mu ih ti '
                'preneseš. Budući da ti je Vječni Otac iskazao takvu čast da '
                'je tebi ispred svih drugih pravednika povjerio svog '
                'jedinorođenog Sina i Njegovu prečistu Majku, ti si visoko '
                'umilostivljen. Sin te Božji časti, dok te je izabrao za '
                'svog hranitelja i bio ti je na zemlji poslušan. Zato ti sad '
                'na nebu neće uskratiti nijednu molbu. Duh Sveti te je '
                'konačno odredio za zaštitnika svoje Neoskvrnjene Zaručnice. '
                'Tako ti ni On neće nijednu milost uskratiti. Stoga mogu '
                'naći povjerenje, uslišanje na prijestolju trojstvenoga Boga '
                'kad te zazovem. Sveti Josipe, moli za me i ne dopusti da '
                'odem od tebe bez utjehe. Amen.',
            'With a contrite heart I come to you, St. Joseph, gentle '
                'foster father of Jesus Christ. I confidently seek your '
                'intercession before God, that my petitions may be granted, '
                'provided they do not run contrary to the will of God. St. '
                'Joseph, my trust in you is so great that I believe God '
                'cannot refuse what you ask of him on my behalf. Since the '
                'Eternal Father honoured you above all other just men by '
                'entrusting to you his only-begotten Son and his most pure '
                'Mother, you are highly favoured. The Son of God honours '
                'you, since he chose you as his guardian and was obedient to '
                'you on earth; and so now he will not refuse you any '
                'request in heaven. The Holy Spirit appointed you protector '
                'of his unspotted Bride, and so neither will he refuse you '
                'any grace. Therefore, when I invoke you, I may find '
                'confidence and a hearing before the throne of the triune '
                'God. St. Joseph, pray for me, and do not let me leave you '
                'without consolation. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Skrb za svetu obitelj', 'Care for the Holy Family'),
          body: L10nText(
            'Dragi sveti Josipe! Tebe častim pun djetinjeg povjerenja, '
                'tebe koji si sve svoje misli i brige upravio da prehraniš i '
                'zaštitiš Isusa i Mariju te na najbolji način upravljaš '
                'kućom. Nisi se plašio nikakva posla ni truda i svoju si '
                'snagu zalagao dan i noć za Isusa i Mariju. Zato te molim, '
                'sveti Josipe, prikloni mi svoje očinsko srce i pomozi mi u '
                'mojim željama. Usliši moj vapaj i daj da postanem dionikom '
                'tvoga zagovora, ukoliko se u tom ispunja Božja volja, '
                'kojoj se ja bezuvjetno podlažem. Amen.',
            'Dear St. Joseph! I honour you with all the confidence of a '
                'child, you who directed all your thoughts and cares toward '
                'feeding and protecting Jesus and Mary, and who governed '
                'your household so well. You feared no labour or hardship '
                'and spent your strength day and night for Jesus and Mary. '
                'I ask you, then, St. Joseph, to incline your fatherly '
                'heart toward me and help me in my needs. Hear my cry, and '
                'let me share in your intercession, insofar as God\'s will '
                'is fulfilled in it, to which I submit unconditionally. '
                'Amen.',
          ),
        ),
        NovenaDayData(
          theme:
              L10nText('Život s Isusom i Marijom', 'Life with Jesus and Mary'),
          body: L10nText(
            'Pozdravljam te, sveti Josipe! Štujem te iz svega srca. Tebe '
                'je Marija, Majka Božja, nazvala Poočimom svoga božanskog '
                'Sina i ljubila kao svog djevičanskog supruga. Spomeni se '
                'velike milosti, što si tako povjerljivo mogao živjeti '
                'zajedno s Isusom i Marijom. Kako si rado ispunjavao svoje '
                'dužnosti, kakvom li je nebeskom utjehom bilo preplavljeno '
                'tvoje srce. Sigurno ti je bila draža skromna kuća s '
                'njezinom radionicom u blizini Isusa i Marije nego '
                'veličanstvena palača na zemlji. Kako si brižno pohitao u '
                'nepoznato i pobjegao u Egipat da svoju obitelj zaštitiš '
                'pred Herodom. Kako je bila velika tvoja strpljivost u '
                'žalosti, strahu i nevolji! Sveti Josipe, zbog svih boli i '
                'radosti molim te da mi ishodiš od svog božanskog Posinka da '
                'ispuni moje srce radošću i usliša moje molbe. Ali posebno '
                'te molim, dođi mi u pomoć s Isusom i Marijom, u posljednjoj '
                'nevolji, u smrtni čas i daj da moje posljednje riječi budu: '
                'Isus, Marija, Josip! Amen.',
            'I greet you, St. Joseph! I venerate you with all my heart. '
                'Mary, the Mother of God, called you the foster father of '
                'her divine Son and loved you as her virginal spouse. '
                'Remember the great grace of living so intimately with '
                'Jesus and Mary. How willingly you carried out your duties; '
                'your heart was flooded with heavenly consolation. Surely '
                'the humble house with its workshop near Jesus and Mary was '
                'dearer to you than any magnificent palace on earth. How '
                'carefully you hurried into the unknown and fled into Egypt '
                'to protect your family from Herod. How great your patience '
                'was in sorrow, fear and distress! St. Joseph, for all '
                'those sorrows and joys I beg you to obtain from your divine '
                'Foster Son that he fill my heart with joy and hear my '
                'petitions. But above all I beg you: come to my aid with '
                'Jesus and Mary in my final distress, at the hour of my '
                'death, and let my last words be: Jesus, Mary, Joseph! '
                'Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Sedam radosti', 'The seven joys'),
          body: L10nText(
            'Sveti Josipe, Zaručniče preblažene Djevice Marije, '
                'podsjećam te na sedam radosti kojima je bilo ispunjeno '
                'tvoje srce: kad ti se anđeo Gospodnji ukazao i navijestio '
                'ti da je tvoja Zaručnica začela po Duhu Svetom i da će '
                'roditi Spasitelja svijeta; kad si ti u Svetoj noći prvi put '
                'zagrlio dijete Isusa; kad si vidio kako su se tri mudraca '
                'tom djetetu poklonila i prinijela mu za žrtvu zlato, '
                'tamjan i smirnu; kad ti se u Egiptu ukazao anđeo Gospodnji '
                'i zapovjedio ti da se sa svojom obitelji vratiš u svoju '
                'domovinu; kad si u Jeruzalemu pronašao u hramu izgubljeno '
                'dijete puno milosti i mudrosti; konačno kad ti je u '
                'Nazaretu dječak Isus bio poslušan i u razgovoru ti '
                'razveseljavao srce. Zbog tih sedam velikih radosti molim te '
                'ishodi i meni radost da jednom zauvijek i vječno gledam '
                'Boga. Amen.',
            'St. Joseph, spouse of the most blessed Virgin Mary, I '
                'remind you of the seven joys that filled your heart: when '
                'the angel of the Lord appeared to you and announced that '
                'your Bride had conceived by the Holy Spirit and would bear '
                'the Saviour of the world; when you embraced the child '
                'Jesus for the first time in the holy night; when you saw '
                'the three wise men adore the child and offer him gold, '
                'frankincense and myrrh; when the angel of the Lord appeared '
                'to you in Egypt and commanded you to return with your '
                'family to your homeland; when you found the lost child, '
                'full of grace and wisdom, in the temple in Jerusalem; and '
                'finally when the boy Jesus was obedient to you in Nazareth '
                'and gladdened your heart in your conversations. For these '
                'seven great joys I beg you to obtain for me the joy of '
                'seeing God one day, for ever and ever. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Sedam žalosti', 'The seven sorrows'),
          body: L10nText(
            'Sveti Josipe, časni hranitelju našega Gospodina Isusa '
                'Krista, spomeni se sedam velikih žalosti, koje je osjetilo '
                'tvoje srce: kad si pomislio da moraš otpustiti Mariju, '
                'svoju ljubljenu zaručnicu; kad si u Betlehemu s Marijom '
                'pronašao prenoćište u bijednoj staji; kad si ugledao kako '
                'božansko Dijete trpi najveće siromaštvo, a ti mu nisi '
                'mogao poslužiti prema njegovu dostojanstvu; kad je starac '
                'Šimun prorekao da će to Dijete i njegova Majka mnogo '
                'pretrpjeti; kad ti se anđeo Gospodnji ukazao i zapovjedio '
                'ti da s Djetetom i njegovom Majkom bježiš u stranu zemlju; '
                'kad si u Egiptu morao godinama u oskudici živjeti sa '
                'svojom obitelji; kad si izgubljenog Dječaka pun straha tri '
                'dana tražio, dok ga konačno nisi našao. Zbog tih svojih '
                'gorkih žalosti molim te da budeš moj zaštitnik kod Boga i '
                'da mi u mojim patnjama ishodiš u svako vrijeme predanje u '
                'svetu Božju volju. Amen.',
            'St. Joseph, worthy guardian of our Lord Jesus Christ, '
                'remember the seven great sorrows your heart felt: when you '
                'thought you must send away Mary, your beloved bride; when '
                'you found lodging for her in a poor stable at Bethlehem; '
                'when you saw the divine Child suffer the greatest poverty '
                'and could not serve him according to his dignity; when the '
                'old man Simeon prophesied that the Child and his Mother '
                'would suffer much; when the angel of the Lord appeared to '
                'you and commanded you to flee with the Child and his '
                'Mother into a foreign land; when you were forced to live '
                'for years in want with your family in Egypt; and when you '
                'sought the lost Boy for three days in fear until at last '
                'you found him. For these your bitter sorrows I beg you to '
                'be my protector before God, and to obtain for me, in all '
                'my trials, submission to God\'s holy will at every '
                'moment. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Ljubav i predanje', 'Love and surrender'),
          body: L10nText(
            'Svesrdno te pozdravljam, sveti Josipe, i zahvaljujem Bogu '
                'što te je izabrao za poočima svoga Sina i za zaručnika '
                'preblažene Djevice. Sveti Josipe, u pomisli na naizrecivu '
                'ljubav i radost koje si osjetio u krugu Isusa i Marije i '
                'na sve žalosti koje si nosio u zajedništvu sa svojom svetom '
                'obitelji molim milost da se ni u žalostima ni u radostima '
                'ne odijelim od Božje ljubavi, koja je prisutna u Kristu, '
                'našem Gospodinu. Amen.',
            'I greet you with all my heart, St. Joseph, and I thank God '
                'for choosing you as the foster father of his Son and the '
                'spouse of the most blessed Virgin. St. Joseph, mindful of '
                'the unutterable love and joy you experienced in the company '
                'of Jesus and Mary, and of all the sorrows you bore in '
                'union with your holy family, I beg the grace that neither '
                'in sorrow nor in joy may I ever be separated from the love '
                'of God, which is ours in Christ our Lord. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
            'Čuvar najvećeg blaga',
            'Guardian of the greatest treasure',
          ),
          body: L10nText(
            'Pozdravljam te, hvalevrijedni sveti Josipe, čuvaru najvećeg '
                'blaga na nebu i na zemlji, hranitelju onoga koji hrani sva '
                'stvorenja. Koga su mnogi praoci i kraljevi željeli vidjeti '
                'i čuti, a ipak nisu ni vidjeli ni čuli, koga si ti na '
                'svojim rukama nosio, njegovao i štitio. Zbog te '
                'jedinstvene časti za koju te je Bog odvijeka izabrao, '
                'ishodi mi kod Božanskog Posinka, našega Gospodina i Suca '
                'Isusa Krista, oproštenje mojih grijeha, milost i '
                'smilovanje. Amen.',
            'I greet you, praiseworthy St. Joseph, guardian of the '
                'greatest treasure in heaven and on earth, nurturer of him '
                'who nourishes all creatures. Many patriarchs and kings '
                'longed to see and hear him whom you carried in your arms, '
                'cherished and protected, yet they neither saw nor heard '
                'him. For that unique honour for which God chose you from '
                'all eternity, obtain for me from your divine Foster Son, '
                'our Lord and Judge Jesus Christ, the forgiveness of my '
                'sins, grace and mercy. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Zagovor na nebu', 'Intercession in heaven'),
          body: L10nText(
            'Sveti Josipe, ponosu patrijarha, blistavi potomče doma '
                'Davidova, pozdravljam te sa svima svetima na nebu. Svojim '
                'zagovorom uspijevao si mnogo kod utjelovljenog Božjeg Sina '
                'već na zemlji, na nebu možeš još više. Jer onaj, koji ti je '
                'na ovom svijetu bio poslušan, ništa ti ne odbija u svom '
                'kraljevstvu, nego ti ispunjava sve tvoje molbe i pruža '
                'svoju milost onima za koje ju ti izmoliš. Prikloni mi zato '
                'svoje dobrostive oči, ljubazni oče, kad se u svojim '
                'željama pouzdano obratim tebi i opskrbi me pobožnim '
                'životom i blaženom smrću. Amen.',
            'St. Joseph, glory of the patriarchs, radiant descendant of '
                'the house of David, I greet you together with all the '
                'saints in heaven. Your intercession prevailed so much '
                'already on earth with the incarnate Son of God; in heaven '
                'you can do still more. For he who was obedient to you here '
                'on earth refuses you nothing in his kingdom, but grants '
                'all your requests and extends his grace to those for whom '
                'you obtain it. Turn your kindly eyes toward me, then, '
                'gentle father, when I confidently address you in my needs, '
                'and provide me with a devout life and a happy death. '
                'Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Predan volji Božjoj', 'Surrendered to God\'s will'),
          body: L10nText(
            'Dragi sveti Josipe, tebi sam se utekao, u tebe se pouzdao. '
                'Uvjeren sam da ćeš Bogu preporučiti moju želju. Po tvojoj '
                'ljubavi, koja te je u radosti i žalosti vezala s Isusom i '
                'Marijom, utječem se tebi za zagovor. O dragi, blagi, '
                'dobrostivi sveti Josipe, pohiti mi u pomoć u mojoj nevolji '
                'i dopusti mi da ti se izručim tijelom i dušom. Želim '
                'živjeti kao ti, posve predan u volju Božju, smjeran, '
                'ponizan kao vjerna sluga u skrovitosti. Tako se nadam da '
                'ću jednom s tobom postati dionikom i neke nebeske slave, '
                'da s Marijom zauvijek hvalim i slavim trojstvenoga Boga. '
                'Amen.\n'
                '\n'
                'ZAVRŠNA MOLITVA\n'
                '\n'
                'Gospodine Isuse Kriste, ti si naše spasenje, naš život i '
                'naše uskrsnuće! Zato te molim, ne prepusti me strahu i '
                'zdvajanju, nego zbog boli i bezbrojnih zasluga svoje Majke '
                'Marije i svog vjernog poočima Josipa pomozi svom sluzi '
                'kojega si otkupio svojom dragocjenom krvlju. Amen.',
            'Dear St. Joseph, to you I have fled, in you I have placed '
                'my trust. I am convinced that you will commend my request '
                'to God. By the love that bound you to Jesus and Mary in '
                'joy and in sorrow, I appeal to you for your intercession. '
                'O dear, gentle, kind St. Joseph, hasten to my aid in my '
                'distress, and let me give myself up to you in body and '
                'soul. I desire to live as you lived, wholly surrendered '
                'to the will of God, modest and humble as a faithful '
                'servant in obscurity. Thus I hope that one day I may share '
                'with you in some heavenly glory, and with Mary may forever '
                'praise and glorify the triune God. Amen.\n'
                '\n'
                'CLOSING PRAYER\n'
                '\n'
                'Lord Jesus Christ, you are our salvation, our life and our '
                'resurrection! I beg you, do not abandon me to fear and '
                'despair, but by the sorrows and countless merits of your '
                'Mother Mary and of your faithful foster father Joseph, '
                'help your servant whom you have redeemed with your '
                'precious blood. Amen.',
          ),
        ),
      ],
    ),
    NovenaData(
      id: 'stepinac',
      title: L10nText(
        'Devetnica bl. Alojziju Stepincu',
        'Novena to Blessed Aloysius Stepinac',
      ),
      subtitle: L10nText(
        'pastiru i mučeniku, za domovinu i obitelji',
        'pastor and martyr, for the homeland and families',
      ),
      description: L10nText(
        'Prema obliku devetnice kakvu donosi Hrvatska katolička mreža, s '
            'namjerom za hrvatske katoličke obitelji ili za osobnu nakanu. Svaki '
            'dan moli se kratka molitva, a molitva u čast bl. Alojzija, litanije i '
            'molba za njegovo proglašenje svetim dolaze u zajedničkom okviru. '
            'Preporučuje se u devetnici pričestiti se na nakanu devetnice, a po '
            'potrebi i ispovjediti.',
        'Following the form published by the Croatian Catholic network, '
            'prayed for Croatian Catholic families or for one\'s own intention. '
            'Each day gives a short meditation; the prayer in honour of Bl. '
            'Aloysius, his litany and the prayer for his canonization form the '
            'common frame. Holy Communion on the novena intention is '
            'recommended, with confession if needed.',
      ),
      opening: L10nText(
        'MOLITVA U ČAST BL. ALOJZIJA STEPINCA\n'
            '\n'
            'Svemogući i milosrdni Oče, ti si nam u blaženom Alojziju dao sjajni '
            'lik Dobrog Pastira koji, učvršćen jakošću Duha Svetoga, dade svoj '
            'život za svoj narod. Daj nam nasljedovati primjer njegove slobode i '
            'čvrstoće ispovijedanjem prave vjere u jedinstvu Katoličke Crkve, da '
            'ti tako ostanemo vjerni sve do smrti. Po Kristu Gospodinu našemu. '
            'Amen.\n'
            '\n'
            'MOLITVA ZA PROGLAŠENJE BL. ALOJZIJA STEPINCA SVETIM\n'
            '\n'
            'Gospodine Bože, izvore svetosti i milosti, blaženoga Alojzija, '
            'pastira i mučenika, pozvao si da ti služi kao navjestitelj i '
            'branitelj istine i kao hrabri svjedok vjernosti Crkvi. Poslušan '
            'tvojoj Riječi i vođen Duhom tvoje ljubavi, zauzimao se za siromašne '
            'i obespravljene; ostavio nam je divno svjetlo čiste savjesti, '
            'pouzdanja u tebe i ustrajnosti u trpljenju. Ponizno te molimo da nas '
            'obdariš svojom radošću te blaženoga Alojzija ubrojiš među svece '
            'sveopće Crkve, da bismo ga mogli još predanije slijediti i uteći se '
            'njegovu moćnom zagovoru u svojim životnim potrebama. Po njegovim '
            'molitvama jačaj proročki glas Crkve koji širi nadu u dolazak tvoga '
            'kraljevstva, praćen blizinom i utjehom Blažene Djevice Marije, Majke '
            'i Kraljice vjernoga ti naroda. Po Kristu Gospodinu našemu. Amen.\n'
            '\n'
            'LITANIJE BL. ALOJZIJA STEPINCA\n'
            '\n'
            'Gospodine, smiluj se!\n'
            'Kriste, smiluj se!\n'
            'Gospodine, smiluj se!\n'
            'Oče nebeski, Bože, smiluj nam se!\n'
            'Sine, Otkupitelju svijeta, Bože, smiluj nam se!\n'
            'Duše Sveti, Bože, smiluj nam se!\n'
            'Sveto Trojstvo, jedan Bože, smiluj nam se!\n'
            'Isuse, dobri Pastiru, smiluj se nama!\n'
            'Isuse, jakosti mučenika, smiluj se nama!\n'
            'Isuse, učitelju apostola, smiluj se nama!\n'
            'Isuse, svjetlosti istinita, smiluj se nama!\n'
            'Isuse, dobroto beskrajna, smiluj se nama!\n'
            'Isuse, kruno sviju svetih, smiluj se nama!\n'
            'Sveta Marijo, moli za nas!\n'
            'Bl. Alojzije Stepinče, moli za nas!\n'
            'Pastiru siromašnih, moli za nas!\n'
            'Hrabri svjedoče Božje ljubavi, moli za nas!\n'
            'Branitelju crkvenog jedinstva, moli za nas!\n'
            'Uzore kršćanske mirne savjesti, moli za nas!\n'
            'Zrno umrlo za plodove vječnosti, moli za nas!\n'
            'Jasni svjetioniče u tami nasilja, moli za nas!\n'
            'Cvijete niknuli u vrtu Božje riječi, moli za nas!\n'
            'Blaga roso duhovnih darova, moli za nas!\n'
            'Žarka iskro svećeničke duhovnosti, moli za nas!\n'
            'Vidljivi smjerokazu kršćanskoj mladeži, moli za nas!\n'
            'Čisto ogledalo opraštanja neprijateljima, moli za nas!\n'
            'Vjerni nasljedovatelju Kristova križa, moli za nas!\n'
            'Navjestitelju Božje istine, moli za nas!\n'
            'Uzorni častitelju Blažene Djevice Marije, moli za nas!\n'
            'Primjeru ispovjednika Kristova imena, moli za nas!\n'
            'Prokušani služitelju euharistijskog otajstva, moli za nas!\n'
            'Vjerodostojni pronositelju poniznosti, moli za nas!\n'
            'Ljubitelju svete Majke Crkve, moli za nas!\n'
            'Tješitelju nevino osuđenih, moli za nas!\n'
            'Strpljivi hodočasniče na putu trpljenja, moli za nas!\n'
            'Uresu crkvenoga zajedništva, moli za nas!\n'
            'Donositelju Kristove radosti ožalošćenima, moli za nas!\n'
            'Zaštitniče potlačenih i napuštenih, moli za nas!\n'
            'Protivniče svake nepravde, moli za nas!\n'
            'Mudri učitelju bogobojaznosti i poštivanja života, moli za nas!\n'
            'Propovjedniče pravednosti, moli za nas!\n'
            'Gorljivi tražitelju pomirenja, moli za nas!\n'
            'Revni graditelju sloge među narodima, moli za nas!\n'
            'Budni čuvaru ljudskoga dostojanstva, moli za nas!\n'
            'Neprijeporni zagovorniče vrijednosti obitelji, moli za nas!\n'
            'Gromki glasu onih kojima je glas oduzet, moli za nas!\n'
            'Potporo slabih i odbačenih, moli za nas!\n'
            'Neumorni suputniče klonulih, moli za nas!\n'
            'Prijatelju svakoga čovjeka u potrebi, moli za nas!\n'
            'Postojani stožeru u našim kušnjama, moli za nas!\n'
            'Nesebični darivatelju primljenih dobara, moli za nas!\n'
            'Promicatelju istinskoga domoljublja, moli za nas!\n'
            'Dragocjeni daru Crkvi Hrvata, moli za nas!\n'
            '\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, oprosti nam, '
            'Gospodine!\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, usliši nas, '
            'Gospodine!\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, smiluj se nama, '
            'Gospodine!\n'
            '\n'
            'Moli za nas, blaženi Alojzije.\n'
            'Da dostojni postanemo obećanja Kristovih.\n'
            '\n'
            'Pomolimo se. Gospodine, Bože naš, ti si bl. Alojziju Stepincu dao '
            'milost čvrste vjere u Isusa Krista i spremnost da trpi za njega sve '
            'do mučeničke smrti. Pomozi nam slijediti njegov primjer, da bismo '
            'ljubili Krista kako ga je on ljubio i služili Crkvi kako joj je on '
            'služio. Po Kristu Gospodinu našemu. Amen.',
        'PRAYER IN HONOUR OF BL. ALOYSIUS STEPINAC\n'
            '\n'
            'Almighty and merciful Father, in blessed Aloysius you gave us the '
            'radiant image of the Good Shepherd who, strengthened by the power of '
            'the Holy Spirit, gave his life for his people. Grant that we may '
            'follow the example of his freedom and steadfastness by professing '
            'the true faith in the unity of the Catholic Church, so that we may '
            'remain faithful to you unto death. Through Christ our Lord. Amen.\n'
            '\n'
            'PRAYER FOR THE CANONIZATION OF BL. ALOYSIUS STEPINAC\n'
            '\n'
            'Lord God, source of holiness and grace, you called blessed '
            'Aloysius, shepherd and martyr, to serve you as a herald and defender '
            'of the truth and as a brave witness of fidelity to the Church. '
            'Obedient to your Word and led by the Spirit of your love, he stood '
            'up for the poor and the disenfranchised; he left us the wonderful '
            'light of a clear conscience, of trust in you and of perseverance in '
            'suffering. We humbly ask you to fill us with your joy and to number '
            'blessed Aloysius among the saints of the universal Church, so that '
            'we may follow him more devotedly and have recourse to his powerful '
            'intercession in the needs of our lives. Through his prayers '
            'strengthen the prophetic voice of the Church that spreads hope in '
            'the coming of your kingdom, accompanied by the closeness and '
            'consolation of the Blessed Virgin Mary, Mother and Queen of your '
            'faithful people. Through Christ our Lord. Amen.\n'
            '\n'
            'LITANY OF BL. ALOYSIUS STEPINAC\n'
            '\n'
            'Lord, have mercy. Christ, have mercy. Lord, have mercy.\n'
            'God the Father of heaven, have mercy on us.\n'
            'God the Son, Redeemer of the world, have mercy on us.\n'
            'God the Holy Spirit, have mercy on us.\n'
            'Holy Trinity, one God, have mercy on us.\n'
            'Jesus, good Shepherd, have mercy on us.\n'
            'Jesus, strength of martyrs, have mercy on us.\n'
            'Jesus, teacher of apostles, have mercy on us.\n'
            'Jesus, true light, have mercy on us.\n'
            'Jesus, boundless goodness, have mercy on us.\n'
            'Jesus, crown of all the saints, have mercy on us.\n'
            'Holy Mary, pray for us.\n'
            'Blessed Aloysius Stepinac, pray for us.\n'
            'Shepherd of the poor, pray for us.\n'
            'Brave witness of God\'s love, pray for us.\n'
            'Defender of the unity of the Church, pray for us.\n'
            'Model of a Christian conscience at peace, pray for us.\n'
            'Grain that died for the fruits of eternity, pray for us.\n'
            'Clear lamp in the darkness of violence, pray for us.\n'
            'Flower sprung in the garden of God\'s word, pray for us.\n'
            'Gentle dew of spiritual gifts, pray for us.\n'
            'Bright spark of priestly holiness, pray for us.\n'
            'Visible signpost for Christian youth, pray for us.\n'
            'Pure mirror of forgiveness of enemies, pray for us.\n'
            'Faithful follower of the Cross of Christ, pray for us.\n'
            'Herald of God\'s truth, pray for us.\n'
            'Exemplary servant of the Blessed Virgin Mary, pray for us.\n'
            'Example of the confessor of Christ\'s name, pray for us.\n'
            'Proven servant of the Eucharistic mystery, pray for us.\n'
            'Trustworthy bearer of humility, pray for us.\n'
            'Lover of our holy Mother the Church, pray for us.\n'
            'Comforter of the unjustly condemned, pray for us.\n'
            'Patient pilgrim on the way of suffering, pray for us.\n'
            'Ornament of the communion of the Church, pray for us.\n'
            'Bringer of Christ\'s joy to the sorrowful, pray for us.\n'
            'Protector of the oppressed and the abandoned, pray for us.\n'
            'Opponent of every injustice, pray for us.\n'
            'Wise teacher of the fear of God and of respect for life, pray for '
            'us.\n'
            'Preacher of righteousness, pray for us.\n'
            'Zealous seeker of reconciliation, pray for us.\n'
            'Earnest builder of concord among nations, pray for us.\n'
            'Watchful guardian of human dignity, pray for us.\n'
            'Unquestionable advocate of the value of the family, pray for us.\n'
            'Loud voice of those who have been silenced, pray for us.\n'
            'Support of the weak and the rejected, pray for us.\n'
            'Tireless companion of the weary, pray for us.\n'
            'Friend of every person in need, pray for us.\n'
            'Steadfast pillar in our trials, pray for us.\n'
            'Selfless steward of the gifts received, pray for us.\n'
            'Promoter of true patriotism, pray for us.\n'
            'Precious gift to the Church of the Croats, pray for us.\n'
            '\n'
            'Lamb of God, you take away the sins of the world, spare us, O '
            'Lord.\n'
            'Lamb of God, you take away the sins of the world, hear us, O '
            'Lord.\n'
            'Lamb of God, you take away the sins of the world, have mercy on '
            'us.\n'
            '\n'
            'Pray for us, blessed Aloysius.\n'
            'That we may be made worthy of the promises of Christ.\n'
            '\n'
            'Let us pray. Lord our God, you gave blessed Aloysius Stepinac the '
            'grace of firm faith in Jesus Christ and the readiness to suffer '
            'for him even unto martyrdom. Help us to follow his example, that we '
            'may love Christ as he loved him and serve the Church as he served '
            'her. Through Christ our Lord. Amen.',
      ),
      closing: L10nText(
        'STEPINČEVA MOLITVA GOSPI ZA HRVATSKU\n'
            '\n'
            'Zdravo, Presveta Djevice i Majko Božja Marijo, moćna zaštitnice '
            'naše domovine Hrvatske! Premda nevrijedni da ti služimo, ipak te, '
            'uzdajući se u ljubav i divnu blagost tvoju, izabiremo danas pred '
            'cijelim dvorom nebeskim za Gospodaricu, odvjetnicu i majku svoju i '
            'cijeloga našega naroda te čvrsto odlučujemo da ćemo ti drage volje i '
            'vjerno služiti.\n'
            '\n'
            'Molimo te usrdno da nam svima uz prijestolje Božanskog Sina '
            'isprosiš milost i milosrđe, spasenje i blagoslov, pomoć i zaštitu u '
            'svim pogibeljima i nevoljama. Ti si Kraljica i Majka milosrđa, '
            'Pomoćnica kršćana i Tješiteljica žalosnih. Zato ti iskazujemo svoje '
            'djetinje pouzdanje kako ti je naš narod vazda kroz vjekove '
            'iskazivao.\n'
            '\n'
            'Tvojoj majčinskoj zaštiti preporučamo svoje duhovne i svjetovne '
            'poglavare, cijelu našu domovinu i cijeli naš narod u ovim teškim '
            'vremenima kušnja. Izmoli nam svima vjernost u katoličkoj vjeri, da u '
            'krilu svete Crkve provodimo dane u miru i bez straha, u blagostanju '
            'i poštenju i tako zavrijedimo doći jednom do vječnoga života da '
            'slavimo ondje trojedinog Boga uvijeke. Amen.',
        'STEPINAC\'S PRAYER TO OUR LADY FOR CROATIA\n'
            '\n'
            'Hail, most holy Virgin and Mother of God Mary, mighty protectress '
            'of our homeland Croatia! Though we are unworthy to serve you, '
            'trusting in your love and wonderful gentleness we choose you today, '
            'before the whole court of heaven, as our Lady, advocate and mother, '
            'and as the mother of our whole people, and we firmly resolve to '
            'serve you willingly and faithfully.\n'
            '\n'
            'We earnestly beg you to obtain for us all, before the throne of '
            'your divine Son, grace and mercy, salvation and blessing, help and '
            'protection in every danger and need. You are the Queen and Mother '
            'of mercy, Help of Christians and Comforter of the afflicted. '
            'Therefore we show you the childlike trust that our people have '
            'always shown you through the centuries.\n'
            '\n'
            'To your motherly protection we commend our spiritual and civil '
            'leaders, our whole homeland and our whole people in these hard '
            'times of trial. Obtain for us all fidelity to the Catholic faith, '
            'that within the bosom of holy Church we may spend our days in peace '
            'and without fear, in prosperity and honesty, and so deserve to come '
            'one day to eternal life and there glorify the triune God for ever. '
            'Amen.',
      ),
      days: [
        NovenaDayData(
          theme: L10nText('Temelj – obitelj', 'The foundation – the family'),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Žalosno gledamo kako se sva dobra ruše. Kao da je sve zahvatio '
                'razorni potres: sve se koleba i trese; nema ni u čem stalnosti. '
                'Zlo se razlijeva u daleke širine, ali se zarilo i u dubine; '
                'pokolebalo je i temelje; otrovni crv zagrizao je i korijen. Taj '
                'korijen – to je obitelj, koja je temelj naroda i kraljevstva '
                'Božjega na zemlji.\n'
                '\n'
                'Sa strahom i tugom gledamo već na tolike razvaline i ruševine '
                'naših hrvatskih obitelji. Nestaju s naših kućnih ognjišta toplote '
                'blage Božje ljubavi, popuštaju i kidaju se svete veze, bure '
                'strasti pustoše obiteljskim svetištima sve do gole pustoši."\n'
                '\n'
                'Bl. Alojzije, moli za naše obitelji.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"Sadly we watch all that is good being torn down. It is as if a '
                'devastating earthquake had struck everything: all is swaying and '
                'shaking; there is nothing stable. Evil spreads to distant '
                'horizons, but it has burrowed into the depths as well; it has '
                'shaken the foundations; the poisonous worm has gnawed at the very '
                'root. That root is the family, which is the foundation of a '
                'nation and of the kingdom of God on earth.\n'
                '\n'
                'With fear and sorrow we already look upon so many ruins of our '
                'Croatian families. The warmth of God\'s gentle love is vanishing '
                'from our hearths, holy bonds are loosening and breaking, and the '
                'storms of passion ravage our family sanctuaries until nothing '
                'but desolation remains."\n'
                '\n'
                'Bl. Aloysius, pray for our families.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Škola kreposti', 'A school of virtue'),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Naše obitelji treba da i opet postanu škole i vježbališta '
                'kršćanskih kreposti, osobito kreposti straha Božjega i '
                'pobožnosti. Muž i žena moraju prije svega biti svjesni '
                'dostojanstva i veličine svetoga ženidbenoga veza, a potom i '
                'preozbiljne i po vječnost odlučne odgovornosti pred Bogom Sucem; '
                'djeca moraju u roditeljima neprestano gledati zamjenike Božje, u '
                'čijim je rukama položen za njih blagoslov Božji i prema tomu '
                'sudbina njihova na ovom i na drugom svijetu."\n'
                '\n'
                'Bl. Alojzije, moli za roditelje i djecu.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"Our families must once again become schools and training '
                'grounds of Christian virtue, especially of the fear of God and of '
                'devotion. Husband and wife must above all be aware of the '
                'dignity and greatness of the holy bond of marriage, and then of '
                'their serious responsibility, decisive for eternity, before God '
                'the Judge; children must always see in their parents the '
                'representatives of God, in whose hands God\'s blessing is placed '
                'for them and with it their destiny in this world and the '
                'next."\n'
                '\n'
                'Bl. Aloysius, pray for parents and children.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Sloboda u Kristu', 'Freedom in Christ'),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Nikad, dakle, ne možemo dovoljno naglasiti da bi sva vaša '
                'sloboda bila pusta fikcija, koja nosi u sebi klicu smrti, ako '
                'sav vaš javni i privatni život ne bi bio prožet duhom Evanđelja '
                'i ako naše kršćanstvo ne bi bilo čitavo i potpuno. Vi ste, '
                'govori apostol, \u201Eslobodni, ali ne da biste imali slobodu kao '
                'pokrivač pakosti, nego kao sluge Božje. Sve poštujte, braću '
                'ljubite, Boga se bojte, kralja štujte\u201C (1 Pt 2, 16)."\n'
                '\n'
                'Bl. Alojzije, moli da nam Evanđelje prožme sav život.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"We can therefore never stress enough that all your freedom '
                'would be an empty fiction bearing within it the seed of death, '
                'unless your whole public and private life were permeated by the '
                'spirit of the Gospel, and unless our Christianity were whole and '
                'complete. As the Apostle says, you are \u2018free, but not using '
                'your freedom as a cloak for malice, but as servants of God. Give '
                'respect to all, love the brotherhood, fear God, honour the '
                'emperor\u2019 (1 Pet 2:16)."\n'
                '\n'
                'Bl. Aloysius, pray that the Gospel may permeate our whole life.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
            'Zajednička molitva u kući',
            'Common prayer at home',
          ),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Uz strah Božji treba da kuće naših obitelji ispunja i duh tople '
                'pobožnosti, koja će se pokazati osobito u zajedničkoj molitvi '
                'prije i poslije jela, u zajedničkoj večernjoj molitvi, osobito u '
                'molitvi svete krunice, pa u nedjeljnoj pobožnosti, kod koje će se '
                'uz prikladne molitve čitati sveto Pismo, kršćanski nauk ili koje '
                'drugo pobožno štivo. Jer \u201Egdje su dvojica ili trojica u moje '
                'ime skupljeni, ja sam među njima\u201C – kaže Isus Krist; a čega '
                'nam više treba i što će više očuvati i spasiti naš narod nego da '
                'se Isus Krist nastani u našim obiteljima!"\n'
                '\n'
                'Bl. Alojzije, nauči nas moliti zajedno.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"Together with the fear of God, the homes of our families must '
                'be filled with the spirit of warm devotion, shown especially in '
                'common prayer before and after meals, in common evening prayer, '
                'above all in the prayer of the holy rosary, and in Sunday '
                'devotion, where the holy Scriptures, Christian doctrine or other '
                'pious reading are read alongside fitting prayers. For \u2018where '
                'two or three are gathered in my name, there am I in their '
                'midst\u2019, says Jesus Christ; and what do we need more, and what '
                'will preserve and save our people more, than that Jesus Christ '
                'make his home in our families!"\n'
                '\n'
                'Bl. Aloysius, teach us to pray together.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Poštovanje žene i majke', 'Reverence for wives and mothers'),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Naša narodna poslovica veli da dobra žena drži tri ugla kuće. '
                'Ako je tako, je li onda čudo što Sveto Pismo traga za njom kao '
                'za dragim biserom kad pita: \u201EJaku ženu tko će naći? Jer '
                'vrijedi više nego biser.\u201C\n'
                '\n'
                'U ovo naše doba, kad se vrijednost čovjeka ne mjeri po '
                'krepostima nego po novcu, kad se ne mjeri po razumu prosvijetljenu '
                'vjerom već po srcu gonjenu strašću, nije laka stvar naći ženu '
                'koju Sveto Pismo hvali, a koja mora imati ona tri svojstva što '
                'sačinjavaju tri ugla kuće: iskrenu pobožnost, stidljivu '
                'povučenost i neumornu radinost."\n'
                '\n'
                'Bl. Alojzije, blagoslovi sve majke i žene našega naroda.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"Our national proverb says that a good woman holds three corners '
                'of the house. If that is so, is it any wonder that Scripture '
                'searches for her as for a precious pearl when it asks: \u2018Who '
                'shall find a valiant woman? For she is worth far more than '
                'pearls\u2019.\n'
                '\n'
                'In our age, when a person\'s worth is measured not by virtue but '
                'by money, not by a mind enlightened by faith but by a heart '
                'driven by passion, it is no easy thing to find the woman whom '
                'Scripture praises, who must have the three qualities that make up '
                'three corners of the house: sincere devotion, modest reserve and '
                'untiring diligence."\n'
                '\n'
                'Bl. Aloysius, bless all the mothers and women of our people.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Muževi – svjetlo obitelji', 'Husbands – light of the family'),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Katolicima danas mnogo fali junaštvo i odvažnost u ispovijedanju '
                'svete Kristove vjere. Vi, muževi, budite u tome odvažni! Budite '
                'uvijek i na svakom mjestu pravi sinovi Crkve, budite pravi '
                'katolički muževi i u obiteljima svojima i u javnom životu. U '
                'obiteljima svijetlite svojim dobrim primjerom. Budite muževi ne '
                'na jeziku, nego na djelu. Treba li dati drugima u obitelji primjer '
                'kako treba moliti, kako treba polaziti k stolu Gospodnjem, kako '
                'treba živjeti kršćanskim životom, tad u prvom redu vi, muževi, '
                'treba da prednjačite."\n'
                '\n'
                'Bl. Alojzije, daj muževima hrabrost svjedočenja.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"Catholics today lack much of the courage and boldness to '
                'profess the holy faith of Christ. You, husbands, be bold in this! '
                'Be always and everywhere true sons of the Church, be true '
                'Catholic men both in your families and in public life. In your '
                'families shine by your good example. Be men not in word but in '
                'deed. If others in the family are to be given an example of how '
                'to pray, how to approach the Lord\'s table, how to live the '
                'Christian life, then you, husbands, must be the first to lead."\n'
                '\n'
                'Bl. Aloysius, give husbands the courage to bear witness.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
            'Nerazrješivost ženidbe',
            'The indissolubility of marriage',
          ),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Božje pravo, koje je uzdiglo ženidbu na čast sakramenta i '
                'učinilo ju nerazrešivom, mora danas da ustupi mjesto ljudskom '
                'pravu, stvorenom prema pohotama i neurednim željama pokvarene '
                'ljudske naravi. Gazi se najvećom lakoćom zakon Božji, na kojem '
                'počiva temelj obitelji i budućnost i sreća svakog pojedinog '
                'naroda i čitavog čovječanstva.\n'
                '\n'
                'Zakoni su Božji usko povezani među sobom, i raskineš li jedan, '
                'kidaju se i drugi, i onda se sve ruši kao i stroj koji prestaje '
                'raditi ako se izvadi ma samo jedan kotač."\n'
                '\n'
                'Bl. Alojzije, čuvaj nerazrješivost svakoga kršćanskog braka.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"The law of God, which raised marriage to the dignity of a '
                'sacrament and made it indissoluble, must today give way to human '
                'law, created according to the lusts and disordered desires of '
                'corrupted human nature. The law of God, on which rest the '
                'foundation of the family and the future and happiness of every '
                'nation and of all mankind, is trampled upon with the greatest '
                'ease.\n'
                '\n'
                'God\'s laws are closely bound together; break one and the others '
                'are torn as well, and then everything collapses like a machine '
                'that stops working if even a single wheel is removed."\n'
                '\n'
                'Bl. Aloysius, guard the indissolubility of every Christian '
                'marriage.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Zahvalnost i poštenje', 'Gratitude and honesty'),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Zahvalite Gospi za tradicionalni osjećaj poštenja i čestitosti, '
                'koje izvire iz svete vjere, kao što i potok iz bistrog izvora. '
                'Zahvalite joj za sačuvani osjećaj poštenoga i kreposnog '
                'kršćanskog obiteljskog života, koji je temelj zdravog narodnog '
                'života, a koji nije kadra nadomjestiti nikakva umjetna krparija '
                'civilnih naredaba i zakona. Zahvalite joj za osjećaj poštenoga '
                'građanskog poretka, koji se temelji na zakonu Božjem.\n'
                '\n'
                'Na svemu dakle, dragi moji vjernici, da se poslužim riječima sv. '
                'Pavla, na svemu zahvalite danas Bogu i Majci Božjoj. To je sveta '
                'vaša dužnost; ali to je ujedno i najbolja preporuka i molba da '
                'primite nova dobročinstva u budućnosti."\n'
                '\n'
                'Bl. Alojzije, nauči nas zahvalnosti.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"Thank Our Lady for the traditional sense of honesty and '
                'uprightness that flows from the holy faith as a stream from a '
                'clear spring. Thank her for the preserved sense of honest and '
                'virtuous Christian family life, which is the foundation of a '
                'healthy national life, and which no artificial patchwork of '
                'civil decrees and laws can replace. Thank her for the sense of '
                'an honest civil order founded on the law of God.\n'
                '\n'
                'In all things, then, my dear faithful, to use the words of St. '
                'Paul, give thanks today to God and to the Mother of God. That is '
                'your holy duty; but it is also the best recommendation and '
                'request that you may receive new blessings in the future."\n'
                '\n'
                'Bl. Aloysius, teach us gratitude.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
            'Domovina i vječnost',
            'Homeland and eternity',
          ),
          body: L10nText(
            'Iz Stepinčeve propovijedi:\n'
                '\n'
                '„Vjerna Bogu i svetoj Kristovoj Crkvi izvršit će naša Hrvatska '
                'onu uzvišenu misiju koju zemaljska domovina ima da vrši u '
                'promicanju nadnaravnih dobara svojih članova. Vjerna Bogu i Crkvi '
                'pokazat će da vjeruje da je konačni cilj svega ljudskog teženja '
                'vječnost, gdje se nalazi prava vječna domovina.\n'
                '\n'
                'Cijeneći i zaštićujući vjerske i moralne vrednote, pokazat će da '
                'vjeruje da je zemaljska domovina samo onda prava majka kad nam '
                'sklapa ruke i uči nas \u201Edati Bogu Božje\u201C, te da je samo '
                'onda istinska skrbnica našeg života kad nam korake upućuje na '
                'staze koje vode u visinu i kad uklanja smutnje od duša koje je '
                'Bog stvorio za sebe."\n'
                '\n'
                'Bl. Alojzije, čuvaj Hrvatsku u vjernosti Bogu.\n'
                '\n'
                'Završna molitva\n'
                '\n'
                'Bože, koji si blaženoga Alojzija učinio vjernim pastirem i '
                'hrabrim svjedokom istine, po njegovu zagovoru daj nam ustrajnost '
                'u vjeri i ljubavi prema Crkvi i narodu. Po Kristu Gospodinu '
                'našemu. Amen.',
            'From a sermon of Stepinac:\n'
                '\n'
                '"Faithful to God and to the holy Church of Christ, our Croatia '
                'will fulfil that sublime mission which an earthly homeland has '
                'to carry out in promoting the supernatural goods of its members. '
                'Faithful to God and to the Church, it will show that it believes '
                'that the final goal of all human striving is eternity, where the '
                'true eternal homeland is found.\n'
                '\n'
                'Valuing and protecting religious and moral values, it will show '
                'that it believes that an earthly homeland is a true mother only '
                'when it folds our hands for us and teaches us to \u2018render to '
                'God the things that are God\u2019s\u2019, and that it is a true '
                'guardian of our life only when it directs our steps onto the '
                'paths that lead upward and clears away from souls the turmoil of '
                'those whom God has created for himself."\n'
                '\n'
                'Bl. Aloysius, keep Croatia faithful to God.\n'
                '\n'
                'Closing prayer\n'
                '\n'
                'O God, who made blessed Aloysius a faithful shepherd and a brave '
                'witness of the truth, through his intercession grant us '
                'perseverance in faith and love for the Church and for our '
                'people. Through Christ our Lord. Amen.',
          ),
        ),
      ],
    ),
    NovenaData(
      id: 'st_anthony',
      title: L10nText(
        'Devetnica sv. Anti Padovanskom',
        'Novena to St. Anthony of Padua',
      ),
      subtitle: L10nText(
        'svecu svega svijeta, nalazniku izgubljenoga',
        'the saint of the whole world, finder of what is lost',
      ),
      description: L10nText(
        'Prema obliku devetnice kakvu donosi Hrvatska katolička mreža, obično '
            'se moli od 4. do 12. lipnja, uoči blagdana 13. lipnja, ali se može '
            'moliti u svako doba za neku milost ili kao zahvala za već primljene '
            'milosti.',
        'Following the form published by the Croatian Catholic network, it '
            'is usually prayed from 4 to 12 June, before the feast on 13 June, '
            'but may be prayed at any time for some grace or in thanksgiving for '
            'graces already received.',
      ),
      opening: L10nText(
        'O slavni sveče, sveti Antune, ti osobiti zaštitniče kršćanstva, ja, '
            'želeći te iz svega srca hvaliti i isprositi tvoj zagovor od Boga, '
            'kanim uz pomoć Božju na tvoju čast obaviti ovu devetodnevnu '
            'pobožnost, pohađati tvoj oltar i prisustvovati svetoj misi na slavu '
            'Božju i tvoju čast. Odlučujem da ću se za ove pobožnosti ispovjediti '
            'i pričestiti. Samo te molim, sveti Antune, da se udostojiš primiti '
            'ovu moju pobožnost i isprositi mi za dušu i tijelo od dragoga Boga '
            'potrebite milosti.',
        'O glorious St. Anthony, special patron of Christianity, I, wishing '
            'to praise you with all my heart and to obtain your intercession '
            'before God, intend, with God\'s help, to perform this nine-day '
            'devotion in your honour, to visit your altar and to take part in '
            'holy Mass for the glory of God and in your honour. I resolve to go '
            'to confession and to Communion during this devotion. I only ask '
            'you, St. Anthony, to be pleased to accept this devotion of mine and '
            'to obtain for me, for soul and body, the graces I need from our '
            'dear God.',
      ),
      closing: L10nText(
        'LITANIJE SVETOM ANTUNU PADOVANSKOM\n'
            '\n'
            'Gospodine, smiluj se.\n'
            'Kriste, smiluj se.\n'
            'Gospodine, smiluj se.\n'
            'Kriste, čuj nas.\n'
            'Kriste, usliši nas.\n'
            'Oče nebeski, Bože, smiluj nam se.\n'
            'Sine, Otkupitelju svijeta, Bože, smiluj nam se.\n'
            'Duše Sveti, Bože, smiluj nam se.\n'
            'Sveto Trojstvo, jedan Bože, smiluj nam se.\n'
            '\n'
            'Sveta Marijo, moli za nas.\n'
            'Sveti Antune Padovanski, moli za nas.\n'
            'Sveti Antune, slavo Franjevačkoga reda, moli za nas.\n'
            'Sveti Antune, mučeniče po želji, moli za nas.\n'
            'Sveti Antune, ljiljane čistoće, moli za nas.\n'
            'Sveti Antune, uzore poslušnosti, moli za nas.\n'
            'Sveti Antune, ljubitelju siromaštva, moli za nas.\n'
            'Sveti Antune, uzore poniznosti, moli za nas.\n'
            'Sveti Antune, naučitelju Crkve, moli za nas.\n'
            'Sveti Antune, neumorni propovjedniče Evanđelja, moli za nas.\n'
            'Sveti Antune, čekiću heretika, moli za nas.\n'
            'Sveti Antune, škrinjo Zavjeta, moli za nas.\n'
            'Sveti Antune, svjetlo Italije i Portugala, moli za nas.\n'
            'Sveti Antune, koji si u naručju držao Dijete Isusa, moli za nas.\n'
            'Sveti Antune, koji si propovijedao ribama, moli za nas.\n'
            'Sveti Antune, koji si mazgi dao da se pokloni Presvetom Sakramentu, moli za nas.\n'
            'Sveti Antune, utješitelju nevoljnih, moli za nas.\n'
            'Sveti Antune, pomoći siromašnih, moli za nas.\n'
            'Sveti Antune, vodiču izgubljenih, moli za nas.\n'
            'Sveti Antune, koji nalaziš izgubljeno, moli za nas.\n'
            'Sveti Antune, osloboditelju zarobljenika, moli za nas.\n'
            'Sveti Antune, zdravlje bolesnih, moli za nas.\n'
            'Sveti Antune, odvjetniče onih koji traže bračnoga druga, moli za nas.\n'
            'Sveti Antune, tvorče čudesa, moli za nas.\n'
            'Sveti Antune, strahu demona, moli za nas.\n'
            '\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, oprosti nam, Gospodine.\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, usliši nas, Gospodine.\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, smiluj nam se.\n'
            '\n'
            'Moli za nas, sveti Antune.\n'
            'Da dostojni postanemo obećanja Kristovih.\n'
            '\n'
            'ZAKLJUČNA MOLITVA\n'
            '\n'
            'Milostivo primi, o Bože, moju prošnju i okruni moje smjerno '
            'pouzdanje koje stavljam u zasluge Isusove i zagovor svetog Antuna; '
            'utješi moje ražalošćeno srce i milošću mi svojom pomozi u ovoj '
            'nevolji. Pokaži se na meni pravim pomoćnikom i spasiteljem, kao što '
            'te veličaju i slave bezbrojni koje si tako milostivo uslišao i iz '
            'njihove ih nevolje oslobodio.\n'
            '\n'
            'I tebe, veliki prijatelju Božji, sveti Antune, ponovno molimo za '
            'tvoje vanredne milosti kojima si na zemlji svijetlio i kojima si '
            'nedokučivo blaženstvo na nebu postigao, te za onu svetu ljubav '
            'kojom si pobožno svoje srce često Bogu i Spasitelju predavao, da me '
            'svojim zagovorom u mojoj nevolji podupreš svojom moću koju ti je '
            'Bog dao, te mi od njega potrebitu milost isprosiš. Amen.\n'
            '\n'
            'Pomolimo se. Svemogući, vječni Bože, koji si svetoga Antuna '
            'odlikovao obilatim milostima i sjajnim čudesima: udijeli nam milost '
            'da sve što god od tebe po njegovim zaslugama ištemo, po njegovu '
            'moćnom zagovoru zastalno primimo. Po Kristu Gospodinu našemu. Amen.',
        'LITANY OF SAINT ANTHONY OF PADUA\n'
            '\n'
            'Lord, have mercy.\n'
            'Christ, have mercy.\n'
            'Lord, have mercy.\n'
            'Christ, hear us.\n'
            'Christ, graciously hear us.\n'
            'God the Father of heaven, have mercy on us.\n'
            'God the Son, Redeemer of the world, have mercy on us.\n'
            'God the Holy Spirit, have mercy on us.\n'
            'Holy Trinity, one God, have mercy on us.\n'
            '\n'
            'Holy Mary, pray for us.\n'
            'Saint Anthony of Padua, pray for us.\n'
            'Saint Anthony, glory of the Franciscan Order, pray for us.\n'
            'Saint Anthony, martyr in desire, pray for us.\n'
            'Saint Anthony, lily of purity, pray for us.\n'
            'Saint Anthony, model of obedience, pray for us.\n'
            'Saint Anthony, lover of poverty, pray for us.\n'
            'Saint Anthony, example of humility, pray for us.\n'
            'Saint Anthony, Doctor of the Church, pray for us.\n'
            'Saint Anthony, tireless preacher of the Gospel, pray for us.\n'
            'Saint Anthony, hammer of heretics, pray for us.\n'
            'Saint Anthony, ark of the Testament, pray for us.\n'
            'Saint Anthony, light of Italy and Portugal, pray for us.\n'
            'Saint Anthony, who held the Child Jesus in your arms, pray for us.\n'
            'Saint Anthony, who preached to the fishes, pray for us.\n'
            'Saint Anthony, who made the mule adore the Blessed Sacrament, pray for us.\n'
            'Saint Anthony, consoler of the afflicted, pray for us.\n'
            'Saint Anthony, help of the poor, pray for us.\n'
            'Saint Anthony, guide of the lost, pray for us.\n'
            'Saint Anthony, who finds what is lost, pray for us.\n'
            'Saint Anthony, deliverer of captives, pray for us.\n'
            'Saint Anthony, health of the sick, pray for us.\n'
            'Saint Anthony, advocate of those seeking a husband or wife, pray for us.\n'
            'Saint Anthony, worker of miracles, pray for us.\n'
            'Saint Anthony, terror of demons, pray for us.\n'
            '\n'
            'Lamb of God, who takes away the sins of the world, spare us, O Lord.\n'
            'Lamb of God, who takes away the sins of the world, graciously hear us, O Lord.\n'
            'Lamb of God, who takes away the sins of the world, have mercy on us.\n'
            '\n'
            'Pray for us, Saint Anthony.\n'
            'That we may be made worthy of the promises of Christ.\n'
            '\n'
            'CLOSING PRAYER\n'
            '\n'
            'Graciously accept, O God, my petition and crown the humble trust I '
            'place in the merits of Jesus and the intercession of St. Anthony; '
            'console my sorrowful heart and help me by your grace in this need. '
            'Show yourself to me a true helper and saviour, as you are praised '
            'and glorified by the countless ones whom you have so graciously '
            'heard and freed from their distress.\n'
            '\n'
            'And you, great friend of God, St. Anthony, we again beg by your '
            'extraordinary graces with which you shone on earth and by which you '
            'attained inscrutable blessedness in heaven, and by the holy love '
            'with which you so often devoutly gave your heart to God and '
            'Saviour: sustain me by your intercession in my need with the power '
            'God gave you, and obtain for me from him the grace I need. Amen.\n'
            '\n'
            'Let us pray. Almighty, eternal God, who endowed St. Anthony with '
            'abundant graces and shining wonders: grant us the grace that '
            'whatever we ask of you by his merits, we may receive through his '
            'powerful intercession. Through Christ our Lord. Amen.',
      ),
      days: [
        NovenaDayData(
          theme: L10nText(
              'Put straha Gospodnjega', 'The path of the fear of the Lord'),
          body: L10nText(
            'O slavni sv. Antune, ti ljubitelju svih kreposti, čuj poniznu '
                'našu molbu i isprosi nam od Boga milost da postojano hodimo putem '
                'straha Gospodnjega. To te molimo za tvoju naklonost prema '
                'pobožnosti i svetosti kojom si od svoje mladosti blistao.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'O glorious St. Anthony, lover of all virtues, hear our humble '
                'plea and obtain for us from God the grace to walk steadfastly on '
                'the path of the fear of the Lord. We ask this of you by your '
                'devotion to piety and the holiness with which you shone from '
                'your youth.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Mržnja na grijeh, ljubav za krepost',
              'Hatred of sin, love of virtue'),
          body: L10nText(
            'O sveti Antune, ti uzore svetosti, izmoli nam stalnu mržnju na '
                'grijeh i goruću ljubav za krepošću. Molimo te po tvojem čeznuću '
                'za savršenošću kojom si se u redu svetog Franje među braćom '
                'odlikovao.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'O St. Anthony, model of holiness, obtain for us a constant '
                'hatred of sin and a burning love of virtue. We ask this by your '
                'yearning for perfection, with which you stood out among your '
                'brothers in the order of St. Francis.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Svjetlo Crkve', 'Light of the Church'),
          body: L10nText(
            'O veliki Antune, ti svjetlo Crkve, isprosi nam od Boga milost da '
                'svomu bližnjemu svijetlimo dobrim primjerom. To te molimo za '
                'tvoj kreposni život koji si u redu svetog Franje provodio kao '
                'najljepši uzor svima.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'O great Anthony, light of the Church, obtain for us from God the '
                'grace to shine before our neighbour by good example. We ask this '
                'by the virtuous life you led in the order of St. Francis, a most '
                'beautiful model for all.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Ljubav prema Isusu i Mariji', 'Love for Jesus and Mary'),
          body: L10nText(
            'O revni slugo Marijin, revni štovatelju Isusa Krista, sveti '
                'Antune, užeži i u našem srcu ljubav prema Isusu i Mariji. Molimo '
                'te za ono neopisivo veselje koje je osjetila tvoja duša dok je '
                'dijete Isus počivalo na tvojim rukama.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'O zealous servant of Mary, zealous worshipper of Jesus Christ, '
                'St. Anthony, kindle in our hearts too the love of Jesus and '
                'Mary. We ask this by the indescribable joy your soul felt when '
                'the child Jesus rested in your arms.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Vjera neustrašiva', 'Fearless faith'),
          body: L10nText(
            'O sveti Antune, ti si svjetlo nevjernika; isprosi nam od Boga '
                'milost da u svetoj vjeri ne kolebamo, nego da sveto Evanđelje '
                'uvijek neustrašivo branimo i po njegovoj božanskoj nauci živimo. '
                'Molimo te za tvoje propovijedanje i čudo kojim si nevjernike '
                'priveo štovanju Presvetog oltarskog sakramenta.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'O St. Anthony, you are the light of unbelievers; obtain for us '
                'from God the grace not to waver in the holy faith, but always to '
                'defend the holy Gospel fearlessly and to live according to its '
                'divine teaching. We ask this by your preaching and by the wonder '
                'through which you drew unbelievers to adore the Most Holy '
                'Sacrament of the altar.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Otac sirota i nevoljnika', 'Father of orphans and the needy'),
          body: L10nText(
            'O čudotvorni sveti Antune, ti oče sirota i nevoljnika, tebi '
                'izručujemo sve bijede i nevolje, čuvaj nas od pogibli duše i '
                'tijela. To te molimo za moć čudesa kojima te je Gospodin '
                'proslavio. Amen.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'O wonder-working St. Anthony, father of orphans and of the '
                'needy, to you we entrust all our miseries and troubles; keep us '
                'from dangers to soul and body. We ask this by the power of the '
                'wonders with which the Lord glorified you. Amen.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Jakost u napastima', 'Strength in temptation'),
          body: L10nText(
            'O sveti Antune, hrabri pobjedniče svih napasti, izmoli nam '
                'jakost u napastima da tako ne bude za nas izgubljena dragocjena '
                'Krv božanskog Spasitelja. Isprosi nam u času smrti pomoć protiv '
                'svih navala zlobnog duha. Molimo te za onu pobjedu koju si često '
                'puta u životu, a osobito na času smrti, nad neprijateljem '
                'izvojevao.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'O St. Anthony, brave conqueror of every temptation, obtain for '
                'us strength in temptation, so that the precious Blood of the '
                'divine Saviour may not be lost for us. Obtain for us at the hour '
                'of death help against every assault of the evil spirit. We ask '
                'this by the victory you so often won over the enemy in life, and '
                'especially at the hour of death.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Mučenik željom', 'Martyr by desire'),
          body: L10nText(
            'Sveti Antune, mučeniče željom, učini da budemo spremni radije '
                'krv svoju proliti za Isusa koji je radi nas umro nego da '
                'zanemarimo njegovu božansku nauku. Izmoli nam tu milost za onu '
                'vruću težnju koja te dan i noć vukla za mučeničkom smrću.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'St. Anthony, martyr by desire, make us ready to shed our blood '
                'for Jesus, who died for us, rather than to neglect his divine '
                'teaching. Obtain this grace for us by that burning desire which '
                'drew you day and night toward a martyr\'s death.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Svjetlo i dika Padove', 'Light and glory of Padua'),
          body: L10nText(
            'O moćni zagovorniče kod Boga, sveti Antune, ti svjetlo i diko '
                'grada Padove, zauzmi se za nas, pomozi nam u svakoj bijedi i '
                'nevolji. Za to te molimo po onoj velikoj odlici koju ti je Bog '
                'udijelio kao nagradu za tvoje zasluge i izvrsne kreposti. Amen.\n'
                '\n'
                'Sad se izmoli krunica i litanije svetom Antunu.',
            'O mighty advocate before God, St. Anthony, light and glory of '
                'the city of Padua, intercede for us, help us in every misery and '
                'need. We ask this by the great honour God gave you as a reward '
                'for your merits and excellent virtues. Amen.\n'
                '\n'
                'The chaplet and litany of St. Anthony are now prayed.',
          ),
        ),
      ],
    ),
    NovenaData(
      id: 'st_jude',
      title: L10nText(
        'Devetnica sv. Judi Tadeju',
        'Novena to St. Jude Thaddeus',
      ),
      subtitle: L10nText(
        'velikom pomoćniku u beznadnim slučajevima',
        'the great helper in hopeless cases',
      ),
      description: L10nText(
        'Prema obliku devetnice kakvu donosi Bitno.net, moli se obično od 19. '
            'do 27. listopada uoči blagdana sv. Simuna i Jude Tadeja. Zaziva se u '
            'beznadnim i bezizglednim slučajevima, a svaki dan sadrži vlastitu '
            'molitvu uz zajednički uvod i zaključni zaziv.',
        'Following the form published by Bitno.net, it is usually prayed '
            'from 19 to 27 October before the feast of Sts. Simon and Jude. It is '
            'invoked in hopeless and desperate cases; each day has its own prayer '
            'within a common opening and closing invocation.',
      ),
      opening: L10nText(
        'Uvodna molitva\n'
            '\n'
            'O sveti Juda Tadeju, slavni apostole, vjerni slugo i rođače '
            'Gospodina našega Isusa Krista, Crkva te časti i zaziva kao velikog '
            'pomoćnika i zaštitnika u beznadnim i bezizglednim slučajevima. Moli '
            'za mene jer sam u nevolji. Primijeni, molim te, tu osobitu moć danu '
            'od Boga da doneseš vidljivu i brzu pomoć kad za nju gotovo više nema '
            'nade. Budi mi na pomoći sada u ovoj velikoj nevolji da dobijem '
            'utjehu i pomoć od Boga u svim svojim potrebama. O sveti Judo, '
            'apostole, mučeniče i rođače Gospodina našega Isusa Krista, Marije i '
            'Josipa, zauzmi se za mene kod Boga i daj da s tobom i svim svetima '
            'uzmognem jednom u vječnosti blagoslivljati, slaviti i hvaliti Boga. '
            'Amen.\n'
            '\n'
            'Isuse Kriste, darovatelju svih milosti, zahvaljujem ti za sve '
            'milosti koje udjeljuješ zagovorom svetog Jude Tadeja.',
        'Opening prayer\n'
            '\n'
            'O St. Jude Thaddeus, glorious apostle, faithful servant and, by '
            'tradition, kinsman of our Lord Jesus Christ, the Church honours you '
            'and invokes you as a great helper and patron in hopeless and '
            'desperate cases. Pray for me, for I am in distress. Accept, I beg '
            'you, that special power given you by God to bring visible and swift '
            'help when there is almost no hope left. Be my help now in this great '
            'need, that I may receive consolation and help from God in all my '
            'necessities. O St. Jude, apostle, martyr and kinsman of our Lord '
            'Jesus Christ, of Mary and of Joseph, intercede for me before God, '
            'and grant that with you and all the saints I may one day in eternity '
            'bless, glorify and praise God. Amen.\n'
            '\n'
            'Jesus Christ, giver of all graces, I thank you for all the graces '
            'you bestow through the intercession of St. Jude Thaddeus.',
      ),
      closing: L10nText(
        'O sveti Juda Tadeju, moli za nas!\n'
            'Moj Isuse, po zagovoru i zaslugama svetog Jude Tadeja, usliši nas!\n'
            '\n'
            'LITANIJE SVETOM JUDI TADEJU\n'
            '\n'
            'Gospodine, smiluj se.\n'
            'Kriste, smiluj se.\n'
            'Gospodine, smiluj se.\n'
            'Kriste, čuj nas.\n'
            'Kriste, usliši nas.\n'
            'Oče nebeski, Bože, smiluj nam se.\n'
            'Sine, Otkupitelju svijeta, Bože, smiluj nam se.\n'
            'Duše Sveti, Bože, smiluj nam se.\n'
            'Sveto Trojstvo, jedan Bože, smiluj nam se.\n'
            '\n'
            'Sveta Marijo, Majko Božja, moli za nas.\n'
            'Sveta Marijo, Majko Crkve, moli za nas.\n'
            'Sveta Marijo, Kraljice apostola, moli za nas.\n'
            '\n'
            'Sveti Juda, apostole Kristov, moli za nas.\n'
            'Sveti Juda, nazvani Tadeju, moli za nas.\n'
            'Sveti Juda, među braćom Gospodnjom, moli za nas.\n'
            'Sveti Juda, rođače Gospodnji, moli za nas.\n'
            'Sveti Juda, srodniče Marijin, moli za nas.\n'
            'Sveti Juda, brate Jakova Mlađega, moli za nas.\n'
            'Sveti Juda, nekadašnji zelot koji je postao učenik, moli za nas.\n'
            'Sveti Juda, duhovni baštinče Makabejaca, moli za nas.\n'
            'Sveti Juda, jedan od Dvanaestorice, moli za nas.\n'
            'Sveti Juda, koga je ponizni Učitelj počastio pranjem nogu, moli za nas.\n'
            'Sveti Juda, koji si na Posljednjoj večeri iz ruku samoga Krista primio Gospodina euharistijskoga, moli za nas.\n'
            'Sveti Juda, sveti nemogućih slučajeva, moli za nas.\n'
            'Sveti Juda, pomoćniče u teškim slučajevima, moli za nas.\n'
            'Sveti Juda, u koga se mnogi uzdaju, moli za nas.\n'
            'Sveti Juda, otkupitelju imena Judina, moli za nas.\n'
            'Sveti Juda, u koga se možemo pouzdati, moli za nas.\n'
            'Sveti Juda, poslani od Krista na djela ozdravljenja, moli za nas.\n'
            'Sveti Juda, poslani bez srebra, štapa i sandala, moli za nas.\n'
            'Sveti Juda, poslani kao ovca među vukove, moli za nas.\n'
            'Sveti Juda, poslani naviještati kraljevstvo Božje, moli za nas.\n'
            'Sveti Juda, komu je u kušnji obećan Duh Sveti, moli za nas.\n'
            'Sveti Juda, ispunjeni Duhom Svetim na Pedesetnicu, moli za nas.\n'
            'Sveti Juda, svjedoče Kristova uskrsnuća i uzašašća, moli za nas.\n'
            'Sveti Juda, tvorče čudesa, moli za nas.\n'
            'Sveti Juda, kojemu se pripisuje poslanica tvojega imena, moli za nas.\n'
            'Sveti Juda, vjeruje se da si propovijedao u Mezopotamiji, moli za nas.\n'
            'Sveti Juda, vjeruje se da si sa svetim Šimunom bio mučen u Perziji, moli za nas.\n'
            'Sveti Juda, sveti za naše potrebe, moli za nas.\n'
            'Sveti Juda, sveti za naša vremena, moli za nas.\n'
            'Sveti Juda, prikazani s plamenom gorućim, moli za nas.\n'
            'Sveti Juda, zaštitniče mnogih svetišta u tvoju čast, moli za nas.\n'
            'Sveti Juda, ljubljeni zagovornice devetnica, moli za nas.\n'
            'Sveti Juda, nadahnitelju pouzdanja, moli za nas.\n'
            'Sveti Juda, pomoćniče ustrajnih, moli za nas.\n'
            '\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, oprosti nam, Gospodine.\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, usliši nas, Gospodine.\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, smiluj nam se.\n'
            '\n'
            'Kriste, čuj nas.\n'
            'Kriste, usliši nas.\n'
            '\n'
            'Moli za nas, sveti Juda Tadeju, apostole Kristov.\n'
            'Da dostojni postanemo obećanja Kristovih.\n'
            '\n'
            'Pomolimo se. Bože, koji si nam preko apostola dao da upoznamo '
            'otajstvo spasenja, dopusti svojoj Crkvi da neprestano raste u broju '
            'svoje djece. Učvrsti nas u vjeri da prianjamo uz Isusa, tvoga Sina, '
            'istim iskrenim oduševljenjem poput apostola Jude Tadeja, te daj da '
            'se Crkva objavljuje svijetu kao otajstvo spasenja. Amen.',
        'O St. Jude Thaddeus, pray for us!\n'
            'My Jesus, through the intercession and merits of St. Jude Thaddeus, '
            'hear us!\n'
            '\n'
            'LITANY OF SAINT JUDE THADDEUS\n'
            '\n'
            'Lord, have mercy.\n'
            'Christ, have mercy.\n'
            'Lord, have mercy.\n'
            'Christ, hear us.\n'
            'Christ, graciously hear us.\n'
            'God the Father of heaven, have mercy on us.\n'
            'God the Son, Redeemer of the world, have mercy on us.\n'
            'God the Holy Spirit, have mercy on us.\n'
            'Holy Trinity, one God, have mercy on us.\n'
            '\n'
            'Holy Mary, Mother of God, pray for us.\n'
            'Holy Mary, Mother of the Church, pray for us.\n'
            'Holy Mary, Queen of the Apostles, pray for us.\n'
            '\n'
            'Saint Jude, Apostle of Christ, pray for us.\n'
            'Saint Jude, surnamed Thaddeus, pray for us.\n'
            'Saint Jude, among the brethren of the Lord, pray for us.\n'
            'Saint Jude, cousin of the Lord, pray for us.\n'
            'Saint Jude, relative of Mary, pray for us.\n'
            'Saint Jude, brother of Saint James the Less, pray for us.\n'
            'Saint Jude, Zealot turned Disciple, pray for us.\n'
            'Saint Jude, spiritual heir of the Maccabees, pray for us.\n'
            'Saint Jude, one of the Twelve, pray for us.\n'
            'Saint Jude, honoured by your humble Master washing your feet, pray for us.\n'
            'Saint Jude, who received your Eucharistic Lord from His own hands at the Last Supper, pray for us.\n'
            'Saint Jude, saint of the impossible, pray for us.\n'
            'Saint Jude, helper in difficult cases, pray for us.\n'
            'Saint Jude, in whom so many have confidence, pray for us.\n'
            'Saint Jude, redeemer of the name of Judas, pray for us.\n'
            'Saint Jude, one in whom we can trust, pray for us.\n'
            'Saint Jude, sent by Christ on missions of healing, pray for us.\n'
            'Saint Jude, sent without silver, staff or sandals, pray for us.\n'
            'Saint Jude, sent as a sheep among wolves, pray for us.\n'
            'Saint Jude, sent to announce the reign of God, pray for us.\n'
            'Saint Jude, promised the Holy Spirit under trial, pray for us.\n'
            'Saint Jude, filled with the Holy Spirit on Pentecost, pray for us.\n'
            'Saint Jude, witness to the Resurrection of Christ and His Ascension, pray for us.\n'
            'Saint Jude, miracle worker, pray for us.\n'
            'Saint Jude, to whom the epistle by that name is attributed, pray for us.\n'
            'Saint Jude, believed to have preached in Mesopotamia, pray for us.\n'
            'Saint Jude, believed to have been martyred with Saint Simon in Persia, pray for us.\n'
            'Saint Jude, saint for our needs, pray for us.\n'
            'Saint Jude, saint for our times, pray for us.\n'
            'Saint Jude, pictured with a burning flame, pray for us.\n'
            'Saint Jude, patron of many shrines in your honour, pray for us.\n'
            'Saint Jude, beloved intercessor at novenas, pray for us.\n'
            'Saint Jude, inspirer of confidence, pray for us.\n'
            'Saint Jude, helper of the persistent, pray for us.\n'
            '\n'
            'Lamb of God, who takes away the sins of the world, spare us, O Lord.\n'
            'Lamb of God, who takes away the sins of the world, graciously hear us, O Lord.\n'
            'Lamb of God, who takes away the sins of the world, have mercy on us.\n'
            '\n'
            'Christ, hear us.\n'
            'Christ, graciously hear us.\n'
            '\n'
            'Pray for us, St. Jude Thaddeus, Apostle of Christ.\n'
            'That we may be made worthy of the promises of Christ.\n'
            '\n'
            'Let us pray. O God, who through the apostles made known to us the '
            'mystery of salvation, grant your Church to grow continually in the '
            'number of her children. Strengthen us in faith that we may cling to '
            'Jesus, your Son, with the same sincere zeal as the apostle Jude '
            'Thaddeus, and grant that the Church may show herself to the world '
            'as the mystery of salvation. Amen.',
      ),
      days: [
        NovenaDayData(
          theme: L10nText(
              'Služiti Kristu, a ne sebi', 'To serve Christ, not myself'),
          body: L10nText(
            'O blagoslovljeni apostole sveti Juda Tadeju, ti se nazivaš slugom '
                'Isusa Krista, i ja od sada ne želim služiti više sebi, već '
                'Gospodinu Isusu Kristu. Ti si gorljivo širio Radosnu vijest među '
                'poganima u mnogim zemljama i izveo brojna čudesa u beznadnim '
                'slučajevima. Molim te, zauzmi se kod Boga za mene u ovoj potrebi '
                '(izreći nakanu). Vjerujem da ćeš me uslišiti na osobit način. Čuj '
                'moje molbe i priteci mi u pomoć. Pomozi mi da budem hrabar i '
                'ustrajan u vršenju volje Božje. Amen.',
            'O blessed apostle St. Jude Thaddeus, you call yourself a servant '
                'of Jesus Christ, and from now on I no longer wish to serve '
                'myself but the Lord Jesus Christ. You zealously spread the Good '
                'News among the pagans in many lands and worked numerous wonders '
                'in hopeless cases. I beg you, intercede with God for me in this '
                'need (state your intention). I believe that you will hear me in '
                'a special way. Hear my prayers and come to my aid. Help me to be '
                'brave and persevering in doing the will of God. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Otvoreno srce', 'An open heart'),
          body: L10nText(
            'O blagoslovljeni sveti Juda Tadeju, pomozi mi da služim Isusu '
                'Kristu, koji je svake hvale, slave i časti dostojan. Daj da '
                'otvorim svoje srce i dušu kako bi Bog uvijek uslišio moje '
                'molitve, osobito ove molbe koje povjeravam tvojem moćnom '
                'zagovoru. Prosvijetli me da spoznam što je najbolje za mene, sada '
                'i u vječnosti, zahvaljujući Bogu za sve blagoslove koje mi je '
                'udijelio. Amen.',
            'O blessed St. Jude Thaddeus, help me to serve Jesus Christ, who '
                'is worthy of all praise, glory and honour. Grant that I may open '
                'my heart and soul so that God may always hear my prayers, '
                'especially these petitions which I entrust to your powerful '
                'intercession. Enlighten me to know what is best for me, now and '
                'in eternity, thanking God for all the blessings he has given me. '
                'Amen.',
          ),
        ),
        NovenaDayData(
          theme:
              L10nText('Božja nakana u kušnjama', 'God\'s purpose in trials'),
          body: L10nText(
            'O sveti Juda Tadeju, apostole Isusa Krista, ti koji si vjerno i '
                'neumorno širio Radosnu vijest, molim te, sjeti se mojih potreba i '
                'priteci mi u pomoć. Neka Svevišnji i milosrdni Gospodin usliši '
                'tvoje smjerne molbe i udijeli mi pomoć. Pomozi mi da uvijek '
                'gorljivo i predano molim prihvaćajući volju Božju. Daj da uvijek '
                'vidim Božju nakanu u svim kušnjama znajući da će Bog uslišiti '
                'svaku iskrenu molitvu. Amen.',
            'O St. Jude Thaddeus, apostle of Jesus Christ, you who faithfully '
                'and untiringly spread the Good News, remember my needs and come '
                'to my aid. May the Most High and merciful Lord hear your humble '
                'prayers and grant me help. Help me always to pray with zeal and '
                'devotion, accepting the will of God. Grant that I may always see '
                'God\'s purpose in every trial, knowing that God will hear every '
                'sincere prayer. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Hrabrost u svijetu kušnji', 'Courage in a world of trial'),
          body: L10nText(
            'O blagoslovljeni sveti Juda Tadeju, tebe je Isus izabrao da '
                'donosiš ljudima Radosnu vijest. U ovome svijetu, punom kušnji, '
                'teškoća i napasti, čuj moje molitve upućene tebi za zagovor. '
                'Moli za mene u Kraljevstvu nebeskom da Svevišnji i milosrdni Bog '
                'moje molbe usliši onako kako je volja njegova, dajući mi milost '
                'da prepoznam njegovu nakanu u svim stvarima. Amen.',
            'O blessed St. Jude Thaddeus, Jesus chose you to bring people the '
                'Good News. In this world, full of trials, hardships and '
                'temptation, hear my prayers addressed to you for intercession. '
                'Pray for me in the heavenly Kingdom that the Most High and '
                'merciful God may hear my petitions according to his will, giving '
                'me the grace to recognize his purpose in all things. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Nezaboravljena milost', 'Grace not forgotten'),
          body: L10nText(
            'O blagoslovljeni sveti Juda Tadeju, apostole Isusa Krista, ti si '
                'nam svojim primjerom pokazao kako voditi revan i predan život. '
                'Danas te ponizno molim, čuj moje molitve i usliši me. Daj da, '
                'moleći za sadašnje i buduće milosti, ne zaboravim ranije '
                'udijeljene, već da uzvratim Bogu zahvalom za sve milosti i '
                'uslišane molitve. Ponizno se predajem svetoj Božjoj volji znajući '
                'da jedini On zna što je najbolje za mene, i da će moje molbe '
                'uslišiti na za mene najbolji način. Amen.',
            'O blessed St. Jude Thaddeus, apostle of Jesus Christ, by your '
                'example you showed us how to lead a zealous and dedicated life. '
                'Today I humbly ask you: hear my prayers and answer me. Grant '
                'that, while asking for present and future graces, I may not '
                'forget those already given, but may return thanks to God for all '
                'graces and answered prayers. I humbly surrender myself to God\'s '
                'holy will, knowing that he alone knows what is best for me and '
                'that he will answer my petitions in the best way for me. Amen.',
          ),
        ),
        NovenaDayData(
          theme:
              L10nText('Samo ono što je Bogu drago', 'Only what pleases God'),
          body: L10nText(
            'Sveti Juda Tadeju, apostole Kristov i veliki pomoćniče u '
                'beznadnim slučajevima, čuj moje molitve i molbe i priteci mi u '
                'pomoć. Daj da uvijek tražim samo ono što je Bogu drago i što je '
                'najbolje za moje spasenje. Moje molbe i potrebe ponesi pred '
                'Božansko prijestolje. Evo, k tebi dolazim moleći te da se '
                'zauzmeš za mene ako je to na dobro duše moje. Predajem se svetoj '
                'volji Božjoj u svemu, znajući da će On uslišiti svaku iskrenu '
                'molitvu onako kako možda i ne očekujem. Amen.',
            'St. Jude Thaddeus, apostle of Christ and great helper in '
                'hopeless cases, hear my prayers and petitions and come to my aid. '
                'Grant that I may always seek only what pleases God and what is '
                'best for my salvation. Carry my petitions and needs before the '
                'divine throne. Here I come to you, asking you to intercede for '
                'me if it is for the good of my soul. I surrender to God\'s holy '
                'will in all things, knowing that he will answer every sincere '
                'prayer in ways I may not expect. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Vijenac vječne slave', 'The crown of eternal glory'),
          body: L10nText(
            'O sveti apostole Juda Tadeju, za čiji moćni zagovor danas molim, '
                'tebe je Gospodin i Spasitelj Isus Krist izabrao da budeš jedan '
                'od dvanaest apostola. Zbog toga i zbog mučeništva koje si '
                'pretrpio, Bog ti je dao vijenac vječne slave. Stoga te molim, '
                'priteci mi s neba u pomoć svojim moćnim zagovorom. Ponizno se '
                'predajem volji Božjoj znajući da nijedna iskrena molitva neće '
                'ostati neuslišana. Pomozi mi da vidim Božju dobrotu i milosrdnu '
                'nakanu u svim kušnjama. Amen.',
            'O St. Jude Thaddeus, whose powerful intercession I beg today, '
                'the Lord and Saviour Jesus Christ chose you to be one of the '
                'twelve apostles. For this, and for the martyrdom you endured, '
                'God has given you the crown of eternal glory. Therefore I beg '
                'you: come to my help from heaven with your powerful '
                'intercession. I humbly surrender to the will of God, knowing '
                'that no sincere prayer will remain unanswered. Help me to see '
                'God\'s goodness and merciful purpose in every trial. Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Rast vjere, ufanja i ljubavi', 'Growth in faith, hope and love'),
          body: L10nText(
            'O sveti Juda Tadeju, daj da poučen tvojim primjerom uvijek '
                'slijedim Gospodina Isusa i živim po njegovoj volji. Pomozi mi da '
                'uvijek djelujem u skladu s voljom Božjom i vazda ostanem mio '
                'njegovu pogledu. Osobito te molim da se zauzmeš kod Boga i '
                'izmoliš što je potrebno za moje spasenje i vremenito dobro. Molim '
                'te, ne zaboravi moje prošnje. Već osam dana te zazivam, usliši '
                'moje molitve kako bi se moja vjera umnožila, moje ufanje ojačalo, '
                'a moja ljubav rasplamsala. Vjerujem da će Bog uslišiti moje '
                'molitve na za mene najbolji način. Amen.',
            'O St. Jude Thaddeus, grant that, taught by your example, I may '
                'always follow the Lord Jesus and live according to his will. '
                'Help me always to act in accord with God\'s will and to remain '
                'pleasing in his sight. Above all I ask you to intercede with God '
                'and obtain what is needed for my salvation and temporal good. I '
                'beg you, do not forget my petitions. For eight days now I have '
                'been calling upon you; hear my prayers, that my faith may '
                'increase, my hope grow strong and my love be enkindled. I '
                'believe that God will answer my prayers in the best way for me. '
                'Amen.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Da ne izgubim dušu', 'That I may not lose my soul'),
          body: L10nText(
            'O sveti Juda Tadeju, pomozi mi da tako živim kako bih umilio '
                'Bogu. U životu nailazim na mnoge nevolje i potrebe. Danas ti se '
                'već deveti dan obraćam moleći da se zauzmeš za mene i izmoliš mi '
                'milosti koje od Boga molim. Pomozi mi da ne žudim za prolaznim '
                'dobrima, već za onima što će biti na spasenje duše moje, znajući '
                'da mi neće koristiti ništa ako dobijem cijeli svijet, a dušu '
                'izgubim.\n'
                '\n'
                'Stoga, pomozi mi da se priklonim volji Božjoj gledajući Božju '
                'dobrotu i milosrdnu nakanu u svim kušnjama. Ne daj da moja '
                'molitva ostane neuslišana! Ja ću zato rado posvuda širiti Božju '
                'slavu i tvoje štovanje i propovijedati o tvojoj spremnosti za '
                'pomoć. Amen.',
            'O St. Jude Thaddeus, help me to live in a way that pleases God. '
                'In life I meet many troubles and needs. Today, on the ninth day, '
                'I turn to you, asking you to intercede for me and obtain for me '
                'the graces I ask of God. Help me not to long for passing goods '
                'but for those that will lead to the salvation of my soul, '
                'knowing that gaining the whole world would profit me nothing if '
                'I lose my soul.\n'
                '\n'
                'Therefore help me to bend to God\'s will, seeing God\'s goodness '
                'and merciful purpose in every trial. Do not let my prayer remain '
                'unanswered! For my part I will gladly spread God\'s glory and '
                'your veneration everywhere and speak of your readiness to help. '
                'Amen.',
          ),
        ),
      ],
    ),
    NovenaData(
      id: 'st_rita',
      title: L10nText(
        'Devetnica svetoj Riti',
        'Novena to St. Rita of Cascia',
      ),
      subtitle: L10nText(
        'zaštitnici bespomoćnih i beznadnih slučajeva',
        'patroness of the helpless and of hopeless cases',
      ),
      description: L10nText(
        'Prema obliku devetnice kakvu donosi Hrvatska katolička mreža. Sveta '
            'Rita iz Cascie, augustinka i mističarka, zaziva se kod nemogućih i '
            'beznadnih situacija, u bolesničkim i obiteljskim nevoljama i u '
            'bračnim poteškoćama. Njezin spomendan slavi se 22. svibnja.',
        'Following the form published by the Croatian Catholic network. St. '
            'Rita of Cascia, an Augustinian nun and mystic, is invoked in '
            'impossible and hopeless situations, in illness and family troubles, '
            'and in marital difficulties. Her feast is kept on 22 May.',
      ),
      opening: L10nText(
        'MOLITVA SVETOJ RITI\n'
            '\n'
            'Sveta zaštitnice nevoljnika, sveta Rito, čije molbe Nebeski Otac ne '
            'odbija, koja si zbog obilja u postizanju milosti nazvana '
            '\u201EZagovornicom bespomoćnih\u201C, pa čak i nemogućega, sveta '
            'Rito, tako ponizna, tako čista, tako ojađena, tako strpljiva, s '
            'tako samilosnom ljubavi za Raspetog Isusa, jer si od Njega isprosila '
            'sve što si tražila, te se zbog toga svi s povjerenjem uzdaju u tebe '
            'u nadi utjehe ili izbavljenja; budi milostiva svojim moliteljima i '
            'založi se svojim utjecajem kod Boga poradi njih; udijeli obilno '
            'milosti sada, kao što si ih udijelila u tolikim čudesnim slučajevima '
            'na veliku slavu Božju, za širenje tvog štovanja i utjehu onima koji '
            'vjeruju u te. Obećajemo, ako naše molbe budu uslišane, da ćemo te '
            'slaviti objavljujući tvoje milosti, blagoslivljati te i pjevati '
            'vazda hvale tebi u čast.\n'
            '\n'
            'Uzdajući se u tvoje zasluge i utjecaj kod Presvetog Srca Isusovog, '
            'molimo te… (ovdje navedi svoju prošnju)\n'
            '\n'
            'LITANIJE SVETE RITE\n'
            '\n'
            'Na svaki zaziv odgovara se: \u201EMoli za me (nas)\u201C.\n'
            'Osobitim zaslugama tvoga djetinjstva \u2013 moli za me.\n'
            'Savršenim jedinstvom s voljom Božjom \u2013 moli za me.\n'
            'Uzvišenim trpljenjem za vrijeme bračnog života \u2013 moli za me.\n'
            'Utjehom koju si doživjela obraćenjem supruga \u2013 moli za me.\n'
            'Bolju koja ti je ispunila srce zbog umorenog supruga \u2013 moli za '
            'me.\n'
            'Žrtvovanjem tvoje djece radije nego da teško uvrijede Boga \u2013 '
            'moli za me.\n'
            'Čudesnim ulaskom u samostan \u2013 moli za me.\n'
            'Strogom pokorom i svakodnevnim trapljenjem \u2013 moli za me.\n'
            'Trpljenjem zbog rane od trna koju si primila od Raspetog Spasitelja '
            '\u2013 moli za me.\n'
            'Božanskom ljubavlju koja ti je obuzela srce \u2013 moli za me.\n'
            'Onom znamenitom pobožnošću svetom Sakramentu, u kojem si živjela '
            'četiri godine \u2013 moli za me.\n'
            'Srećom kojom si se odvojila od kušnji da bi se pridružila Nebeskom '
            'Zaručniku \u2013 moli za me.\n'
            'Savršenim uzorom kojeg si dala ljudima u svim životnim prilikama '
            '\u2013 moli za me.\n'
            '\n'
            'Moli za nas, sveta Rito, da dostojni postanemo obećanja Kristovih.',
        'PRAYER TO ST. RITA\n'
            '\n'
            'Holy patroness of those in need, St. Rita, whose prayers the '
            'heavenly Father never refuses, who are called \u2018Advocate of the '
            'helpless\u2019 and even of the impossible for the abundance of '
            'graces obtained, St. Rita, so humble, so pure, so afflicted, so '
            'patient, with such a compassionate love for the crucified Jesus, '
            'since you obtained from him all that you asked, and therefore all '
            'trust in you with confidence in the hope of consolation or '
            'deliverance: be merciful to those who pray to you and plead your '
            'influence with God on their behalf; bestow graces abundantly now, as '
            'you have bestowed them in so many wonderful cases, to the great '
            'glory of God, for the spread of your devotion and the comfort of '
            'those who believe in you. We promise, if our prayers are heard, to '
            'praise you by making known your graces, to bless you and always to '
            'sing your praises.\n'
            '\n'
            'Trusting in your merits and your influence with the Most Sacred '
            'Heart of Jesus, we ask you… (state your petition here)\n'
            '\n'
            'LITANY OF ST. RITA\n'
            '\n'
            'To each invocation respond: \u201CPray for me (us).\u201D\n'
            'By the special merits of your childhood \u2013 pray for me.\n'
            'By your perfect union with the will of God \u2013 pray for me.\n'
            'By your sublime suffering during your married life \u2013 pray for '
            'me.\n'
            'By the consolation you felt at the conversion of your husband \u2013 '
            'pray for me.\n'
            'By the grief that filled your heart at your husband\'s murder \u2013 '
            'pray for me.\n'
            'By the sacrifice of your children rather than that they offend God '
            'gravely \u2013 pray for me.\n'
            'By your wondrous entry into the convent \u2013 pray for me.\n'
            'By your severe penance and daily mortification \u2013 pray for me.\n'
            'By the suffering of the thorn wound you received from the crucified '
            'Saviour \u2013 pray for me.\n'
            'By the divine love that possessed your heart \u2013 pray for me.\n'
            'By that remarkable devotion to the Blessed Sacrament, before which '
            'you lived for four years \u2013 pray for me.\n'
            'By the joy with which you withdrew from the world to be joined to '
            'your heavenly Spouse \u2013 pray for me.\n'
            'By the perfect example you gave to people in every circumstance of '
            'life \u2013 pray for me.\n'
            '\n'
            'Pray for us, St. Rita, that we may be made worthy of the promises of '
            'Christ.',
      ),
      closing: L10nText(
        'Oče naš… Zdravo Marijo… Slava Ocu…\n'
            '\n'
            'Slijedi Molitva sv. Riti i litanije od prvoga dana devetnice.',
        'Our Father… Hail Mary… Glory be…\n'
            '\n'
            'The prayer and litanies of St. Rita from the first day follow.',
      ),
      days: [
        NovenaDayData(
          theme: L10nText('Poniznost djeteta', 'The humility of a child'),
          body: L10nText(
            'Svrni pogled na me, sveta Rito, da stojeći ponizno pred tobom '
                'dokažem ti svoje duboko štovanje, da od tebe naučim put '
                'krijeposti, da tvojim zagovorom isprosim od Boga milost koju ću '
                'slijediti do smrti. U sedmoj si godini postala znamenita po '
                'svakoj krjeposti: mudrosti, poniznosti, uzdržljivosti, '
                'pobožnosti, molitvenom duhu, pokori i odbacivanju svijeta i '
                'njegovih ispraznosti.\n'
                '\n'
                'Blažena ti koja si već od djetinjstva dobro znala kako odgovoriti '
                'milosti Božjoj! O, koliko sam bio i još uvijek jesam različit od '
                'tebe! Uvučen u ispraznosti svijeta, nebeske me stvari zamaraju; '
                'moji grijesi rastu iz dana u dan, a misao o pokori plaši me. '
                'Uslišaj me, sveta Rito, koja imaš toliki utjecaj kod Boga, '
                'isprosi za me pokajanje i novi život. Isprosi za me da, ako i '
                'nisam slijedio tvoju nevinost, mogu slijediti tvoju pokoru i '
                'jednog dana primiti dragocjenu nagradu koja je na Nebu '
                'namijenjena nevinima i pokajnicima.',
            'Turn your eyes on me, St. Rita, so that standing humbly before '
                'you I may show you my deep veneration, learn from you the way of '
                'virtue, and through your intercession obtain from God the grace I '
                'will follow unto death. At the age of seven you became renowned '
                'for every virtue: wisdom, humility, temperance, devotion, a '
                'spirit of prayer, penance and the rejection of the world and its '
                'vanities.\n'
                '\n'
                'Blessed are you, who even from childhood knew well how to answer '
                'the grace of God! How different I have been, and still am, from '
                'you! Drawn into the vanities of the world, I find heavenly things '
                'wearisome; my sins grow from day to day, and the thought of '
                'penance frightens me. Hear me, St. Rita, who have such great '
                'influence with God; obtain for me repentance and a new life. '
                'Obtain for me that, though I have not followed your innocence, I '
                'may follow your penance and one day receive the precious reward '
                'reserved in heaven for the innocent and the repentant.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Blagi trpljenju u obitelji', 'Gentle endurance at home'),
          body: L10nText(
            'Bog te izabrao, sveta Rito, za uzor djevicama, suprugama, '
                'udovicama i redovnicama; stoga ti je dozvolio da osjetiš sve te '
                'životne prilike. I kojeg li uzvišenog uzora suprugama, osobito u '
                'godinama kad si bila primorana živjeti sa suprugom čija je narav '
                'bila oprečna tvojoj! Podnosila si poniženja, uvrede, napade, ali '
                'svojom blagošću uspjela si ga svladati i učiniti poniznim i '
                'blagim. Mnoge bi supruge mogle naučiti od tebe umijeće blagog '
                'trpljenja u tišini, a supruzi obuzdavanje i omekšavanje srca '
                'svoje razdražljivosti.\n'
                '\n'
                'Daj da naučimo živjeti s našom rodbinom i bližnjima u skladu sa '
                'svetim zakonima mira i kršćanskog milosrđa. Daj da nestanu zloća '
                'i nesloga koje bjesne u tolikim obiteljima i dovode ih do žalosnih '
                'i nesretnih prilika. Osobito te molim, sveta Rito, isprosi za '
                'mene i za druge od Boga, Onoga koji sva dobra daje, stalnu ljubav '
                'blagog mira i sloge u kraljevstvu vječnoga mira.',
            'God chose you, St. Rita, as a model for virgins, wives, widows '
                'and religious; therefore he let you experience all those states '
                'of life. And what a sublime model for wives, especially in the '
                'years when you had to live with a husband whose nature was '
                'opposite to yours! You bore humiliation, insults and attacks, yet '
                'by your gentleness you overcame him and made him humble and '
                'gentle. Many wives could learn from you the art of gentle '
                'suffering in silence, and husbands the curbing and softening of '
                'an irritable heart.\n'
                '\n'
                'Grant that we may learn to live with our relatives and '
                'neighbours according to the holy laws of peace and Christian '
                'charity. Grant that the malice and discord raging in so many '
                'families, and leading them into sad and unhappy situations, may '
                'cease. Especially I ask you, St. Rita, to obtain for me and for '
                'others from God, the giver of all good, a constant love of '
                'gentle peace and concord in the kingdom of eternal peace.',
          ),
        ),
        NovenaDayData(
          theme:
              L10nText('Oprostiti neprijateljima', 'To forgive one\'s enemies'),
          body: L10nText(
            'Sveta Rito, veliki je bio tvoj jad kad si saznala tu strašnu '
                'vijest da ti je suprug ubijen! Koje si gorke suze lila, osobito '
                'na strašnu pomisao da njegova duša možda nije bila pripravljena '
                'za susret s Vječnim Sucem. Pokorna volji Božjoj, ne mareći za '
                'žalostan položaj u koji si dovedena, stavila si sebe i svoja dva '
                'sina u ruke Isusove. Koliko si mnogo molitvi uputila Njemu za '
                'spasenje te obraćene duše i za oprost njegovim nečovječnim '
                'ubojicama!\n'
                '\n'
                'Čuvši da sinovi kuju osvetu zbog oca, molila si da se njihova '
                'srca obrate ili da radije budu uzeti s ovoga svijeta nego da im '
                'bude dopušteno izvršiti nakanu. U svojoj velikodušnosti nisi '
                'tugovala kad si istovremeno ostala bez oba sina, već si '
                'zahvaljivala Isusu što je milostivo čuo tvoje molitve i uzeo ih '
                'k sebi u njihovoj nevinosti. Kako smo bijedni mi koji ne možemo '
                'oprostiti neznatne uvrede, ni učiniti ikakvu žrtvu na slavu Božju '
                'i spasenje svojih i duša svojih bližnjih! Isprosi nam, Rito, od '
                'Isusa da možemo praštati svojim neprijateljima zbog ljubavi '
                'njegove, da nikad ne pretpostavimo ljubavi njegovoj ljubav prema '
                'sebi i svemu što nam je drago, da budemo dostojni oprosta za '
                'naše grijehe i primimo vječnu nagradu u Raju.',
            'St. Rita, great was your grief when you learned the terrible '
                'news that your husband had been murdered! What bitter tears you '
                'shed, especially at the terrible thought that his soul might not '
                'have been ready to meet the eternal Judge. Submissive to the will '
                'of God, heedless of the sad state into which you were brought, '
                'you placed yourself and your two sons in the hands of Jesus. How '
                'many prayers you sent up to him for the salvation of that soul '
                'and for the pardon of his inhuman murderers!\n'
                '\n'
                'Hearing that your sons were planning vengeance for their father, '
                'you prayed that their hearts might be converted, or that they '
                'might rather be taken from this world than be allowed to carry '
                'out their purpose. In your generosity you did not grieve when '
                'you lost both sons, but thanked Jesus that he had graciously '
                'heard your prayers and taken them to himself in their innocence. '
                'How wretched we are, who cannot forgive slight injuries or make '
                'any sacrifice for God\'s glory and the salvation of our own souls '
                'and those of our neighbour! Obtain for us, Rita, from Jesus, that '
                'we may forgive our enemies for love of him, that we may never '
                'prefer to his love the love of ourselves and of all that is dear '
                'to us, and that we may be worthy of forgiveness and receive the '
                'eternal reward in heaven.',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Ljubav prema Bogu i bližnjemu', 'Love of God and neighbour'),
          body: L10nText(
            'Kako je velika, sveta Rito, bila ljubav tvoja prema Bogu i '
                'bližnjemu! Tko može opisati nebrojene jecaje i vruće suze '
                'samilosti u kojoj si provodila dane i noći promišljajući o muci '
                'tvoje Raspete ljubavi? Tko može razumjeti uzvišenost tvojih '
                'ushićenja i zanosa u Bogu, toliko čestih da su ti pružili '
                'neosjetnu i iznenadnu smrt? Ljubav prema bližnjemu bila je '
                'poznata jadnim i bolesnim sestrama, svima ožalošćenima i '
                'zabludjelima u svim okolnostima, svakome onome koga je tvoja '
                'neizmjerna narav uvela u milost Isusa Krista.\n'
                '\n'
                'Jadni mi čija su srca otvrdnula za duhovne i tjelesne potrebe '
                'naših bližnjih, dopuštamo si da budemo zavedeni slijepom i '
                'grešnom žudnjom. Isprosi za nas, sveta Rito, od svog voljenog '
                'Isusa da omekša naša srca i vodi naše osjećaje najčišćom ljubavi '
                'prema Bogu i prema našemu bližnjemu, tako da slijedeći te budemo '
                'nakon smrti sjedinjeni s Vječnom Ljubavlju koja te čini tako '
                'slavnom i blaženom u Raju.',
            'How great, St. Rita, was your love of God and neighbour! Who can '
                'describe the countless sobs and burning tears of compassion with '
                'which you spent days and nights pondering the Passion of your '
                'crucified Love? Who can understand the height of your raptures '
                'and ecstasies in God, so frequent that they brought you a '
                'sweet and sudden death? Your love of neighbour was known to the '
                'poor and sick sisters, to all the sorrowful and the erring in '
                'every circumstance, to everyone whom your boundless heart led '
                'into the grace of Jesus Christ.\n'
                '\n'
                'Wretched are we, whose hearts have grown hard to the spiritual and '
                'bodily needs of our neighbour, and who let ourselves be led by '
                'blind and sinful desire. Obtain for us, St. Rita, from your '
                'beloved Jesus, that our hearts may be softened and our affections '
                'guided by the purest love of God and of our neighbour, so that '
                'following you we may after death be united with the eternal Love '
                'which makes you so glorious and blessed in heaven.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Odricanje od svijeta', 'Renunciation of the world'),
          body: L10nText(
            'Od djetinjstva su ti, sveta Rito, poznate opasne hridi o koje se '
                'razbija naša ljudska narav: častoljubiva stremljenja, pokvarene '
                'koristi, putena zadovoljstva; a tvoje gnušanje od toga očuvalo te '
                'u nevinosti krštenja. Ti, koju su mrzili, lišena supruga i '
                'sinova, koja nisi osjećala sigurnost na ovom svijetu, preklinjala '
                'si za svoje mjesto u zajednici s Isusom, koji ti ga je dao '
                'velikim čudom, nakon što te zajednica tri puta odbila. Želja ti '
                'je bila nagrađena, i zaželjevši posljednji zbogom svijetu '
                'zauvijek si se povezala s Isusom svečanim zavjetom siromaštva, '
                'čistoće i poslušnosti.\n'
                '\n'
                'Blaženo tvoje umijeće, sveta Rito! Bijednici mi, satrti pod '
                'težinom svojih stremljenja, pod jarmom svojih niskih strasti, koje '
                'nas vode u vječnu propast! Isprosi nam od Isusa da odsada volimo '
                'samo nebeske vrijednosti, da mimo nas prolaze sve slabosti ovoga '
                'svijeta, da čistim srcem i dušom primimo stostruku nagradu '
                'obećanu svima koji preziru lažna i prolazna dobra ovoga svijeta.',
            'From childhood, St. Rita, you knew the dangerous rocks on which '
                'our human nature is broken: ambitious strivings, corrupt '
                'interests, sensual pleasures; and your loathing of them preserved '
                'you in the innocence of baptism. You, hated by others, deprived '
                'of your husband and your sons, who found no security in this '
                'world, pleaded for your place in the community of Jesus, who gave '
                'it to you by a great wonder after the community had refused you '
                'three times. Your desire was granted, and, bidding the world a '
                'final farewell, you bound yourself to Jesus by the solemn vows of '
                'poverty, chastity and obedience.\n'
                '\n'
                'Blessed is your skill, St. Rita! Wretched are we, crushed under '
                'the weight of our strivings and under the yoke of our base '
                'passions which lead us to eternal ruin! Obtain for us from Jesus '
                'that we may from now on love only heavenly values, that all the '
                'weaknesses of this world may pass us by, and that with pure heart '
                'and soul we may receive the hundredfold reward promised to all '
                'who despise the false and passing goods of this world.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Molitva i pokora', 'Prayer and penance'),
          body: L10nText(
            'Ne možemo dovoljno štovati, sveta Rito, molitveni duh i pokoru '
                'koji tvore osobiti znamen tvoje svetosti, kojim je tvoj život '
                'postao stalni ures molitvi, posta, patnji, promišljanja, s '
                'ushićenjima i zanosima s Bogom; tvoja hrana, kruh i voda, '
                'pomiješana s pepelom, tamjanom i suzama; tvoja postelja, gruba '
                'tvrda daska; kratka kosa, stege, opečena ruka pa noga bolna bila '
                'su sredstva kojima si svladavala strasti.\n'
                '\n'
                'Sveta Rito, mi radimo suprotno. Kad smo napadnuti strašnim '
                'žudnjama, umjesto da ih zatomimo, mi ih potičemo, još gore, i '
                'dalje tragajući za onim što će nas odvesti u vječnu propast. '
                'Priznajemo nužnu potrebu pokore i molitve, i usrdno te molimo da '
                'isprosiš za nas od Isusa Krista milost da kroz molitvu i '
                'ustrajnost nikad ne padnemo u grijeh, već da budemo dostojni '
                'dijeliti vječnu radost s tobom.',
            'We can never venerate enough, St. Rita, the spirit of prayer and '
                'penance that form the special mark of your holiness, by which '
                'your life became a constant ornament of prayer, fasting, '
                'suffering and contemplation, with raptures and ecstasies in God: '
                'your food, bread and water mixed with ashes, incense and tears; '
                'your bed a rough hard board; your short hair, your chains, your '
                'burnt hand and aching foot were the means by which you conquered '
                'your passions.\n'
                '\n'
                'St. Rita, we do the opposite. When we are attacked by terrible '
                'desires, instead of restraining them we stir them up, and worse '
                'still go on seeking what will lead us to eternal ruin. We '
                'acknowledge the necessary need of penance and prayer, and '
                'earnestly ask you to obtain for us from Jesus Christ the grace '
                'never to fall into sin, but through prayer and perseverance to be '
                'worthy to share eternal joy with you.',
          ),
        ),
        NovenaDayData(
          theme:
              L10nText('Rana trnove krune', 'The wound of the crown of thorns'),
          body: L10nText(
            'Sveta Rito, nakon propovijedi svetog Jakova, izgarajući u želji da '
                'sudjeluješ u patnjama Kristove Muke, isprosila si od Njega da '
                'usliša tvoju molitvu. Tako si ganuta bila da si na povratku u '
                'svoju ćeliju milostive suze lila zbog samilosti za Raspetog '
                'Krista, koji ti je, da bi utažio tvoj gorući žar, ranio čelo trnom '
                'iz svoje krune, tako jakim bolom da si izgubila svijest.\n'
                '\n'
                'Kakvo neizrecivo ushićenje, kakva radost, sveta Rito, biti tako '
                'nagrađena od Isusa, toliko slična Njemu, postavši odbojna i '
                'neprilična svojim družicama zbog rane i njezina neugodna mirisa! '
                'Još si se petnaest godina radovala tomu, zahvaljujući svom '
                'nebeskom Zaručniku na znamenu milosti. A mi, bijedna stvorenja, '
                'koji umjesto da molimo Boga da nam pošalje patnje, postajemo '
                'žalosni ako smo kažnjeni za svoje grijehe! Sveta Rito, isprosi nam '
                'od Isusa milost da strpljivo podnosimo nevolje i sve privremene '
                'zemaljske bolesti koje nam On pošalje, koje nas izbavljuju od '
                'vječne bolesti, da Ga zauvijek slavimo u Raju.',
            'St. Rita, after the sermon of St. James, burning with desire to '
                'share in the sufferings of Christ\'s Passion, you obtained from '
                'him that he would hear your prayer. You were so moved that on '
                'returning to your cell you shed gracious tears of compassion for '
                'the crucified Christ, who, to satisfy your burning ardour, '
                'wounded your forehead with a thorn from his crown, with such'
                ' violent pain that you lost consciousness.\n'
                '\n'
                'What inexpressible rapture, what joy, St. Rita, to be so rewarded '
                'by Jesus, so like him, becoming repellent and unsightly to your '
                'sisters because of the wound and its unpleasant smell! For '
                'fifteen more years you rejoiced in it, thanking your heavenly '
                'Spouse for so signal a grace. But we, wretched creatures, who '
                'instead of asking God to send us suffering, become sorrowful when '
                'we are punished for our sins! St. Rita, obtain for us from Jesus '
                'the grace to bear patiently the troubles and all the temporary '
                'earthly illnesses he sends us, which deliver us from eternal '
                'illness, so that we may glorify him for ever in heaven.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Predanost i strpljivost', 'Surrender and patience'),
          body: L10nText(
            'Da bi dao veći sjaj tvojoj svetosti, sveta Rito, voljeni Isus je '
                'tvojoj bolnoj rani dodao bolest koja te kroz četiri godine držala '
                'prikovanu uz tvrdu postelju sve do smrti. Kako sjajan uzor '
                'savršene predanosti volji Božjoj si nam ostavila i u trpljenju '
                'nepobjedive strpljivosti! Jedina tvoja žalost, žalost sveca, bila '
                'je što si bila teret svojim drugama. Kakav je blaženi mir zasjao '
                'na tvom licu kad si oćutjela Raj!\n'
                '\n'
                'Tko može oslikati radost koja te obuzela čuvši Isusa i Mariju '
                'kako naviještaju skori dolazak oslobođenja od bolnog zatočeništva '
                'tvog tijela u nebeski dom? S poljupcem i uzdahom Raspetom Kristu '
                'tvoja prekrasna i blažena duša poletjela je na vječni počinak '
                'Njemu u naručje. Kako će biti s nama, bijednim grješnicima, na '
                'čas smrti, nama koji za svoje grijehe ne možemo strpljivo '
                'trpjeti bolest ni nekoliko dana? Sveta Rito, svrni pogled na '
                'našu bijedu; moli Isusa da nam udijeli savršenu predanost i '
                'strpljivost u našoj posljednjoj bolesti i blagoslovljenu smrt u '
                'njegovu zagrljaju, da sjedinjeni s tobom vazda blagoslivljamo '
                'našega Isusa.',
            'To give greater splendour to your holiness, St. Rita, the beloved '
                'Jesus added to your painful wound an illness which for four years '
                'kept you bound to a hard bed until death. What a shining model of '
                'perfect surrender to the will of God you have left us, and of '
                'unconquerable patience in suffering! Your only sorrow, the sorrow '
                'of a saint, was that you were a burden to your sisters. What '
                'blessed peace shone on your face when you caught sight of '
                'heaven!\n'
                '\n'
                'Who can portray the joy that seized you when you heard Jesus and '
                'Mary announcing the imminent release from the painful captivity '
                'of your body into the heavenly home? With a kiss and a sigh to '
                'the crucified Christ, your beautiful and blessed soul flew to its '
                'eternal rest in his arms. What will it be for us, wretched '
                'sinners, at the hour of death, we who for our sins cannot endure '
                'even a few days of illness patiently? St. Rita, look upon our '
                'misery; ask Jesus to grant us perfect surrender and patience in '
                'our last illness and a blessed death in his embrace, so that '
                'united with you we may always bless our Jesus.',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Sveta nemogućega', 'Saint of the impossible'),
          body: L10nText(
            'Tvoja duboka poniznost i uzvišene krjeposti, sveta Rito, koja si '
                'od djetinjstva do smrti tražila da se povučeš od svijeta, '
                'skrivajući se s Kristom u Bogu, bili su razlog tvog uzdizanja do '
                'uzvišene slave kojoj se sada raduješ na nebu. Ali voljeni Isus, '
                'čiju si poniznost savršeno slijedila, želio te proslaviti i na '
                'zemlji, te čim je tvoja prekrasna duša ušla u Raj, mnoga su se '
                'čuda odjelotvorila tvojim zagovorom, puk te odasvud prozvao '
                'sveticom, a svetom te proglasio Sveti Otac Crkve. Danas je tvoje '
                'štovanje rašireno po svem svijetu, a među svima svetima tebe zovu '
                '\u201ESveticom nemogućeg\u201C i \u201EZagovornicom najbeznadnijih '
                'slučajeva\u201C.\n'
                '\n'
                'Preslavna sveta Rito! Ima li beznadnijeg slučaja od nas, '
                'bezvrijednih stvorenja kakvi jesmo, zaslijepljenih ohološću, '
                'grijehom kojeg Bog i ti najviše mrzite? Sveta Rito, isprosi za nas '
                'od Boga neprocjenjivu milost da znamo kako se nemamo čime '
                'ponositi, te da bez Njega nismo ništa i ne možemo ništa. Očuvaj '
                'nas svojim djelotvornim zagovorom od vječne propasti u koju su '
                'pali oholi i pobunjeni anđeli, da nam bude dozvoljeno jednoga '
                'dana dijeliti s tobom, najponiznijom sveticom, najveću slavu '
                'poniznih.',
            'Your deep humility and sublime virtues, St. Rita, you who from '
                'childhood to death sought to withdraw from the world, hiding with '
                'Christ in God, were the reason for your elevation to the sublime '
                'glory you now enjoy in heaven. But the beloved Jesus, whose '
                'humility you perfectly followed, wished to glorify you on earth '
                'as well, and as soon as your beautiful soul entered heaven, many '
                'miracles were worked through your intercession; the people '
                'everywhere called you a saint, and the Holy Father of the Church '
                'proclaimed you one. Today your devotion is spread throughout the '
                'world, and among all the saints you are called \u201Cthe saint of '
                'the impossible\u201D and \u201Cthe advocate of the most hopeless '
                'cases.\u201D\n'
                '\n'
                'Most glorious St. Rita! Is there a more hopeless case than ourselves, '
                'worthless creatures that we are, blinded by pride, by the sin '
                'which God and you most hate? St. Rita, obtain for us from God the '
                'inestimable grace to know that we have nothing to be proud of, '
                'and that without him we are nothing and can do nothing. Preserve '
                'us by your effective intercession from the eternal ruin into which '
                'the proud and rebellious angels fell, that we may one day be '
                'allowed to share with you, the humblest of saints, the greatest '
                'glory of the humble.',
          ),
        ),
      ],
    ),
    NovenaData(
      id: 'lourdes',
      title: L10nText(
        'Devetnica Gospi Lurdskoj',
        'Novena to Our Lady of Lourdes',
      ),
      subtitle: L10nText(
        'od 2. do 10. veljače, za zdravlje duše i tijela',
        'from 2 to 10 February, for health of soul and body',
      ),
      description: L10nText(
        'Prema obliku devetnice gospi Lurdskoj kakav se moli u hrvatskim '
            'župama, od 2. do 10. veljače, uoči blagdana Gospe Lurdske (11. '
            'veljače). Svaki dan moli se samo jedan zaziv „Zdravo Marijo" i '
            'litanije Gospe Lurdske.',
        'Following the form of the novena to Our Lady of Lourdes as prayed in '
            'Croatian parishes, from 2 to 10 February, before the feast of Our '
            'Lady of Lourdes on 11 February. Each day a single \u201CHail Mary\u201D is '
            'prayed together with the litany of Our Lady of Lourdes.',
      ),
      opening: L10nText(
        'Zaziv\n'
            '\n'
            'Bez grijeha začeta Majko Božja, koja si se udostojala ukazati '
            'siromašnoj djevojčici iz Lurda, potakni u mom srcu žarku želju za '
            'poniznošću da pomoću ove devetnice postignem milost pred tvojim '
            'božanskim Sinom Isusom Kristom. U ime Oca i Sina i Duha Svetoga. '
            'Amen.\n'
            '\n'
            'Molitva\n'
            '\n'
            'Djela naša, molimo te, Gospodine, milošću svojom preteci i pomoću '
            'svojom prati, da se svaka naša molitva i radnja s Tobom uvijek '
            'započne i po Tebi započeto dovrši. Po Kristu Gospodinu našem. Amen.',
        'Invocation\n'
            '\n'
            'O Mary, conceived without sin, Mother of God, who deigned to appear '
            'to a poor girl of Lourdes, awaken in my heart a burning desire for '
            'humility, that through this novena I may obtain grace before your '
            'divine Son Jesus Christ. In the name of the Father, and of the Son, '
            'and of the Holy Spirit. Amen.\n'
            '\n'
            'Prayer\n'
            '\n'
            'We beg you, O Lord, precede our actions with your grace and '
            'accompany them with your help, so that every prayer and work of '
            'ours may always begin with you and through you be completed. '
            'Through Christ our Lord. Amen.',
      ),
      closing: L10nText(
        'LITANIJE NAŠE GOSPE LURDSKE\n'
            '\n'
            'Gospodine, smiluj se. Kriste, smiluj se. Gospodine, smiluj se.\n'
            'Kriste, usliši nas.\n'
            'Oče nebeski, Bože, smiluj nam se!\n'
            'Sine, Otkupitelju svijeta, Bože, smiluj nam se!\n'
            'Duše Sveti, Bože, smiluj nam se!\n'
            'Sveto Trojstvo, jedan Bože, smiluj nam se!\n'
            'Sveta Marijo, moli za nas!\n'
            'Sveta Bogorodice, moli za nas!\n'
            'Majko Kristova, moli za nas!\n'
            'Majko našeg Spasitelja, moli za nas!\n'
            'Naša Gospo Lurdska, pomoćnice kršćana, moli za nas!\n'
            'Naša Gospo Lurdska, izvore ljubavi, moli za nas!\n'
            'Naša Gospo Lurdska, majko siromašnih, moli za nas!\n'
            'Naša Gospo Lurdska, majko hendikepiranih, moli za nas!\n'
            'Naša Gospo Lurdska, majko siročadi, moli za nas!\n'
            'Naša Gospo Lurdska, majko svih ljudi, moli za nas!\n'
            'Naša Gospo Lurdska, majko svih naroda, moli za nas!\n'
            'Naša Gospo Lurdska, majko Crkve, moli za nas!\n'
            'Naša Gospo Lurdska, prijateljice osamljenih, moli za nas!\n'
            'Naša Gospo Lurdska, utjeho žalosnih, moli za nas!\n'
            'Naša Gospo Lurdska, utočište beskućnika, moli za nas!\n'
            'Naša Gospo Lurdska, vodiljo putnika, moli za nas!\n'
            'Naša Gospo Lurdska, okrepo slabih, moli za nas!\n'
            'Naša Gospo Lurdska, utočište grješnika, moli za nas!\n'
            'Naša Gospo Lurdska, utjeho patnika, moli za nas!\n'
            'Naša Gospo Lurdska, pomoćnice umirućih, moli za nas!\n'
            'Kraljice neba, moli za nas!\n'
            'Kraljice mira, moli za nas!\n'
            '\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, oprosti nam, '
            'Gospodine!\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, usliši nas, '
            'Gospodine!\n'
            'Jaganjče Božji, koji oduzimaš grijehe svijeta, smiluj nam se!\n'
            '\n'
            'Pomolimo se. Podaj nama, svojim slugama, molimo te, Gospodine Bože, '
            'da uživamo trajno zdravlje duha i tijela. Po slavnom zagovoru '
            'Blažene Marije vazda Djevice oslobodi nas od svake žalosti da '
            'uživamo vječnu sreću. Po Kristu Gospodinu našemu. Amen.',
        'LITANY OF OUR LADY OF LOURDES\n'
            '\n'
            'Lord, have mercy. Christ, have mercy. Lord, have mercy. Christ, hear '
            'us.\n'
            'God the Father of heaven, have mercy on us.\n'
            'God the Son, Redeemer of the world, have mercy on us.\n'
            'God the Holy Spirit, have mercy on us.\n'
            'Holy Trinity, one God, have mercy on us.\n'
            'Holy Mary, pray for us.\n'
            'Holy Mother of God, pray for us.\n'
            'Mother of Christ, pray for us.\n'
            'Mother of our Saviour, pray for us.\n'
            'Our Lady of Lourdes, help of Christians, pray for us.\n'
            'Our Lady of Lourdes, fountain of love, pray for us.\n'
            'Our Lady of Lourdes, mother of the poor, pray for us.\n'
            'Our Lady of Lourdes, mother of the disabled, pray for us.\n'
            'Our Lady of Lourdes, mother of orphans, pray for us.\n'
            'Our Lady of Lourdes, mother of all people, pray for us.\n'
            'Our Lady of Lourdes, mother of all nations, pray for us.\n'
            'Our Lady of Lourdes, mother of the Church, pray for us.\n'
            'Our Lady of Lourdes, friend of the lonely, pray for us.\n'
            'Our Lady of Lourdes, comfort of the sorrowful, pray for us.\n'
            'Our Lady of Lourdes, refuge of the homeless, pray for us.\n'
            'Our Lady of Lourdes, guide of travellers, pray for us.\n'
            'Our Lady of Lourdes, refreshment of the weak, pray for us.\n'
            'Our Lady of Lourdes, refuge of sinners, pray for us.\n'
            'Our Lady of Lourdes, consolation of the suffering, pray for us.\n'
            'Our Lady of Lourdes, help of the dying, pray for us.\n'
            'Queen of heaven, pray for us.\n'
            'Queen of peace, pray for us.\n'
            '\n'
            'Lamb of God, you take away the sins of the world, spare us, O Lord.\n'
            'Lamb of God, you take away the sins of the world, hear us, O Lord.\n'
            'Lamb of God, you take away the sins of the world, have mercy on us.\n'
            '\n'
            'Let us pray. Grant us, your servants, we beg you, O Lord God, to '
            'enjoy lasting health of mind and body. Through the glorious '
            'intercession of Blessed Mary ever-Virgin, free us from every sorrow, '
            'that we may enjoy eternal happiness. Through Christ our Lord. Amen.',
      ),
      days: [
        NovenaDayData(
          theme: L10nText('Oproštenje grijeha', 'Forgiveness of sins'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, isprosi nam od '
                'Gospodina oproštenje svih naših grijeha, kojima smo ga toliko '
                'puta uvrijedili. Ti si utočište grješnika, s velikim pouzdanjem '
                'utječemo se tebi moleći te da nas izmiriš sa svojim Sinom i '
                'isprosiš milost našem narodu, koju smo grijesima izgubili. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, obtain for us '
                'from the Lord the forgiveness of all our sins, by which we have '
                'so often offended him. You are the refuge of sinners; with great '
                'confidence we turn to you, asking you to reconcile us with your '
                'Son and to obtain grace for our people, which we have lost '
                'through sin. Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
        NovenaDayData(
          theme:
              L10nText('Pokora, pokora, pokora', 'Penance, penance, penance'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, za Tvoga '
                'ukazanja zavapila si: POKORA, POKORA, POKORA! Htjela si nam '
                'pokazati koliko nam je potrebna pokora da dajemo zadovoljštinu '
                'Bogu za naše grijehe i da po njoj budemo sačuvani od vječnog '
                'ognja. Obraćamo se tebi i molimo da nam isprosiš duh pokore po '
                'kojoj ćemo se sjediniti s Bogom. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, at your '
                'appearance you cried out: PENANCE, PENANCE, PENANCE! You wished '
                'to show us how much we need penance, to make satisfaction to God '
                'for our sins and to be preserved by it from eternal fire. We turn '
                'to you and ask you to obtain for us the spirit of penance by '
                'which we shall be united with God. Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'U svakoj pogibelji i bijedi', 'In every danger and misery'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, okruženi smo '
                'velikom bijedom: tjelesnim bolestima, životnim neprilikama, '
                'raznim ovisnostima, zamkama Zloga… Budi uz nas u svim pogibeljima '
                'i pomozi nam pobijediti svaki grijeh duše i tijela i dovedi nas u '
                'vječnu slavu. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, we are '
                'surrounded by great misery: bodily illness, troubles of life, '
                'various addictions, the snares of the Evil One… Be with us in '
                'every danger and help us to overcome every sin of soul and body, '
                'and lead us to eternal glory. Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Molitva za grešnike', 'Prayer for sinners'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, ti si po '
                'primjeru Tvoga Sina pozvala na molitvu za grešnike. Obraćamo se '
                'tebi, koja si moćna kod Boga; prinesi naše molitve pred prijestolje '
                'milosrđa Božjega, da postignemo iskreno obraćenje i obraćenje '
                'svega svijeta i svoj vječni spas. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, following the '
                'example of your Son you called us to pray for sinners. We turn to '
                'you, who are mighty before God; bring our prayers before the '
                'throne of God\'s mercy, that we may attain sincere conversion, the '
                'conversion of the whole world, and our eternal salvation. Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Za Crkvu i Svetog Oca', 'For the Church and the Holy Father'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, priteci u pomoć '
                'svetoj Crkvi, svetom Ocu Papi i katoličkom narodu; isprosi nam '
                'svjetlo Duha Svetoga i sačuvaj nas od svih zabluda i načela ovoga '
                'svijeta, da tako združeni u vjeri, nadi i ljubavi Božjoj živimo '
                'istine naše vjere koje nam je Tvoj Sin darovao. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, come to the '
                'help of holy Church, of the Holy Father the Pope and of the '
                'Catholic people; obtain for us the light of the Holy Spirit and '
                'keep us from all errors and from the principles of this world, so '
                'that, united in faith, hope and the love of God, we may live the '
                'truths of our faith which your Son gave us. Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Ljubav jača od mržnje', 'Love stronger than hatred'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, koja si Majka '
                'ljubavi, raspali naša srca ljubavlju dostojnom Tvoga Sina. Daj da '
                'naša ljubav bude jača od svih napada, mržnje i progona tolikih '
                'kojima je zavladala tmina zla i netrpeljivosti. Izmoli nam '
                'sjedinjenje s tvojim Sinom u vijeke. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, who are the '
                'Mother of love, enkindle in our hearts a love worthy of your Son. '
                'Grant that our love may be stronger than all the attacks, hatred '
                'and persecutions through which the darkness of evil and '
                'intolerance has come to rule. Obtain for us union with your Son '
                'for ever. Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
        NovenaDayData(
          theme: L10nText('Vjera koja se živi', 'A faith that is lived'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, hvala ti što '
                'si ostavila nebesko prijestolje i potvrdila nauku koju je Sveti '
                'Otac proglasio činom vjere, da si Ti bez grijeha začeta. Neka Te '
                'slave i veličaju sva stvorenja vidljiva i nevidljiva, a nama '
                'izmoli milost da svoju vjeru živimo i svjedočimo. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, thank you for '
                'leaving the throne of heaven and confirming the doctrine which '
                'the Holy Father proclaimed as an act of faith, that you were '
                'conceived without sin. Let all creatures, visible and invisible, '
                'praise and magnify you, and obtain for us the grace to live and '
                'bear witness to our faith. Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Obnova obitelji i zvanja', 'Renewal of families and vocations'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, daj da se '
                'svijet obnovi u Isusu Kristu i da se vrate istinske vrednote u '
                'našoj obitelji, mladiće i djevojke, te zagovorom svete Bernardice '
                'poraste broj svećeničkih i redovničkih zvanja. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, grant that the '
                'world may be renewed in Jesus Christ, that true values may return '
                'to our families, to young men and women, and that through the '
                'intercession of St. Bernadette the number of priestly and '
                'religious vocations may increase. Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
        NovenaDayData(
          theme: L10nText(
              'Krunica i čas smrti', 'The rosary and the hour of death'),
          body: L10nText(
            'O neoskvrnjena Djevice i Majko Božja i Majko naša, koja si se '
                'ukazala Bernardici s krunicom u ruci i pokazala svima nama da je '
                'krunica snažno oruđe u svladavanju neprijatelja vjere i u '
                'zadobivanju sreće i blagoslova, ojačaj nas u svakodnevnom životu '
                'i utješi svojim pohodom u času smrti. Amen.\n'
                '\n'
                'Zdravo Marijo…\n'
                '\n'
                'Litanije Majke Božje Lurdske… Pomolimo se… Zdravo Kraljice…',
            'O Immaculate Virgin, Mother of God and our Mother, who appeared '
                'to Bernadette with a rosary in your hand and showed us all that '
                'the rosary is a powerful weapon in overcoming the enemies of the '
                'faith and in obtaining happiness and blessing, strengthen us in '
                'daily life and console us by your visit at the hour of death. '
                'Amen.\n'
                '\n'
                'Hail Mary…\n'
                '\n'
                'Litany of Our Lady of Lourdes… Let us pray… Hail, Holy Queen…',
          ),
        ),
      ],
    ),
    ..._additionalNovenas,
  ];
}
