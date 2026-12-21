part of 'prayers_data.dart';

// Original daily prayers informed by the sources linked in README.md.
//
// The Pompeian novena repeats one nine-day block three times in petition
// and three times in thanksgiving; the blocks are shared so the 54 days
// stay identical to the traditional repetition.
const _pompeianPetitionDays = <NovenaDayData>[
  NovenaDayData(
    theme: L10nText('Navještenje i pohod', 'The Annunciation and Visitation'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvu navještenja i pohoda prikazujem ti '
          'svoju nakanu. Kao što si ti povjerovala riječi Gospodnjoj, izmoli mi '
          'da i u ovoj neizvjesnosti vjerujem Bogu koji ne iznevjerava.',
      'O Queen of the Holy Rosary, through the mystery of the Annunciation and '
          'the Visitation I bring you my intention. As you believed the Lord’s '
          'word, pray that in this uncertainty I too may trust God, who does not fail.',
    ),
  ),
  NovenaDayData(
    theme: L10nText('Rođenje i prikazanje', 'The Nativity and Presentation'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvu rođenja i prikazanja u hramu '
          'prikazujem ti svoju nakanu. Prikaži je u hramu svoga Sina i izmoli '
          'blagoslov za moj dom i za sve koje ljubim.',
      'O Queen of the Holy Rosary, through the mystery of the Nativity and the '
          'Presentation in the Temple I bring you my intention. Present it in '
          'the Temple to your Son and ask his blessing on my home and all I love.',
    ),
  ),
  NovenaDayData(
    theme: L10nText('Skroviti život u Nazaretu', 'Hidden life at Nazareth'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvu skrovitoga života u Nazaretu '
          'prikazujem ti svoju nakanu. Nauči me vjernosti u malim, svakodnevnim '
          'dužnostima koje nitko ne vidi.',
      'O Queen of the Holy Rosary, through the mystery of the hidden life at '
          'Nazareth I bring you my intention. Teach me faithfulness in the small, '
          'daily duties that no one sees.',
    ),
  ),
  NovenaDayData(
    theme:
        L10nText('Krštenje i javno djelovanje', 'Baptism and public ministry'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvima krštenja i Isusova javnoga '
          'djelovanja prikazujem ti svoju nakanu. Izmoli da moj život, obnovljen '
          'u krštenju, donese plod u zajednici u kojoj živim.',
      'O Queen of the Holy Rosary, through the mysteries of the Baptism and of '
          'Jesus’ public ministry I bring you my intention. Pray that my life, '
          'renewed in Baptism, may bear fruit in the community where I live.',
    ),
  ),
  NovenaDayData(
    theme:
        L10nText('Posljednja večera i Getsemani', 'Last Supper and Gethsemane'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvu večere i agonije u Getsemaniju '
          'prikazujem ti svoju nakanu. Ti si ostala uz Sina kad su svi pospali; '
          'izmoli mi ustrajnost u noćima kad mi je teško bdjeti.',
      'O Queen of the Holy Rosary, through the mystery of the Supper and the '
          'Agony in Gethsemane I bring you my intention. You stayed beside your '
          'Son when all fell asleep; pray for my perseverance on nights when '
          'watching is hard.',
    ),
  ),
  NovenaDayData(
    theme: L10nText(
        'Bičevanje i krunjenje trnjem', 'Scourging and Crowning with Thorns'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvima bičevanja i krunjenja trnjem '
          'prikazujem ti svoju nakanu. Pogledaj moje rane koje skriveno nose '
          'bol i izmoli mi snagu da patnju ne pretvorim u gorčinu.',
      'O Queen of the Holy Rosary, through the mysteries of the Scourging and '
          'the Crowning with Thorns I bring you my intention. Look upon the '
          'hidden wounds I carry and pray that I not turn suffering into bitterness.',
    ),
  ),
  NovenaDayData(
    theme: L10nText(
        'Nošenje križa i raspeće', 'Carrying of the Cross and Crucifixion'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvima nošenja križa i raspeća '
          'prikazujem ti svoju nakanu. Ti si stajala pod križem; izmoli mi '
          'da pod svojim križem ne ostanem sam i ne utonem u očaj.',
      'O Queen of the Holy Rosary, through the mysteries of the Carrying of '
          'the Cross and the Crucifixion I bring you my intention. You stood '
          'beneath the Cross; pray that beneath my own cross I neither stay '
          'alone nor sink into despair.',
    ),
  ),
  NovenaDayData(
    theme: L10nText('Uskrsnuće', 'The Resurrection'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvu uskrsnuća prikazujem ti svoju '
          'nakanu. Ti koja si čula prvu vijest o praznome grobu, izmoli mi '
          'nadu koja vidi dalje od zatvorenih vrata.',
      'O Queen of the Holy Rosary, through the mystery of the Resurrection I '
          'bring you my intention. You who heard the first news of the empty '
          'tomb, pray for a hope in me that sees beyond closed doors.',
    ),
  ),
  NovenaDayData(
    theme: L10nText('Uzašašće, Duh Sveti i krunjenje Marije',
        'Ascension, Holy Spirit and Coronation of Mary'),
    body: L10nText(
      'O Kraljice Svete Krunice, po otajstvima uzašašća, dolaska Duha Svetoga '
          'i tvoga krunjenja na nebu prikazujem ti svoju nakanu. Ti okrunjena '
          'Kraljice, privedi moju molitvu pred prijestolje svoga Sina.',
      'O Queen of the Holy Rosary, through the mysteries of the Ascension, the '
          'descent of the Holy Spirit and your Coronation in heaven I bring you '
          'my intention. Crowned Queen, bring my prayer before the throne of '
          'your Son.',
    ),
  ),
];

const _pompeianThanksgivingDays = <NovenaDayData>[
  NovenaDayData(
    theme: L10nText('Navještenje i pohod — zahvala',
        'Annunciation and Visitation — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti što si me kroz otajstvo '
          'navještenja i pohoda učila povjerenju Božjoj riječi. Neka moja '
          'zahvalnost danas postane konkretno djelo prema nekome u potrebi.',
      'O Queen of the Holy Rosary, I thank you for teaching me trust in God’s '
          'word through the mystery of the Annunciation and the Visitation. '
          'May my thanksgiving today become a concrete act for someone in need.',
    ),
  ),
  NovenaDayData(
    theme: L10nText('Rođenje i prikazanje — zahvala',
        'Nativity and Presentation — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti za svaki dar koji sam ovih '
          'dana primio. Danas ću ga, po otajstvu rođenja, podijeliti u svome '
          'domu riječju zahvalnosti izrečenom naglas.',
      'O Queen of the Holy Rosary, I thank you for every gift I have received '
          'in these days. Today, through the mystery of the Nativity, I will '
          'share it at home with a word of thanks spoken aloud.',
    ),
  ),
  NovenaDayData(
    theme: L10nText('Skroviti život — zahvala', 'Hidden life — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti za vjernost u malim stvarima. '
          'Po otajstvu Nazareta danas ću zahvaliti osobi čiji rad u tišini '
          'često ostaje neprimijećen.',
      'O Queen of the Holy Rosary, I thank you for faithfulness in small '
          'things. Through the mystery of Nazareth, today I will thank someone '
          'whose quiet work often goes unnoticed.',
    ),
  ),
  NovenaDayData(
    theme: L10nText('Krštenje i djelovanje — zahvala',
        'Baptism and ministry — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti za plodove novoga života u '
          'meni. Po otajstvima Isusova javnoga djelovanja danas ću nekome '
          'prijeći put dobrom riječju i pomoći.',
      'O Queen of the Holy Rosary, I thank you for the fruits of new life in '
          'me. Through the mysteries of Jesus’ public ministry, today I will '
          'meet someone with a kind word and practical help.',
    ),
  ),
  NovenaDayData(
    theme: L10nText(
        'Večera i Getsemani — zahvala', 'Supper and Gethsemane — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti što u mojim teškim večerima '
          'nisam ostao sam. Po otajstvu Getsemanija danas ću ostati uz '
          'nekoga tko prolazi svoju noć.',
      'O Queen of the Holy Rosary, I thank you that in my difficult evenings '
          'I did not stay alone. Through the mystery of Gethsemane, today I '
          'will stay beside someone passing through their own night.',
    ),
  ),
  NovenaDayData(
    theme: L10nText(
        'Bičevanje i trnje — zahvala', 'Scourging and Thorns — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti za snagu primljenu u boli '
          'koja me nije slomila. Po otajstvu krunjenja trnjem danas ću '
          'moliti za osobu koja trpi u tišini.',
      'O Queen of the Holy Rosary, I thank you for strength received in a pain '
          'that did not break me. Through the mystery of the Crowning with '
          'Thorns, today I will pray for someone suffering in silence.',
    ),
  ),
  NovenaDayData(
    theme: L10nText(
        'Križ i raspeće — zahvala', 'Cross and Crucifixion — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti što si me pod križem naučila '
          'da patnja može postati ljubav. Danas ću jednoga tereta osloboditi '
          'drugoga, makar malim djelom.',
      'O Queen of the Holy Rosary, I thank you for teaching me beneath the '
          'Cross that suffering can become love. Today I will relieve someone '
          'else of a burden, even by a small act.',
    ),
  ),
  NovenaDayData(
    theme: L10nText('Uskrsnuće — zahvala', 'Resurrection — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti za svako jutro u kojem sam '
          'ponovno ustao. Po otajstvu uskrsnuća danas ću nekome reći riječ '
          'nade koja gleda dalje od današnjega dana.',
      'O Queen of the Holy Rosary, I thank you for every morning I rose again. '
          'Through the mystery of the Resurrection, today I will say a word of '
          'hope to someone, a hope that looks beyond today.',
    ),
  ),
  NovenaDayData(
    theme: L10nText(
        'Krunjenje Marije — zahvala', 'Coronation of Mary — thanksgiving'),
    body: L10nText(
      'O Kraljice Svete Krunice, zahvaljujem ti na kraju ovih 54 dana što si '
          'moju molitvu dovela pred svoga Sina. Ostani Kraljicom moga doma i '
          'tijekom dana koji slijede.',
      'O Queen of the Holy Rosary, at the end of these 54 days I thank you for '
          'bringing my prayer before your Son. Stay Queen of my home in the '
          'days that follow as well.',
    ),
  ),
];

const _additionalNovenas = <NovenaData>[
  NovenaData(
    id: 'sacred_heart',
    title: L10nText(
      'Devetnica Presvetom Srcu Isusovu',
      'Novena to the Sacred Heart of Jesus',
    ),
    subtitle: L10nText(
      'devet dana uz Kristovu ljubav',
      'nine days with the love of Christ',
    ),
    description: L10nText(
      'Molitva uz prizore iz Evanđelja i teme iz enciklike Dilexit nos. Svakoga '
          'dana povjeri Isusu jednu nakanu i zamoli ga da tvoje srce postane sličnije '
          'njegovu.',
      'Pray with scenes from the Gospels and themes from Dilexit nos. Entrust an '
          'intention to Jesus each day and ask him to make your heart more like his.',
    ),
    closing: L10nText(
      'Isuse, blaga i ponizna srca, učini srce naše po srcu svome. Amen.',
      'Jesus, meek and humble of heart, make our hearts like yours. Amen.',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Bog nas prvi ljubi', 'God loves us first'),
        body: L10nText(
          'Isuse, ti mi prilaziš prije nego što znam kako ti odgovoriti. Pomozi mi '
              'primiti tvoju ljubav i danas je iskazati osobi kojoj je nitko ne pokazuje.',
          'Jesus, you come to me before I know how to answer. Help me receive your love '
              'and offer it today to someone who seldom receives it.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Blagost', 'Gentleness'),
        body: L10nText(
          'Isuse, koji si blaga i ponizna srca, nauči me govoriti bez grubosti. Kad sam '
              'umoran ili ljut, daj mi strpljenja da zastanem i saslušam.',
          'Jesus, gentle and humble of heart, teach me to speak without harshness. When '
              'I am tired or angry, give me the patience to pause and listen.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Sažaljenje nad mnoštvom', 'Compassion for the crowds'),
        body: L10nText(
          'Isuse, vidio si glad ljudi koji su te slijedili. Otvori mi oči za nečiju '
              'konkretnu potrebu i pokaži mi što od svojega mogu podijeliti.',
          'Jesus, you saw the hunger of the people who followed you. Open my eyes to '
              'someone’s particular need and show me what I can share.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Prijateljstvo', 'Friendship'),
        body: L10nText(
          'Isuse, plakao si kod Lazarova groba. Daj da umijem biti uz ljude koji žaluju '
              'i da im pružim blizinu kada mi nedostaju riječi.',
          'Jesus, you wept at Lazarus’s tomb. Help me stay beside those who grieve and '
              'offer them my presence when words fail me.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Opraštanje', 'Forgiveness'),
        body: L10nText(
          'Isuse, na križu si molio za one koji su te razapeli. Budi sa mnom dok '
              'pokušavam otpustiti osvetu, i daruj mi razboritost kad tražim put prema '
              'pomirenju.',
          'Jesus, on the cross you prayed for those who crucified you. Be with me as I '
              'let go of revenge and give me wisdom as I seek a way toward reconciliation.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Otvoreno srce', 'The pierced heart'),
        body: L10nText(
          'Isuse, iz tvojega probodenog boka potekli su krv i voda. Neka me taj znak '
              'tvoje darovane ljubavi pokrene da budem velikodušan i kad to od mene nešto '
              'traži.',
          'Jesus, blood and water flowed from your pierced side. May this sign of your '
              'self-giving love move me to be generous even when it costs me something.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Ostati s Kristom', 'Staying with Christ'),
        body: L10nText(
          'Isuse, u Getsemaniju si tražio od prijatelja da bdiju s tobom. Daj da danas '
              'provedem malo vremena s tobom u tišini i sjetim se onih koji noćas bdiju '
              'sami.',
          'Jesus, in Gethsemane you asked your friends to keep watch with you. Help me '
              'spend some time with you in silence today and remember those keeping watch '
              'alone tonight.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Ljubav koja popravlja', 'Love that makes amends'),
        body: L10nText(
          'Isuse, pomozi mi prepoznati povredu koju sam nanio. Daj mi poniznosti da se '
              'ispričam i ustrajnosti da popravim ono što je još moguće.',
          'Jesus, help me recognise the harm I have caused. Give me the humility to '
              'apologise and the perseverance to repair what I still can.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Biti poslan', 'Being sent'),
        body: L10nText(
          'Isuse, šalješ nas ljudima koje ljubiš. Primi moju nakanu i pokaži mi kome se '
              'danas mogu javiti, koga posjetiti ili komu olakšati teret.',
          'Jesus, you send us to the people you love. Receive my intention and show me '
              'whom I can call or visit today, or whose burden I can lighten.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'fatima',
    title: L10nText(
      'Devetnica Gospi Fatimskoj',
      'Novena to Our Lady of Fatima',
    ),
    subtitle: L10nText(
      'devet dana molitve za mir',
      'nine days of prayer for peace',
    ),
    description: L10nText(
      'Devet dana molitve nadahnutih fatimskim pozivom na obraćenje, krunicu i mir. '
          'Nakon dnevne molitve možeš izmoliti jednu deseticu krunice na svoju nakanu.',
      'Nine days of prayer inspired by Fatima’s invitation to conversion, the '
          'Rosary and peace. After each day’s prayer, you may offer a decade of the '
          'Rosary for your intention.',
    ),
    closing: L10nText(
      'Gospo Fatimska, moli za nas i za mir u svijetu. Amen.',
      'Our Lady of Fatima, pray for us and for peace in the world. Amen.',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Mir među narodima', 'Peace among nations'),
        body: L10nText(
          'Marijo, prinesi Isusu molitvu za narode zahvaćene ratom. Neka zaštiti '
              'nedužne i podari hrabrosti svima koji rade na prekidu nasilja.',
          'Mary, bring to Jesus our prayer for peoples caught in war. May he protect '
              'the innocent and strengthen everyone working to bring the violence to an '
              'end.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Obraćenje srca', 'Conversion of heart'),
        body: L10nText(
          'Marijo, pomozi mi danas prepoznati naviku koja me udaljava od Boga. Moli da, '
              'uz njegovu pomoć, učinim jedan korak prema drukčijem životu.',
          'Mary, help me see a habit that draws me away from God. Pray that with his '
              'help I may take one step toward changing it.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Molitva u obitelji', 'Prayer in the family'),
        body: L10nText(
          'Marijo, budi uz moju obitelj i sve koji nemaju s kim podijeliti svoj dan. '
              'Pomozi nam naći trenutak da zajedno molimo i zahvalimo.',
          'Mary, be close to my family and to all who have no one with whom to share '
              'their day. Help us find a moment to pray and give thanks together.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Za djecu', 'For children'),
        body: L10nText(
          'Marijo, sjeti se djece koja odrastaju u strahu, siromaštvu ili samoći. '
              'Izmoli im siguran dom i odrasle koji će ih čuvati i slušati.',
          'Mary, remember children growing up in fear, poverty or loneliness. Pray that '
              'they may have a safe home and adults who protect them and listen to them.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Ustrajnost u krunici', 'Perseverance in the Rosary'),
        body: L10nText(
          'Marijo, dok molim krunicu, pomozi mi ostati uz Isusa u onome što je živio, '
              'trpio i proslavio. Kad mi misli odlutaju, vrati me njegovu licu.',
          'Mary, as I pray the Rosary, help me stay with Jesus in his life, suffering '
              'and glory. When my thoughts drift away, draw me back to his face.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Za one koji više ne mole', 'For those who no longer pray'),
        body: L10nText(
          'Marijo, preporuči Isusu ljude koji su izgubili povjerenje u njega. Ako mogu '
              'biti uz njih, daj da prvo čujem njihovu priču.',
          'Mary, commend to Jesus those who have lost their trust in him. If I can be '
              'there for them, help me begin by hearing their story.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Djelo pomirenja', 'An act of reconciliation'),
        body: L10nText(
          'Marijo, izmoli mi hrabrosti da prestanem hraniti staru svađu. Pomozi mi '
              'započeti mir jednom riječju, porukom ili isprikom.',
          'Mary, ask for the courage I need to stop feeding an old quarrel. Help me '
              'begin to make peace with one word, one message or one apology.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Žrtva iz ljubavi', 'A sacrifice made with love'),
        body: L10nText(
          'Marijo, pokaži mi čega se mogu odreći da nekome danas bude lakše. Neka moj '
              'mali dar bude skriven i jednostavan.',
          'Mary, show me what I can give up to make someone’s day easier. Let my small '
              'gift be quiet and simple.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Povjerenje', 'Trust'),
        body: L10nText(
          'Marijo, pod tvoj zagovor stavljam nakanu ove devetnice. Moli Isusa da u meni '
              'zadrži želju za mirom i nakon ovih devet dana.',
          'Mary, I place the intention of this novena in your care. Ask Jesus to keep '
              'the desire for peace alive in me after these nine days.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'miraculous_medal',
    title: L10nText(
      'Devetnica Gospi od Čudotvorne medaljice',
      'Novena to Our Lady of the Miraculous Medal',
    ),
    subtitle: L10nText(
      'uz sv. Katarinu Labouré',
      'with Saint Catherine Labouré',
    ),
    description: L10nText(
      'Devet dana molitve uz znakove Čudotvorne medaljice i iskustvo sv. Katarine '
          'Labouré. Prinesi Mariji nakanu koju želiš povjeriti Isusu.',
      'Nine days of prayer with the signs of the Miraculous Medal and the '
          'experience of Saint Catherine Labouré. Ask Mary to bring your intention to '
          'Jesus.',
    ),
    closing: L10nText(
      'O Marijo, bez grijeha začeta, moli za nas koji se tebi utječemo. Amen.',
      'O Mary, conceived without sin, pray for us who have recourse to you. Amen.',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Poziv svete Katarine', 'Saint Catherine’s call'),
        body: L10nText(
          'Marijo, Katarina je primila poziv usred običnog života. Moli da i ja budem '
              'spreman čuti što Isus od mene traži u okolnostima u kojima već živim.',
          'Mary, Catherine received her call in the midst of ordinary life. Pray that I '
              'may be ready to hear what Jesus asks of me where I already live.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Doći s brigama', 'Bringing our worries'),
        body: L10nText(
          'Marijo, dolazim s brigom koju mi je teško izreći. Pomozi mi pred Isusom biti '
              'iskren i primiti pomoć kad mi je ponudi preko drugih.',
          'Mary, I come with a worry I find hard to put into words. Help me speak '
              'honestly before Jesus and accept the help he offers through others.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Milost kao dar', 'Grace as a gift'),
        body: L10nText(
          'Marijo, zrake koje izlaze iz tvojih ruku na medaljici podsjećaju me da Bog '
              'rado daruje milost. Moli da je tražim s povjerenjem i uočim dobro koje sam '
              'već primio.',
          'Mary, the rays from your hands on the medal remind me that God gives grace '
              'freely. Pray that I may ask with trust and notice the good I have already '
              'received.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Bezgrešno začeće', 'The Immaculate Conception'),
        body: L10nText(
          'Marijo, Bog te od početka ispunio svojom milošću. Podupri me kad mi je teško '
              'odbiti ono za što znam da bi povrijedilo mene ili drugoga.',
          'Mary, God filled you with his grace from the start. Support me when I find '
              'it hard to turn away from something I know would hurt me or someone else.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Križ i Marijino srce', 'The cross and Mary’s heart'),
        body: L10nText(
          'Marijo, pod križem si ostala s Isusom. Moli da ne zaobiđem osobu kojoj danas '
              'mogu pružiti utjehu, makar je mogu samo saslušati.',
          'Mary, you stayed with Jesus beneath the cross. Pray that I may go to the '
              'person I can comfort today, even if all I can do is listen.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Vrijeme čekanja', 'A time of waiting'),
        body: L10nText(
          'Marijo, Katarina je morala čekati prije izrade medaljice. Izmoli mi '
              'strpljenje za nakanu koja još nema odgovor i vjernost u onome što danas mogu '
              'učiniti.',
          'Mary, Catherine had to wait before the medal was made. Pray that I may be '
              'patient with an intention still unanswered and faithful in what I can do '
              'today.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Molitva za bolesne', 'Prayer for the sick'),
        body: L10nText(
          'Marijo, preporuči Isusu bolesne i one koji ih njeguju. Pomozi mi sjetiti se '
              'nekoga kome mogu donijeti obrok, obaviti kupnju ili ponuditi društvo.',
          'Mary, commend the sick and those who care for them to Jesus. Help me think '
              'of someone I can bring a meal, shop for or spend time with.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Služenje u skrovitosti', 'Serving quietly'),
        body: L10nText(
          'Marijo, Katarina je služila i kad njezin posao nije privlačio pozornost. '
              'Izmoli mi radost u dobru za koje neću dobiti priznanje.',
          'Mary, Catherine kept serving when her work drew no attention. Pray that I '
              'may find joy in doing good for which I will receive no recognition.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Zahvala i predanje', 'Thanksgiving and trust'),
        body: L10nText(
          'Marijo, hvala ti što me vodiš k Isusu. Uz tvoju molitvu predajem mu nakanu '
              'ove devetnice i molim da me nauči živjeti od njegove milosti.',
          'Mary, thank you for leading me to Jesus. With your prayer, I entrust the '
              'intention of this novena to him and ask him to teach me to live by his '
              'grace.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'st_therese',
    title: L10nText(
      'Devetnica sv. Maloj Tereziji',
      'Novena to Saint Thérèse of Lisieux',
    ),
    subtitle: L10nText(
      'mali put povjerenja i ljubavi',
      'the little way of trust and love',
    ),
    description: L10nText(
      'Devet molitava uz mali put sv. Terezije od Djeteta Isusa, nadahnutih '
          'apostolskom pobudnicom C’est la confiance. Svaki dan donosi jednu nakanu i '
          'mali korak ljubavi.',
      'Nine prayers with Saint Thérèse of the Child Jesus and her little way, '
          'inspired by the apostolic exhortation C’est la confiance. Each day offers an '
          'intention and a small act of love.',
    ),
    closing: L10nText(
      'Sveta Terezijo od Djeteta Isusa, moli za nas. Amen.',
      'Saint Thérèse of the Child Jesus, pray for us. Amen.',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Doći praznih ruku', 'Coming empty-handed'),
        body: L10nText(
          'Isuse, pred tebe donosim i ono čime se ne ponosim. Po zagovoru svete '
              'Terezije daj mi da se oslonim na tvoje milosrđe i prinesem ti svoju nakanu.',
          'Jesus, I bring before you even what I am ashamed of. Through Saint Thérèse’s '
              'intercession, help me rely on your mercy and bring you my intention.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Mali čin ljubavi', 'A small act of love'),
        body: L10nText(
          'Isuse, pokaži mi jedan mali posao kojim mogu pomoći osobi pokraj sebe. Po '
              'zagovoru svete Terezije daj da ga učinim rado, bez očekivanja zahvale.',
          'Jesus, show me one small task by which I can help someone near me. Through '
              'Saint Thérèse’s intercession, help me do it gladly without expecting thanks.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Ponovno početi', 'Beginning again'),
        body: L10nText(
          'Isuse, kad se vratim staroj pogrešci, pomozi mi priznati je i ponovno '
              'započeti. Neka me po zagovoru svete Terezije prati pouzdanje u tvoje '
              'strpljenje.',
          'Jesus, when I return to an old mistake, help me admit it and begin again. '
              'Through Saint Thérèse’s intercession, let me trust in your patience.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Uz tešku osobu', 'Being kind to someone difficult'),
        body: L10nText(
          'Isuse, daj da u osobi koja mi ide na živce vidim nekoga koga ti ljubiš. Po '
              'zagovoru svete Terezije pokaži mi kako joj iskazati iskrenu ljubaznost.',
          'Jesus, let me see someone you love in the person who irritates me. Through '
              'Saint Thérèse’s intercession, show me how to be sincerely kind to them.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Nada u tami', 'Hope in darkness'),
        body: L10nText(
          'Isuse, danas ti povjeravam one kojima je vjera teška i molitva suha. Po '
              'zagovoru svete Terezije daj nam ustrajnosti i člana zajednice koji će nam '
              'biti blizu.',
          'Jesus, I entrust to you those for whom faith is difficult and prayer feels '
              'dry. Through Saint Thérèse’s intercession, give us perseverance and someone '
              'in our community who will stay close.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Molitva za misije', 'Prayer for missions'),
        body: L10nText(
          'Isuse, daj snage onima koji svjedoče vjeru daleko od kuće. Po zagovoru svete '
              'Terezije pokaži mi kome mogu biti blizu molitvom ili djelom ondje gdje '
              'jesam.',
          'Jesus, strengthen those who bear witness to their faith far from home. '
              'Through Saint Thérèse’s intercession, show me whom I can support by prayer '
              'or action from where I am.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Ljubav u zajednici', 'Love in community'),
        body: L10nText(
          'Isuse, učini da u svojoj obitelji, na poslu ili u župi primijetim osobu koja '
              'ostaje po strani. Po zagovoru svete Terezije daj mi otvorenosti da je '
              'pozovem k sebi.',
          'Jesus, help me notice the person left on the sidelines in my family, '
              'workplace or parish. Through Saint Thérèse’s intercession, give me the '
              'openness to invite them in.',
        ),
      ),
      NovenaDayData(
        theme:
            L10nText('Primiti vlastitu malenost', 'Accepting our littleness'),
        body: L10nText(
          'Isuse, kad ne mogu sve, pomozi mi učiniti ono što mogu i zahvalno primiti '
              'tuđu pomoć. Neka me sveta Terezija prati svojom molitvom.',
          'Jesus, when I cannot do everything, help me do what I can and receive help '
              'from others with gratitude. May Saint Thérèse accompany me with her prayer.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Predati nakanu', 'Entrusting the intention'),
        body: L10nText(
          'Isuse, u tvoje ruke stavljam ono za što sam molio. Po zagovoru svete '
              'Terezije daj da se i dalje vježbam u malim djelima ljubavi.',
          'Jesus, I place in your hands the intention for which I have prayed. Through '
              'Saint Thérèse’s intercession, help me keep practising small acts of love.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'st_francis_xavier',
    title: L10nText(
      'Devetnica sv. Franji Ksaverskom',
      'Novena of Grace to Saint Francis Xavier',
    ),
    subtitle: L10nText(
      'devetnica milosti',
      'the Jesuit Novena of Grace',
    ),
    description: L10nText(
      'Devet dana molitve sa svetim Franjom Ksaverskim. Na kraju svakoga dana '
          'slijedi molitva na osobnu nakanu prema tradicionalnoj pobožnosti.',
      'Nine days of prayer with Saint Francis Xavier. Each day ends with a prayer '
          'for a personal intention based on the traditional devotion.',
    ),
    closing: L10nText(
      'Sveti Franjo Ksaverski, zahvaljujem Bogu za milost koju ti je dao za života '
          'i za tvoju radost u nebu. Izmoli mi da živim i umrem u Božjoj milosti. '
          'Povjeravam ti nakanu ove devetnice. Ako mi ono što tražim neće pomoći da '
          'ljubim Boga i živim po njegovoj volji, izmoli mi ono što će mi u tome '
          'pomoći. Amen.',
      'Saint Francis Xavier, I thank God for the grace he gave you in life and for '
          'your joy in heaven. Pray that I may live and die in God’s grace. I entrust '
          'to you the intention of this novena. If what I ask will not help me love God '
          'and live according to his will, obtain for me what will. Amen.',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Poziv', 'The call'),
        body: L10nText(
          'Isuse, koji si pozvao Franju da ide za tobom, otvori mi uši za tvoj poziv '
              'danas. Pomozi mi odgovoriti jednim korakom koji već mogu učiniti.',
          'Jesus, you called Francis to follow you. Open my ears to your call today and '
              'help me answer with one step I can already take.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Prijatelji u vjeri', 'Friends in faith'),
        body: L10nText(
          'Isuse, hvala ti za prijateljstvo Franje i Ignacija. Daj da u svojim '
              'prijateljstvima njegujem istinu i da budem blizu ljudima koji mi pomažu '
              'rasti.',
          'Jesus, thank you for the friendship of Francis and Ignatius. Help me be '
              'truthful in my friendships and stay close to those who help me grow.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Spremnost krenuti', 'Readiness to set out'),
        body: L10nText(
          'Isuse, Franjo je napustio poznato da bi služio ondje gdje je bio potreban. '
              'Daj mi slobode da prihvatim promjenu koju dobro moje zajednice traži od '
              'mene.',
          'Jesus, Francis left familiar things behind to serve where he was needed. '
              'Give me the freedom to accept a change that would help my community.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Učiti slušati', 'Learning to listen'),
        body: L10nText(
          'Isuse, nauči me pažljivo slušati ljude čiji je život drukčiji od mojega. Daj '
              'da poštujem njihovu povijest, jezik i pitanja.',
          'Jesus, teach me to listen carefully to people whose lives differ from mine. '
              'Help me respect their history, language and questions.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Služiti u potrebi', 'Serving those in need'),
        body: L10nText(
          'Isuse, povjeravam ti ljude koji više ne mogu sami nositi svoj teret. Pokaži '
              'mi način na koji mogu ponuditi svoje vrijeme ili primiti pomoć zajedno s '
              'njima.',
          'Jesus, I entrust to you people who can no longer carry their burdens alone. '
              'Show me how to offer my time or accept help alongside them.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Zajednica na daljinu', 'Community across distances'),
        body: L10nText(
          'Isuse, Franjo je pismima održavao vezu s prijateljima. Podsjeti me danas da '
              'se javim osobi koju rijetko vidim i pitam kako joj je.',
          'Jesus, Francis stayed in touch with his friends through letters. Remind me '
              'today to contact someone I rarely see and ask how they are doing.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Ustrajati u poslu', 'Persevering in our work'),
        body: L10nText(
          'Isuse, budi uz ljude koji godinama rade za dobro drugih. Po zagovoru svetoga '
              'Franje daj da ne odustanem od dobra koje sporo donosi plod.',
          'Jesus, stay close to those who work for the good of others over many years. '
              'Through Saint Francis’s intercession, help me persevere in work that bears '
              'fruit slowly.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Prepustiti plodove Bogu', 'Leaving the fruit to God'),
        body: L10nText(
          'Isuse, ne vidim uvijek kamo vodi moj trud. Daj mi da obavim ono što mogu i '
              'tebi povjerim ono na što ne mogu utjecati.',
          'Jesus, I cannot always see where my efforts lead. Help me do what I can and '
              'entrust to you what lies beyond my control.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Moliti za Božju volju', 'Praying for God’s will'),
        body: L10nText(
          'Isuse, primi moju nakanu i sve ljude koje sam donosio pred tebe ovih dana. '
              'Daj da ja, poput Franje, svojim životom mogu poslužiti tvome Evanđelju.',
          'Jesus, receive my intention and everyone I have brought before you these '
              'past days. Like Francis, may I serve your Gospel with my life.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'pompeian_rosary',
    title: L10nText(
      'Devetnica Gospi od Svete Krunice (Pompejska)',
      'Pompeian Novena to Our Lady of the Rosary',
    ),
    subtitle: L10nText(
      '54 dana krunice: 27 za molbu i 27 u zahvalu',
      '54 days of the Rosary: 27 in petition, 27 in thanksgiving',
    ),
    description: L10nText(
      'Pompejska devetnica moli se 54 uzastopna dana: prvih 27 dana za svoju '
          'nakanu, a sljedećih 27 dana u zahvalu — bilo da je molba uslišana ili '
          'ne. Svaki dan izmoli cijelu krunicu prema otajstvima toga dana i '
          'prikaži Gospi svoju nakanu. Ova devetnica od devet dana ponavlja se '
          'šest puta bez prekida.',
      'The Pompeian Novena is prayed for 54 consecutive days: the first 27 days '
          'in petition for your intention, and the next 27 days in thanksgiving — '
          'whether the request has been granted or not. Each day, pray the full '
          'Rosary with the mysteries of the day and present your intention to '
          'Our Lady. This nine-day novena is repeated six times without a break.',
    ),
    opening: L10nText(
      'U ime Oca i Sina i Duha Svetoga. Amen.\n'
          '\n'
          'Dnevni red: najprije krunica dana, zatim razmatranje otajstva i '
          'prikazivanje nakane. U prvih 27 dana moli za nakanu, u sljedećih 27 '
          'zahvaljuj.',
      'In the name of the Father, and of the Son, and of the Holy Spirit. Amen.\n'
          '\n'
          'Order of the day: first the Rosary of the day, then the meditation on '
          'the mystery and the offering of your intention. In the first 27 days '
          'ask for your intention; in the next 27, give thanks.',
    ),
    closing: L10nText(
      'O blažena Krunico Marijina, slatki lance koji nas sjedinjuješ s Bogom, '
          'vezu ljubavi koja nas spaja s anđelima, tornju spasenja protiv navala '
          'pakla, sigurna luko u općem brodolomu: nikada te nećemo ostaviti. Ti '
          'ćeš nam biti utjeha u času smrti, tvoj će biti posljednji poljubac '
          'dok život ističe. I posljednja riječ s naših usana bit će tvoje '
          'slatko ime, o Kraljice Krunice Pompejske, o predraga Majko, o '
          'Utočište grješnika, o Vrhunska Utješiteljice žalostnih. Bila '
          'blagoslovljena posvuda, danas i uvijek, na zemlji i na nebu. Amen.',
      'O Blessed Rosary of Mary, sweet chain which unites us to God, bond of '
          'love which unites us to the angels, tower of salvation against the '
          'assaults of Hell, safe port in our universal shipwreck: we will never '
          'abandon you. You will be our comfort in the hour of death; yours our '
          'final kiss as life ebbs away. And the last word from our lips will be '
          'your sweet name, O Queen of the Rosary of Pompeii, O dearest Mother, '
          'O Refuge of Sinners, O Sovereign Consoler of the Afflicted. May you '
          'be everywhere blessed, today and always, on earth and in heaven. Amen.',
    ),
    days: [
      ..._pompeianPetitionDays,
      ..._pompeianPetitionDays,
      ..._pompeianPetitionDays,
      ..._pompeianThanksgivingDays,
      ..._pompeianThanksgivingDays,
      ..._pompeianThanksgivingDays,
    ],
  ),
  NovenaData(
    id: 'souls_purgatory',
    title: L10nText(
      'Devetnica za duše u čistilištu',
      'Novena for the Souls in Purgatory',
    ),
    subtitle: L10nText(
      'devet dana s Kristovom mukom, za pokojne',
      'nine days with the Passion of Christ, for the departed',
    ),
    description: L10nText(
      'Devet dana molitve za duše u čistilištu, osobito za svoje pokojne. Svaki '
          'dan izmoli krunicu sa Žalosnim otajstvima; umjesto Slava Ocu moli se '
          'Pokoj vječni. Molitve prije svake desetice nalaze se na kraju dana.',
      'Nine days of prayer for the souls in purgatory, especially your own '
          'departed loved ones. Each day pray the Rosary with the Sorrowful '
          'Mysteries; instead of the Glory Be, pray Eternal Rest. The prayers '
          'before each decade are given at the end of every day.',
    ),
    opening: L10nText(
      'Preporučimo duše u čistilištu Isusu Kristu i njegovoj Majci, osobito duše '
          'naših roditelja, rodbine, dobročinitelja i prijatelja, i izrecimo '
          'svoje nakane za njih.',
      'Let us commend the souls in purgatory to Jesus Christ and to his '
          'Mother, especially the souls of our parents, relatives, benefactors '
          'and friends, and name our intentions for them.',
    ),
    closing: L10nText(
      'KRUNICA ZA DUŠE U ČISTILIŠTU\n'
          '\n'
          'Mole se Žalosna otajstva. Umjesto Slava Ocu govori se: Pokoj vječni '
          'daruj im, Gospodine, i svjetlost vječna svijetlila njima.\n'
          '\n'
          'Prije prve desetice: Gospodine Isuse Kriste, po znoju koji si za nas '
          'grješnike prolio na Maslinskoj gori, smiluj se dušama u čistilištu, '
          'oslobodi ih straha i gorčine i utješi ih nebeskom utjehom.\n'
          '\n'
          'Prije druge desetice: Gospodine Isuse Kriste, po bolnom bičevanju koje '
          'si za nas trpio, smiluj se dušama u čistilištu, odstrani od njih bič '
          'svoje srdžbe i podaj im vječno olakšanje.\n'
          '\n'
          'Prije treće desetice: Gospodine Isuse Kriste, po bolnom krunjenju što '
          'si ga strpljivo podnio, smiluj se dušama u čistilištu i daj im krunu '
          'vječne slave.\n'
          '\n'
          'Prije četvrte desetice: Gospodine Isuse Kriste, po teškom nošenju križa '
          'koje si strpljivo podnio, smiluj se dušama u čistilištu, uzmi im teško '
          'breme trpljenja i vodi ih u vječno veselje.\n'
          '\n'
          'Prije pete desetice: Gospodine Isuse Kriste, po bolnom raspeću koje si '
          'za nas grješnike strpljivo podnio, smiluj se dušama u čistilištu, '
          'prikloni im svoje sveto lice i dopusti da još danas uđu u raj.\n'
          '\n'
          'Na kraju krunice: Gospodine Isuse Kriste, po svojih svetih pet rana i '
          'prolivenoj krvi, smiluj se dušama u čistilištu, posebno našim '
          'roditeljima, rodbini, dušebrižnicima i dobročiniteljima. Iscijeli '
          'njihove bolne rane i podaj im izbavljenje. Amen.',
      'ROSARY FOR THE SOULS IN PURGATORY\n'
          '\n'
          'The Sorrowful Mysteries are prayed. Instead of the Glory Be, say: '
          'Eternal rest grant unto them, O Lord, and let perpetual light shine '
          'upon them.\n'
          '\n'
          'Before the first decade: Lord Jesus Christ, by the sweat you shed for '
          'us poor sinners on the Mount of Olives, have mercy on the souls in '
          'purgatory, free them from fear and bitterness, and comfort them with '
          'heavenly consolation.\n'
          '\n'
          'Before the second decade: Lord Jesus Christ, by the painful scourging '
          'you endured for us, have mercy on the souls in purgatory, take from '
          'them the scourge of your wrath and grant them eternal relief.\n'
          '\n'
          'Before the third decade: Lord Jesus Christ, by the painful Crowning '
          'with Thorns you bore patiently, have mercy on the souls in purgatory '
          'and give them the crown of eternal glory.\n'
          '\n'
          'Before the fourth decade: Lord Jesus Christ, by the heavy Carrying of '
          'the Cross you bore patiently, have mercy on the souls in purgatory, '
          'lift their heavy burden of suffering and lead them into eternal joy.\n'
          '\n'
          'Before the fifth decade: Lord Jesus Christ, by the painful Crucifixion '
          'you bore patiently for us sinners, have mercy on the souls in '
          'purgatory, incline your holy face to them and let them enter paradise '
          'this very day.\n'
          '\n'
          'At the end of the Rosary: Lord Jesus Christ, by your five holy wounds '
          'and your shed Blood, have mercy on the souls in purgatory, especially '
          'our parents, relatives, pastors and benefactors. Heal their painful '
          'wounds and grant them deliverance. Amen.',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Za naše roditelje', 'For our parents'),
        body: L10nText(
          'Isuse, koji si umro za sve, smiluj se dušama mojih roditelja. '
              'Oslobodi ih svake vezanosti i uvedi u svjetlost svoga lica, '
              'gdje će te gledati bez suza.',
          'Jesus, who died for all, have mercy on the souls of my parents. '
              'Free them from every attachment and lead them into the light of '
              'your face, where they will see you without tears.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Za rodbinu i prijatelje', 'For relatives and friends'),
        body: L10nText(
          'Isuse, pogledaj duše moje rodbine i prijatelja koji čekaju tvoje '
              'milosrđe. Po svojoj pregorkoj muci skrati im vrijeme čišćenja i '
              'privedi ih vječnomu odmoru.',
          'Jesus, look upon the souls of my relatives and friends who await '
              'your mercy. By your most bitter Passion, shorten their time of '
              'purification and bring them to eternal rest.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Za dobročinitelje i dušebrižnike', 'For benefactors and pastors'),
        body: L10nText(
          'Isuse, nagradi one koji su nam u životu činili dobro i vodili nas '
              'k tebi. Dušama svećenika, redovnika i svih dobročinitelja podaj '
              'olaksanje i radost neba.',
          'Jesus, reward those who did us good in life and led us to you. '
              'Grant relief and the joy of heaven to the souls of priests, '
              'religious and all our benefactors.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Za zaboravljene duše', 'For the forgotten souls'),
        body: L10nText(
          'Isuse, sjeti se duša za koje više nitko ne moli i čija imena '
              'zemlja više ne spominje. Pokoj vječni daruj im, Gospodine, i '
              'svjetlost vječna svijetlila njima.',
          'Jesus, remember the souls for whom no one prays any longer and '
              'whose names the earth no longer mentions. Eternal rest grant '
              'unto them, O Lord, and let perpetual light shine upon them.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Za duše kojima smo nanijeli bol', 'For souls we have hurt'),
        body: L10nText(
          'Isuse, smiluj se onima koje sam riječju ili propustom povrijedio, '
              'a koji sada trpe čekajući tvoje lice. Po svojoj krvi oprosti i '
              'meni i njima, i uvedi ih u mir.',
          'Jesus, have mercy on those whom I hurt by word or omission and who '
              'now suffer while awaiting your face. By your Blood, forgive '
              'them and me, and lead them into peace.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Za mlade koji su prerano otišli', 'For the young who died early'),
        body: L10nText(
          'Isuse, preporučam ti mlade koji su prerano otišli s ovoga svijeta i '
              'sve koji za njima tuguju. Utješi ožalošćene i privedi pokojne '
              'u svjetlost svoga uskrsnuća.',
          'Jesus, I commend to you the young who left this world too early '
              'and all who grieve for them. Comfort the bereaved and bring the '
              'departed into the light of your Resurrection.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Za duše vezane uz zemaljsko',
            'For souls attached to earthly things'),
        body: L10nText(
          'Isuse, oslobodi duše koje još drži navezanost na stvorenje i na '
              'sebe same. Uči ih, po svojoj muci, da te ljube jedinoga i '
              'privedi ih k vječnomu veselju.',
          'Jesus, free the souls still held by attachment to created things '
              'and to themselves. Teach them, by your Passion, to love you '
              'alone, and bring them to eternal joy.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Za duše u noći čišćenja',
            'For souls in the night of purification'),
        body: L10nText(
          'Isuse, budi blizu dušama u noći čišćenja i ne dopusti da izgube '
              'pouzdanje. Neka im tvoja predraga Krv teče kao rijeka milosrđa '
              'i skrati im vrijeme patnje.',
          'Jesus, stay close to the souls in the night of purification and do '
              'not let them lose trust. Let your most precious Blood flow to '
              'them as a river of mercy and shorten their time of suffering.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Za sve duše u čistilištu', 'For all the souls in purgatory'),
        body: L10nText(
          'Isuse, na kraju ove devetnice ponovno ti predajem sve duše u '
              'čistilištu, osobito one koje sam danas nosio u srcu. Primi ih '
              'još danas u nebo, gdje će te hvaliti po sve vijeke vjekova. '
              'Amen.',
          'Jesus, at the end of this novena I entrust to you anew all the '
              'souls in purgatory, especially those I carried in my heart '
              'today. Receive them into heaven this very day, where they will '
              'praise you for ever and ever. Amen.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'padre_pio',
    title: L10nText(
      'Devetnica sv. Padre Piju',
      'Novena to Saint Padre Pio',
    ),
    subtitle: L10nText(
      'devet dana s kapucinskim svjedokom Kristovih rana',
      'nine days with the Capuchin witness of Christ’s wounds',
    ),
    description: L10nText(
      'Devet dana molitve sa svetim Pioom iz Pietrelcine, od 14. do 22. rujna '
          'ili bilo kojega drugog dana. Svaki dan završava molitvama Oče naš, '
          'Zdravo Marijo i Slava Ocu.',
      'Nine days of prayer with Saint Pio of Pietrelcina, from 14 to 22 '
          'September or on any other day. Each day ends with the Our Father, '
          'the Hail Mary and the Glory Be.',
    ),
    opening: L10nText(
      'U ime Oca i Sina i Duha Svetoga. Amen.\n'
          '\n'
          'O dođi, Stvorče, Duše Sveti, pohodi duše vjernika,\n'
          'poteci višnjom milošću u grudi što si ih stvorio.\n'
          'Ti se nazivaš Tješitelj, blagodat Boga svevišnjega,\n'
          'izvore živi, ljubavi, plam i pomazanje duhovno.\n'
          '\n'
          'Pošalji Duha svojega i postat će.\n'
          'I obnovit ćeš lice zemlje.\n'
          '\n'
          'Pomolimo se. Bože, koji si svjetlošću Duha Svetoga poučio srca vjernih, '
          'daj da u tom istom Duhu što je pravo mislimo i njegovoj se utjesi vazda '
          'radujemo. Po Kristu Gospodinu našem. Amen.',
      'In the name of the Father, and of the Son, and of the Holy Spirit. Amen.\n'
          '\n'
          'Come, Creator Spirit, visit the souls of the faithful,\n'
          'flow with grace from on high into the hearts you created.\n'
          'You are called the Comforter, gift of God most high,\n'
          'living fountain, love, flame and spiritual anointing.\n'
          '\n'
          'Send forth your Spirit, and they shall be created.\n'
          'And you shall renew the face of the earth.\n'
          '\n'
          'Let us pray. O God, by the light of the Holy Spirit you have taught '
          'the hearts of the faithful; grant that in the same Spirit we may think '
          'what is right and always rejoice in his consolation. Through Christ '
          'our Lord. Amen.',
    ),
    closing: L10nText(
      'Oče naš. Zdravo Marijo. Slava Ocu.\n'
          '\n'
          'Sveti Pio, moli za nas i za našu nakanu. Amen.',
      'Our Father. Hail Mary. Glory Be.\n'
          '\n'
          'Saint Pio, pray for us and for our intention. Amen.',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Žive rane Kristove', 'The living wounds of Christ'),
        body: L10nText(
          'Padre Pio, ti si s ljubavlju nosio vidljive rane Gospodina Isusa i '
              'svojim trpljenjem postao mučenik ljubavi. Isprosi mi kod '
              'Svemogućega Oca hrabrosti da velike i male križeve života '
              'prihvatim kao put k vječnomu životu.',
          'Padre Pio, you lovingly bore the visible wounds of the Lord Jesus '
              'and in your suffering became a martyr of love. Obtain for me '
              'from Almighty Father the courage to accept the great and small '
              'crosses of life as a path to eternal life.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Borba i povjerenje Dobrom Pastiru',
            'Struggle and trust in the Good Shepherd'),
        body: L10nText(
          'Padre Pio, ti si odolio prijevarama Zloga i rastao u svetosti. Moli '
              'za nas da se odreknemo grijeha, učvrstimo u vjeri i u kušnjama '
              'se potpuno predamo u ruke Dobroga Pastira, koji ne gubi nijedne '
              'ovčice.',
          'Padre Pio, you withstood the deceits of the Evil One and grew in '
              'holiness. Pray for us, that we may renounce sin, be strengthened '
              'in faith, and in temptations surrender ourselves completely '
              'into the hands of the Good Shepherd, who loses none of his sheep.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Ljubav prema Nebeskoj Majci', 'Love for the Heavenly Mother'),
        body: L10nText(
          'Padre Pio, ti si toliko volio Blaženu Majku i svakodnevno primao '
              'njezinu utjehu. Predaj naše grijehe, pokajanja i molbe u njezine '
              'ruke, da ih kao u Kani donese svome Sinu, i isprosi nam kreposti '
              'vjere, ufanja i ljubavi.',
          'Padre Pio, you loved the Blessed Mother so much and daily received '
              'her consolation. Place our sins, penances and petitions in her '
              'hands, that as at Cana she may bring them to her Son, and obtain '
              'for us the virtues of faith, hope and love.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Anđeo čuvar i zvanja mladih',
            'Guardian angel and the vocations of the young'),
        body: L10nText(
          'Padre Pio, ti si volio svoga anđela čuvara i učio nas da ga '
              'poštujemo i slušamo. Moli da budemo otvoreni njegovu vodstvu i '
              'da se, osobito mladi, hrabro odazovemo kad nas Gospodin pozove '
              'u službu.',
          'Padre Pio, you loved your guardian angel and taught us to honour '
              'and obey him. Pray that we may be open to his guidance and that, '
              'especially the young, we may courageously answer when the Lord '
              'calls us to serve.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Suosjećanje prema dušama u čistilištu',
            'Compassion for the souls in purgatory'),
        body: L10nText(
          'Padre Pio, ti si toliko volio duše u čistilištu i sam sebe nudio kao '
              'žrtvu za njih. Posreduj kod Gospodina da naša srca budu puna '
              'suosjećanja i da im naše molitve i žrtve skrte vrijeme patnje.',
          'Padre Pio, you loved the souls in purgatory so much and offered '
              'yourself as a victim for them. Intercede with the Lord that our '
              'hearts be full of compassion and that our prayers and sacrifices '
              'shorten their time of suffering.',
        ),
      ),
      NovenaDayData(
        theme:
            L10nText('Za bolesne i nemoćne', 'For the sick and the helpless'),
        body: L10nText(
          'Padre Pio, ti si bolesne volio više nego sebe, jer si u njima vidio '
              'Isusa. Po tvom posredništvu i zagovoru naše Nebeske Majke molimo '
              'ozdravljenje tijela i duha i zahvalno srce za sve Božje blagoslove.',
          'Padre Pio, you loved the sick more than yourself, for in them you '
              'saw Jesus. Through your mediation and our Heavenly Mother’s '
              'intercession we ask healing of body and spirit, and a grateful '
              'heart for all God’s blessings.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Za obraćenje i jaku vjeru', 'For conversion and strong faith'),
        body: L10nText(
          'Padre Pio, ti si se samoga sebe nudio kao žrtvu za oslobođenje ljudi '
              'od ropstva zla. Moli za nevjernike i grješnike da se iskreno '
              'pokaju, za one slabe u vjeri da porastu, i za nas da ne budemo '
              'zavedeni lažima svijeta.',
          'Padre Pio, you offered yourself as a victim to free people from '
              'slavery to evil. Pray for unbelievers and sinners, that they '
              'may sincerely repent; for those weak in faith, that they may '
              'grow; and for us, that we not be led astray by the lies of the '
              'world.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Duhovna djeca i čistoća srca',
            'Spiritual children and purity of heart'),
        body: L10nText(
          'Padre Pio, ti si toliko volio svoju duhovnu djecu. Vodi nas svojim '
              'očeovskim zagovorom, isprosi nam milost čistoće i nevinosti da se '
              'odupremo slabostima tijela, svijeta i đavla, i da se u času smrti '
              'susretnemo s Gospodinom na vratima raja.',
          'Padre Pio, you loved your spiritual children so much. Guide us with '
              'your fatherly intercession, obtain for us the grace of purity '
              'and innocence to resist the weaknesses of the flesh, the world '
              'and the devil, and that at the hour of death we may meet the '
              'Lord at the gates of paradise.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Za Crkvu, zvanja i sakramente',
            'For the Church, vocations and the sacraments'),
        body: L10nText(
          'Padre Pio, ti si istinski volio Majku Crkvu. Moli Gospodara žetve da '
              'pošalje dovoljan broj radnika u vinograd — svetih svećenika, '
              'redovnika, redovnica i laika punih Duha Svetoga — i da svi '
              'ponovno shvatimo važnost svete ispovijedi i okupimo se oko '
              'euharistije.',
          'Padre Pio, you truly loved Mother Church. Pray to the Lord of the '
              'harvest to send a sufficient number of workers into his '
              'vineyard — holy priests, religious men and women, and laypeople '
              'full of the Holy Spirit — and that we may all grasp anew the '
              'importance of holy Confession and gather around the Eucharist.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'infant_jesus',
    title: L10nText(
      'Devetnica Djetetu Isusu',
      'Novena to the Infant Jesus',
    ),
    subtitle: L10nText(
      'devetnica iz svetišta u Pragu, tijekom cijele godine',
      'the novena from the shrine in Prague, for any time of year',
    ),
    description: L10nText(
      'Devetnica Djetetu Isusu koja je nastala u svetištu u Pragu i raširila se '
          'diljem svijeta. Moli se tijekom cijele godine, osobito u došašću, '
          'kad god želimo od Djeteta Isusa isprositi neku milost. Svaki dan '
          'završava zazivom, molitvom i litanijama Djetetu Isusu.',
      'The novena to the Infant Jesus that arose at the shrine in Prague and '
          'spread throughout the world. It may be prayed at any time of year, '
          'especially in Advent, whenever we wish to ask the Infant Jesus for '
          'a grace. Each day ends with an invocation, a prayer and the '
          'Litany to the Infant Jesus.',
    ),
    closing: L10nText(
      'Oče naš. Zdravo Marijo. Slava Ocu.\n'
          '\n'
          'ZAZIV\n'
          '\n'
          'Isuse, po svome svetom djetinjstvu udijeli mi milost za koju te sada '
          'molim (reci svoju nakanu), ako je u skladu s tvojom voljom i mojim '
          'dobrom. Ne gledaj na moju nedostojnost, nego na moju vjeru i svoje '
          'beskrajno milosrđe.\n'
          '\n'
          'Isuse, slatko sjećanje koje raduje srce, preslatka prisutnosti od koje '
          'nema ništa blažega ni radosnijega! Isuse, Sine Božji, nado onih koji se '
          'kaju, kako si samilostan prema onima koji te zazivaju, dobar prema '
          'onima koji te traže! Budi naša radost, ti koji si naša buduća nagrada; '
          'neka u tebi bude naša slava u vijeke vjekova.\n'
          '\n'
          'LITANIJE DJETETU ISUSU\n'
          '\n'
          '$_litanyInfantJesusHr\n'
          '\n'
          'Pomolimo se. Bože, koji si jedinorođenoga Sina svojega učinio '
          'Spasiteljem ljudskoga roda i predodredio da se zove Isus, udijeli nam '
          'milost da s onim čije ime častimo na zemlji budemo zauvijek u '
          'vječnosti. Po Kristu Gospodinu našem. Amen.',
      'Our Father. Hail Mary. Glory Be.\n'
          '\n'
          'INVOCATION\n'
          '\n'
          'Jesus, through your holy infancy grant me the grace for which I now '
          'ask you (state your intention), if it accords with your will and my '
          'good. Look not on my unworthiness, but on my faith and your infinite '
          'mercy.\n'
          '\n'
          'Jesus, sweet memory that gladdens the heart, sweetest presence than '
          'whom nothing is more blessed nor more joyful! Jesus, Son of God, hope '
          'of those who repent, how compassionate you are to those who call on '
          'you, how good to those who seek you! Be our joy, you who are our future '
          'reward; may our glory be in you for ever and ever.\n'
          '\n'
          'LITANY TO THE INFANT JESUS\n'
          '\n'
          '$_litanyInfantJesusEn\n'
          '\n'
          'Let us pray. O God, who made your only-begotten Son the Saviour of '
          'mankind and appointed that he should be called Jesus, grant us the '
          'grace that with him whose name we honour on earth we may be for ever '
          'in eternity. Through Christ our Lord. Amen.',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Pred tvojim nogama', 'Before your feet'),
        body: L10nText(
          'O Dijete Isuse, evo me pred tvojim nogama. Obraćam ti se, koji si '
              'sve, jer mi toliko treba tvoja pomoć. Pogledaj me samilosno, ti '
              'svemogući, i pomozi mi u mojoj potrebi.',
          'O Infant Jesus, here I am before your feet. I turn to you, who are '
              'all things, for I so much need your help. Look on me in mercy, '
              'you who are almighty, and help me in my need.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Sjaj božanstva', 'Splendour of divinity'),
        body: L10nText(
          'O sjaju nebeskoga Oca, na čijemu licu odsijeva svjetlo božanstva, '
              'duboko ti se klanjam i priznajem da si uistinu Sin Božji. '
              'Ponizno ti predajem cijelo svoje biće i molim da se nikada ne '
              'odijelim od tebe.',
          'O splendour of the heavenly Father, on whose face the light of '
              'divinity shines, I bow deeply before you and confess that you '
              'are truly the Son of God. Humbly I surrender my whole being to '
              'you and ask never to be separated from you.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Slatki osmijeh', 'The sweet smile'),
        body: L10nText(
          'O sveto Dijete Isuse, promatrajući tvoje lice ukrašeno slatkim '
              'osmijehom osjećam se prožet dubokim povjerenjem. Svemu se nadam '
              'od tvoje dobrote; obasjaj mene i moje drage osmijesima milosti.',
          'O holy Infant Jesus, looking upon your face adorned with a sweet '
              'smile, I feel filled with deep trust. I hope for everything from '
              'your goodness; shine upon me and my loved ones with smiles of grace.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Kraljuj u mome srcu', 'Reign in my heart'),
        body: L10nText(
          'O Dijete Isuse, ti okrunjeno, priznajem te za apsolutnoga Gospodara '
              'svojega. Ne želim više služiti grijehu ni svojim strastima. '
              'Kraljuj, Isuse, u ovomu siromašnom srcu i učini da bude tvoje '
              'zauvijek.',
          'O Infant Jesus, you crowned, I acknowledge you as my absolute Lord. '
              'I no longer wish to serve sin or my passions. Reign, Jesus, in '
              'this poor heart, and make it yours for ever.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Grimizni plašt', 'The crimson mantle'),
        body: L10nText(
          'Promatram te, slatki Spasitelju moj, obučena u grimizni plašt tvoje '
              'božanske odjeće, kao da je od krvi koju ćeš za mene proliti. '
              'Daj da odgovorim na tvoju žrtvu i ne odbijam trpjeti s tobom i '
              'za tebe kad mi pošalješ patnju.',
          'I behold you, my sweet Saviour, clothed in the crimson mantle of '
              'your divine garment, as if made of the blood you will shed for '
              'me. Grant that I answer your sacrifice and not refuse to suffer '
              'with you and for you when you send me suffering.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Svijet u tvojoj ruci', 'The world in your hand'),
        body: L10nText(
          'O preljubezno Dijete, promatrajući te kako u ruci pridržavaš '
              'svijet, moje se srce ispunja radošću: među bićima koja '
              'uzdržavaš sam sam i ja. Ti me vidiš i čuvaš svakoga časa. Bdij '
              'nada mnom i iziđi ususret mojim potrebama.',
          'O most lovable Infant, beholding you holding the world in your '
              'hand, my heart is filled with joy: among the beings you uphold '
              'am I myself. You see me and guard me at every hour. Watch over '
              'me and come to meet my many needs.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Križ na tvojim grudima', 'The cross on your chest'),
        body: L10nText(
          'Na tvojim grudima, Dijete Isuse, blista križ, znak našega '
              'otkupljenja. I ja imam svoj križ koji me, premda lagan, prečesto '
              'pritišće. Pomozi mi da ga plodonosno nosim; ti dobro znaš kako '
              'sam slab i krhak.',
          'Upon your chest, Infant Jesus, shines a cross, the sign of our '
              'redemption. I too have my cross which, though light, presses '
              'on me too often. Help me carry it fruitfully; you know well how '
              'weak and fragile I am.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Zlatno srce', 'The golden heart'),
        body: L10nText(
          'Na tvojim grudima, Isuse, skupa s križem vidim i malo zlatno srce, '
              'simbol tvoga zlatnoga Srca i beskrajne nježnosti. Ti si istinski '
              'prijatelj koji se velikodušno daruje. Prožmi i mene žarom svoje '
              'ljubavi i nauči me odgovarati na tvoju ljubav.',
          'Upon your chest, Jesus, together with the cross I see also a small '
              'golden heart, symbol of your golden Heart and infinite tenderness. '
              'You are a true friend who gives himself generously. Pierce me '
              'too with the flame of your love and teach me to answer your love.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Blagoslovna desnica', 'The blessing hand'),
        body: L10nText(
          'Tvoja desnica, veliki Mališane, koliko je blagoslova udijelila '
              'onima koji te zazivaju! Blagoslovi i mene, Dijete Isuse: moju '
              'dušu, moje tijelo i moje potrebe, i ispuni moje želje, da '
              'svakoga dana blagoslivljam tvoje sveto ime.',
          'Your right hand, great Little One, how many blessings has it '
              'bestowed on those who call on you! Bless me too, Infant Jesus: '
              'my soul, my body and my needs, and fulfil my desires, that '
              'every day I may bless your holy name.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'our_lady_of_health',
    title: L10nText(
      'Devetnica Gospi od Zdravlja',
      'Novena to Our Lady of Health',
    ),
    subtitle: L10nText(
      'za zdravlje duše i tijela, u Splitu i Dubrovniku',
      'for health of soul and body, at Split and Dubrovnik',
    ),
    description: L10nText(
      'U ovoj devetnici molimo Gospu od Zdravlja za sve svoje potrebe, osobito '
          'za zdravlje duše i tijela. Svaki dan izmoli njezinu krunicu i '
          'litanije, koji se nalaze na kraju dana.',
      'In this novena we ask Our Lady of Health for all our needs, especially '
          'for health of soul and body. Each day pray her chaplet and litany, '
          'which are given at the end of the day.',
    ),
    opening: L10nText(
      'O Marijo, Majko od Zdravlja, lijeku bolesnih, utoče grješnika i utjeho '
          'ugroženih, udijeli nam posebnu zaštitu u našim potrebama, kako si '
          'obećala svojoj djeci. Pouzdajući se u beskrajnu milost tvoga Sina '
          'Isusa Krista, molim te: izmoli za mene od Boga milost za koju te '
          'molim kroz ovih devet dana (navedi svoje potrebe).',
      'O Mary, Mother of Health, remedy of the sick, refuge of sinners and '
          'consolation of the afflicted, grant us your special protection in '
          'our needs, as you promised your children. Trusting in the infinite '
          'mercy of your Son Jesus Christ, I ask you: obtain for me from God '
          'the grace for which I ask you through these nine days (state your needs).',
    ),
    closing: L10nText(
      'KRUNICA MAJCI OD ZDRAVLJA\n'
          '\n'
          'Na križ: Vjerovanje.\n'
          'Na veliko zrno: O Marijo, bez grijeha istočnoga začeta, učini nas '
          'djecom svjetla i podari nam zdravlje duše i tijela. Amen.\n'
          'Na svako malo zrno: Čudotvorna Majko od Zdravlja, krotka i ponizna '
          'srca, daj da slijedimo tvoje vrline.\n'
          '\n'
          'Završna molitva krunice: O Gospodo moja, sveta Marijo, čudotvorna '
          'Gospe od Zdravlja, tvojoj blagoslovljenoj zaštiti i posebnoj skrbi '
          'preporučujem danas i uvijek svoju dušu, tijelo, sve što imam i '
          'posjedujem, a posebno kraj svoga života; sve na slavu Isusovu i '
          'spasenje moje duše. Amen.\n'
          '\n'
          'LITANIJE GOSPI OD ZDRAVLJA\n'
          '\n'
          '$_litanyOurLadyOfHealthHr',
      'CHAPLET TO OUR LADY OF HEALTH\n'
          '\n'
          'On the cross: The Creed.\n'
          'On the large bead: O Mary, conceived without original sin, make us '
          'children of light and grant us health of soul and body. Amen.\n'
          'On each small bead: Miraculous Mother of Health, meek and humble of '
          'heart, grant that we may follow your virtues.\n'
          '\n'
          'Concluding prayer of the chaplet: O my Lady, holy Mary, miraculous '
          'Our Lady of Health, to your blessed protection and special care I '
          'commend today and always my soul, my body, all that I have and '
          'possess, and especially the end of my life; all for the glory of Jesus '
          'and the salvation of my soul. Amen.\n'
          '\n'
          'LITANY TO OUR LADY OF HEALTH\n'
          '\n'
          '$_litanyOurLadyOfHealthEn',
    ),
    days: [
      NovenaDayData(
        theme: L10nText('Za Crkvu i pastire', 'For the Church and its pastors'),
        body: L10nText(
          'O Marijo, Bezgrešna Djevice i Majko Božja, pokaži nam Isusa i vodi '
              'nas k njegovu božanskom Srcu, jer gdje je Krist, tu je istina, '
              'svjetlo i život. Izmoli zagovor za putujuću Crkvu: za Svetoga '
              'Oca Papu, kardinale, biskupe i svećenike, redovnike i laike, i '
              'izmoli svima zdravlje duše i tijela.',
          'O Mary, Immaculate Virgin and Mother of God, show us Jesus and '
              'lead us to his divine Heart, for where Christ is, there are '
              'truth, light and life. Obtain your intercession for the Church '
              'on her journey: for the Holy Father the Pope, cardinals, '
              'bishops and priests, religious and laity, and ask for all the '
              'health of soul and body.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Za nevjernike i lutajuće', 'For unbelievers and wanderers'),
        body: L10nText(
          'Sveta Marijo, bez grijeha začeta, ti si nam rodila Krista, Božje '
              'svjetlo, da ukloni tamu grijeha na zemlji. Vodi nas svome '
              'božanskom Sinu, koji nije donio oslobođenje od križa, nego po '
              'križu, i izmoli milost obraćenja nevjernicima, lutajućima u '
              'vjeri i grješnicima.',
          'Holy Mary, conceived without sin, you bore us Christ, the light of '
              'God, to remove the darkness of sin from the earth. Lead us to '
              'your divine Son, who brought liberation not from the Cross but '
              'through the Cross, and obtain the grace of conversion for '
              'unbelievers, wanderers in faith and sinners.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Posveta tvome Srcu', 'Entrustment to your Heart'),
        body: L10nText(
          'Bezgrješno začeta Djevice, Kraljice neba i zemlje, svrni svoje '
              'milostive oči na nas i budi uz nas u borbi s moćima tame. '
              'Predajem ti i posvećujem svoju dušu i preporučam ti sve svoje '
              'drage i mile; uzmi nas kao svoju djecu i vodi k izvoru vječne '
              'radosti, Kristu, svome božanskom Sinu.',
          'Immaculately conceived Virgin, Queen of heaven and earth, turn '
              'your merciful eyes upon us and be with us in the struggle with '
              'the powers of darkness. I entrust and consecrate to you my soul '
              'and commend to you all my loved ones; take us as your children '
              'and lead us to the source of eternal joy, Christ, your divine Son.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Otvori vrata srca', 'Open the door of the heart'),
        body: L10nText(
          'O Marijo, suncem zaogrnuta i zvijezdama okrunjena, vodi nas k svome '
              'božanskom Sinu, koji nas je ljubio u poniznosti rođenja, u '
              'predanju na križu i u hostiji. Dopusti da širom otvorimo svoja '
              'srca Kristu koji stoji na vratima i kuca.',
          'O Mary, clothed with the sun and crowned with stars, lead us to '
              'your divine Son, who loved us in the humility of his birth, in '
              'his surrender on the Cross and in the Host. Let us open our '
              'hearts wide to Christ, who stands at the door and knocks.',
        ),
      ),
      NovenaDayData(
        theme:
            L10nText('Za bolesne i pokojne', 'For the sick and the departed'),
        body: L10nText(
          'Sveta Marijo, Majko Zdravlja, ti pomažeš sve koji te puni '
              'pouzdanja zazivaju: slijepi gledaju, hromi hodaju, nijemi '
              'govore, gluhi čuju, a bolesni bez nade nalaze ozdravljenje. '
              'Oslobodi nas opasnosti tijela i duše, budi uz nas u času smrti '
              'i sjeti se onih na koje nitko više ne misli.',
          'Holy Mary, Mother of Health, you help all who call on you with '
              'trust: the blind see, the lame walk, the mute speak, the deaf '
              'hear, and the sick without hope find healing. Free us from '
              'dangers of body and soul, be with us at the hour of death, and '
              'remember those whom no one remembers any longer.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Za majke i obitelji u patnji',
            'For mothers and suffering families'),
        body: L10nText(
          'Sveta Marijo, Kraljice svete Krunice, svrni svoje milostive oči na '
              'nas. Tvojem majčinskom Srcu povjeravamo sve majke, bolesne i '
              'nemoćne, supružnike u teškim brakovima, djecu razvedenih '
              'obitelji, dužnike, nezaposlene i zatvorenike. Budi uz nas u '
              'svim našim potrebama.',
          'Holy Mary, Queen of the Holy Rosary, turn your merciful eyes upon '
              'us. To your maternal Heart we entrust all mothers, the sick and '
              'helpless, spouses in difficult marriages, children of divorced '
              'families, debtors, the unemployed and prisoners. Be with us in '
              'all our needs.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Za svećenike i nova zvanja', 'For priests and new vocations'),
        body: L10nText(
          'Sveta Marijo, zagovornice i Pomoćnice naša, u svoje svete ruke '
              'stavljamo sve što nam je povjereno. Sačuvaj svećenike, sluge '
              'tvoga božanskog Sina, u okrilju svoga Bezgrješnoga Srca, da '
              'njihove ruke ostanu bezgrešne dok svakodnevno dotiču sveto '
              'Tijelo tvoga Sina, i izmoli nam još svetih svećenika i obitelji.',
          'Holy Mary, our advocate and Helper, into your holy hands we place '
              'all that has been entrusted to us. Preserve priests, servants '
              'of your divine Son, in the shelter of your Immaculate Heart, '
              'that their hands may remain sinless as they daily touch the '
              'holy Body of your Son, and obtain for us more holy priests and families.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Spomeni se, o mila Djevice', 'Remember, O gracious Virgin'),
        body: L10nText(
          'Spomeni se, o mila Djevice Marijo, da se još nije čulo da je tko '
              'pobjegao pod tvoju zaštitu, tvoju pomoć zamolio i tvoj zagovor '
              'tražio, a da je od tebe ostavljen bio. Takvim pouzdanjem '
              'potaknuti žurimo k tebi i molimo: rasprotri svoju zaštitu nad '
              'svima koji tjelesno i duševno pate i udijeli nam milost za '
              'koju te molimo.',
          'Remember, O most gracious Virgin Mary, that never was it known '
              'that anyone who fled to your protection, implored your help, '
              'or sought your intercession was left unaided. Inspired by this '
              'confidence, we hasten to you and pray: spread your protection '
              'over all who suffer in body and soul, and grant us the grace '
              'for which we ask you.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('U času smrti naše', 'At the hour of our death'),
        body: L10nText(
          'O Marijo od Zdravlja, Zdravlje bolesnih, Utočište grješnika, '
              'Utjeho ugroženih, budi uz nas u gorkim trenucima života i ne '
              'napusti nas u času naše smrti. Izmoli nam potpuno pokajanje, '
              'iskreno obraćenje i oproštenje grijeha i vodi nas k Isusu, '
              'koji je rekao: Ja sam trs, vi ste mladice.',
          'O Mary of Health, Health of the sick, Refuge of sinners, '
              'Consolation of the afflicted, be with us in the bitter moments '
              'of life and forsake us not at the hour of our death. Obtain for '
              'us complete repentance, sincere conversion and forgiveness of '
              'sins, and lead us to Jesus, who said: I am the vine, you are '
              'the branches.',
        ),
      ),
    ],
  ),
  NovenaData(
    id: 'assumption',
    title: L10nText(
      'Devetnica Velikoj Gospi',
      'Novena to Our Lady of the Assumption',
    ),
    subtitle: L10nText(
      'od 6. do 14. kolovoza, s devet korova anđeoskih',
      'from 6 to 14 August, with the nine choirs of angels',
    ),
    description: L10nText(
      'Devetnica Velikoj Gospi moli se od 6. do 14. kolovoza. Svaki dan '
          'započinje zazivom Duhu Svetomu i himnom, donosi kratku molitvu uz '
          'jedan od devet korova anđeoskih, a završava antifonom, molitvom '
          'Blagoslovljen onaj čas i Lauretanskim litanijama.',
      'The Novena to Our Lady of the Assumption is prayed from 6 to 14 '
          'August. Each day begins with an invocation to the Holy Spirit and '
          'a hymn, brings a short prayer with one of the nine choirs of '
          'angels, and ends with the antiphon, the Blessed hour prayer and '
          'the Litany of Loreto.',
    ),
    opening: L10nText(
      'Dođi, Duše Sveti, napuni srca svojih vjernih i oganj svoje ljubavi '
          'užeži u njima. Pošalji Duha svojega i postat će. I obnovit ćeš lice '
          'zemlje.\n'
          '\n'
          'Pomolimo se: Bože, koji si svjetlošću Duha Svetoga poučio srca '
          'vjernih, daj da u tom istom Duhu što je pravo mislimo i njegovoj se '
          'utjesi vazda radujemo. Po Kristu Gospodinu našem. Amen.\n'
          '\n'
          'Rajska kruno, rajska slavo,\n'
          'Anđelska Gospo, zdravo!\n'
          'Ti si korijen, ti si vrata,\n'
          'S kojih sinu svjetlost zlata.\n'
          '\n'
          'Ti si ljiljan djevicanstva,\n'
          'Ti si dika čovječanstva.\n'
          'Zdravo puna svih milina,\n'
          'Moli za nas svoga Sina.',
      'Come, Holy Spirit, fill the hearts of your faithful and kindle in '
          'them the fire of your love. Send forth your Spirit, and they shall be '
          'created. And you shall renew the face of the earth.\n'
          '\n'
          'Let us pray: O God, by the light of the Holy Spirit you have taught '
          'the hearts of the faithful; grant that in the same Spirit we may think '
          'what is right and always rejoice in his consolation. Through Christ '
          'our Lord. Amen.\n'
          '\n'
          'Crown of paradise, glory of paradise,\n'
          'heavenly Lady, hail!\n'
          'You are the root, you are the gate\n'
          'from whom golden light shines forth.\n'
          '\n'
          'You are the lily of virginity,\n'
          'you are the pride of mankind.\n'
          'Hail, full of every grace;\n'
          'pray for us to your Son.',
    ),
    closing: L10nText(
      'Zdravo Marijo.\n'
          '\n'
          'Uzvišena je bila sveta Bogorodica nad korove anđeoske i na slavu '
          'kraljevstva nebeskoga.\n'
          '\n'
          'Pomolimo se. Svemogući vječni Bože, koji si Blaženu Djevicu Mariju '
          'čudesno primio u kraljevstvo nebesko, dopusti milostivo da i mi po '
          'njezinu zagovoru i zaslugama sretno dospijemo u ono neizrecivo veselje '
          'gdje se ta uzvišena Majka s tobom zajedno veseli. Po Kristu Gospodinu '
          'našem. Amen.\n'
          '\n'
          'Blagoslovljen onaj čas, o Marijo, kad te je ljubezni Sin tvoj pozvao '
          'na nebesa.\n'
          'Blagoslovljen onaj čas, o Marijo, kad su te anđeli uznesli na nebesa.\n'
          'Blagoslovljen onaj čas, o Marijo, kad te sav dvor nebeski okruni na '
          'nebesima.\n'
          'Blagoslovljen onaj čas, o Marijo, kad si s tolikom slavom primljena na '
          'nebesa.\n'
          'Blagoslovljen onaj čas, o Marijo, kad si stavljena zdesna Sinu svojemu '
          'na nebesima.\n'
          'Blagoslovljen onaj čas, o Marijo, kad si s tolikim slavljem okrunjena '
          'na nebesima.\n'
          'Blagoslovljen onaj čas, o Marijo, kad si proglašena kćeri, majkom i '
          'zaručnicom Božjom na nebesima.\n'
          'Blagoslovljen onaj čas, o Marijo, kad si proglašena Kraljicom svega '
          'dvora nebeskoga.\n'
          'Blagoslovljen onaj čas, o Marijo, kad su ti se poklonili svi anđeli i '
          'sveci na nebesima.\n'
          'Blagoslovljen onaj čas, o Marijo, kad si određena za našu zaštitnicu '
          'na nebesima.\n'
          'Blagoslovljen onaj čas, o Marijo, kad si počela moliti za nas na '
          'nebesima.\n'
          'Blagoslovljen onaj čas, o Marijo, kad ćeš nas sve milostivo primiti '
          'na nebesa. Amen.\n'
          '\n'
          'LITANIJE BLAŽENOJ DJEVICI MARIJI\n'
          '\n'
          '$_loretoLitanyHr',
      'Hail Mary.\n'
          '\n'
          'Exalted was the holy Mother of God above the choirs of angels and '
          'to the glory of the heavenly kingdom.\n'
          '\n'
          'Let us pray. Almighty and everlasting God, who wonderfully took the '
          'Blessed Virgin Mary into the heavenly kingdom, mercifully grant that '
          'we too, by her intercession and merits, may happily reach that '
          'unspeakable joy where that exalted Mother rejoices with you. Through '
          'Christ our Lord. Amen.\n'
          '\n'
          'Blessed be the hour, O Mary, when your loving Son called you to heaven.\n'
          'Blessed be the hour, O Mary, when the angels carried you up to heaven.\n'
          'Blessed be the hour, O Mary, when the whole heavenly court crowned '
          'you in heaven.\n'
          'Blessed be the hour, O Mary, when you were received into heaven with '
          'such glory.\n'
          'Blessed be the hour, O Mary, when you were placed at the right hand '
          'of your Son in heaven.\n'
          'Blessed be the hour, O Mary, when you were crowned in heaven with '
          'such solemnity.\n'
          'Blessed be the hour, O Mary, when you were proclaimed daughter, '
          'mother and spouse of God in heaven.\n'
          'Blessed be the hour, O Mary, when you were proclaimed Queen of the '
          'whole heavenly court.\n'
          'Blessed be the hour, O Mary, when all the angels and saints bowed '
          'before you in heaven.\n'
          'Blessed be the hour, O Mary, when you were appointed our protectress '
          'in heaven.\n'
          'Blessed be the hour, O Mary, when you began to pray for us in heaven.\n'
          'Blessed be the hour, O Mary, when you will mercifully receive us all '
          'into heaven. Amen.\n'
          '\n'
          'LITANY OF THE BLESSED VIRGIN MARY\n'
          '\n'
          '$_loretoLitanyEn',
    ),
    days: [
      NovenaDayData(
        theme: L10nText(
            'Prvi kor: čežnja za nebom', 'First choir: longing for heaven'),
        body: L10nText(
          'O presveta Djevice, koja si cijeloga života težila za blaženim '
              'gledanjem i uživanjem lica Božjega, oslobodi nas taštih želja '
              'za prolaznim blagom ovoga svijeta, da zajedno s prvim korom '
              'anđeoskim slavimo tvoje uznesenje.',
          'O most holy Virgin, who all your life longed for the blessed vision '
              'and enjoyment of the face of God, free us from vain desires for '
              'the passing goods of this world, that together with the first '
              'choir of angels we may celebrate your Assumption.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Drugi kor: s apostolima u smrti',
            'Second choir: with the apostles at her death'),
        body: L10nText(
          'O slavna Djevice, koja si na svoju najveću utjehu zavrijedila '
              'umrijeti u nazočnosti apostola i svetaca, izmoli nam kod Boga '
              'milost da naši sveti zagovornici budu uz nas kad nam se duša '
              'bude dijelila od tijela.',
          'O glorious Virgin, who to your greatest consolation deserved to '
              'die in the presence of the apostles and saints, obtain for us '
              'from God the grace that our holy intercessors be with us when '
              'our soul is parted from the body.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Treći kor: oganj ljubavi', 'Third choir: the fire of love'),
        body: L10nText(
          'O Marijo, najsretnija među djevicama, koja si na odlasku s ovoga '
              'svijeta posvjedočila kako je velik bio oganj ljubavi koji je '
              'vazda gorio u tvome srcu: izmoli nam iskru onoga nebeskoga '
              'ognja kojim je izgarala tvoja duša.',
          'O Mary, happiest among virgins, who at your departure from this '
              'world truly bore witness how great was the fire of love that '
              'ever burned in your heart: obtain for us a spark of that '
              'heavenly fire of love with which your soul burned.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Četvrti kor: čistoća i sjaj', 'Fourth choir: purity and radiance'),
        body: L10nText(
          'Uzore nevinosti, koja si zbog svoje djevičanske čistoće zavrijedila '
              'da tvoje mrtvo tijelo zasja nebeskim sjajem i veličanstvom: '
              'izmoli nam milost da vazda od sebe odbijamo napast nečistoga '
              'duha.',
          'Model of innocence, who because of your virginal purity deserved '
              'that your lifeless body shine with heavenly radiance and '
              'majesty: obtain for us the grace ever to repel the temptation '
              'of the unclean spirit.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Peti kor: poniznost', 'Fifth choir: humility'),
        body: L10nText(
          'O uzvišena Djevice, koja si zbog svoje poniznosti i divnih kreposti '
              'proslavljena jasnoćom svoga uskrsnoga tijela, pomozi nam '
              'osloboditi se svake grješne navike, iskorijeniti samoljublje i '
              'svoje srce okititi svetom poniznošću.',
          'O exalted Virgin, who because of your humility and wonderful '
              'virtues were glorified by the radiance of your risen body, help '
              'us free ourselves from every sinful habit, uproot self-love, '
              'and adorn our heart and soul with holy humility.',
        ),
      ),
      NovenaDayData(
        theme: L10nText('Šesti kor: anđeli i čuvar',
            'Sixth choir: angels and the guardian'),
        body: L10nText(
          'O prejasna Kraljice, koju su u nebo pratili svi korovi anđeoski, '
              'izmoli nam od Boga mudrost i odlučnost da vazda sretno odbijemo '
              'neprijatelja duša naših. Pomozi nam vjerno slijediti opomene '
              'anđela čuvara koji nas ravnaju i vode.',
          'O most radiant Queen, whom all the choirs of angels accompanied '
              'into heaven, obtain for us from God wisdom and resolve ever '
              'happily to repel the enemy of our souls. Help us faithfully '
              'follow the promptings of the guardian angel who directs and '
              'leads us.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Sedmi kor: Kraljica neba', 'Seventh choir: Queen of heaven'),
        body: L10nText(
          'O uzvišena Majko, Kraljice neba, tvoje je dostojanstvo toliko da si '
              'u nebu prva iza Presvetoga Trojstva. Udostoj se primiti nas za '
              'sluge svoje i izmoli nam od Boga milost da vazda radosno i '
              'vjerno vršimo njegove zapovijedi.',
          'O exalted Mother, Queen of heaven, your dignity is so great that '
              'in heaven you are first after the Most Holy Trinity. Deign to '
              'receive us as your servants and obtain for us from God the '
              'grace ever joyfully and faithfully to keep his commandments.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Osmi kor: kruna nebeska', 'Eighth choir: the heavenly crown'),
        body: L10nText(
          'O preslavna Kraljice, tebe je u nebu okrunio tvoj božanski Sin '
              'presjajnom krunom. Pomozi nam da i mi čistom dušom i čistim '
              'srcem zavrijedimo krunu nebesku i sjedinimo svoje štovanje s '
              'hvalom nebesnika radi tvoga krunjenja.',
          'O most glorious Queen, your divine Son crowned you in heaven with '
              'a most radiant crown. Help us also, with pure soul and pure '
              'heart, to deserve the heavenly crown, and join our worship '
              'with the praise of the court of heaven for your coronation.',
        ),
      ),
      NovenaDayData(
        theme: L10nText(
            'Deveti kor: moćna zaštitnica', 'Ninth choir: mighty protectress'),
        body: L10nText(
          'O Marijo, naša moćna zaštitnice i slavna zagovornice ljudskoga '
              'roda, izbavi nas iz ruku paklenoga neprijatelja i čuvaj nas kao '
              'vlasništvo našega Boga i Gospodina. S najvećim poštovanjem '
              'slavimo svoju nebesku Kraljicu, uznesenu na nebo.',
          'O Mary, our mighty protectress and glorious advocate of mankind, '
              'deliver us from the hands of the hellish enemy and keep us as '
              'the possession of our God and Lord. With the greatest reverence '
              'we celebrate our heavenly Queen, assumed into heaven.',
        ),
      ),
    ],
  ),
];
