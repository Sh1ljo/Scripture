part of 'church_calendar.dart';

// Original texts written for this app, in Croatian and English.

/// Days that move with Easter, keyed by their distance from Easter Sunday.
const _fromEaster = <int, ChurchFeast>{
  -46: ChurchFeast(
    id: 'ash_wednesday',
    rank: FeastRank.observance,
    name: L10nText('Pepelnica', 'Ash Wednesday'),
    about: L10nText(
      'Počinje korizma, četrdeset dana priprave za Uskrs. Vjernici primaju pepeo kao znak pokore, a dan je posta i nemrsa.',
      'Lent begins, forty days of preparation for Easter. The faithful receive ashes as a sign of repentance, and it is a day of fasting and abstinence.',
    ),
  ),
  -7: ChurchFeast(
    id: 'palm_sunday',
    rank: FeastRank.solemnity,
    name: L10nText('Cvjetnica', 'Palm Sunday'),
    about: L10nText(
      'Spomen Isusova ulaska u Jeruzalem. Blagoslivljaju se grančice, čita se Muka i počinje Veliki tjedan.',
      'The entry of Jesus into Jerusalem. Branches are blessed, the Passion is read and Holy Week begins.',
    ),
  ),
  -3: ChurchFeast(
    id: 'holy_thursday',
    rank: FeastRank.solemnity,
    name: L10nText('Veliki četvrtak', 'Holy Thursday'),
    about: L10nText(
      'Spomen Posljednje večere, na kojoj je Isus ustanovio euharistiju i svećenstvo te učenicima oprao noge.',
      'The Last Supper, where Jesus gave us the Eucharist and the priesthood and washed the feet of his disciples.',
    ),
  ),
  -2: ChurchFeast(
    id: 'good_friday',
    rank: FeastRank.solemnity,
    name: L10nText('Veliki petak', 'Good Friday'),
    about: L10nText(
      'Dan Isusove muke i smrti na križu. Ne slavi se misa; vjernici časte križ, poste i ne jedu mesa.',
      'The day of the passion and death of Jesus on the cross. No Mass is said; the faithful venerate the cross, fast and abstain from meat.',
    ),
  ),
  -1: ChurchFeast(
    id: 'holy_saturday',
    rank: FeastRank.solemnity,
    name: L10nText('Velika subota', 'Holy Saturday'),
    about: L10nText(
      'Crkva u tišini bdije uz Gospodinov grob. Navečer počinje Vazmeno bdijenje s blagoslovom ognja i vode.',
      'The Church waits in silence at the tomb of the Lord. In the evening the Easter Vigil begins with the blessing of fire and water.',
    ),
  ),
  0: ChurchFeast(
    id: 'easter',
    rank: FeastRank.solemnity,
    name: L10nText('Uskrs', 'Easter Sunday'),
    about: L10nText(
      'Isus je uskrsnuo od mrtvih. To je najveći kršćanski blagdan i temelj vjere.',
      'Jesus is risen from the dead. This is the greatest Christian feast and the foundation of the faith.',
    ),
  ),
  1: ChurchFeast(
    id: 'easter_monday',
    rank: FeastRank.observance,
    name: L10nText('Uskrsni ponedjeljak', 'Easter Monday'),
    about: L10nText(
      'Nastavak uskrsnog slavlja. Spominju se susreti Uskrsloga s onima koji su ga tražili.',
      'The joy of Easter goes on, remembering how the risen Lord met those who were looking for him.',
    ),
  ),
  7: ChurchFeast(
    id: 'divine_mercy',
    rank: FeastRank.solemnity,
    name: L10nText('Nedjelja Božjega milosrđa', 'Divine Mercy Sunday'),
    about: L10nText(
      'Druga vazmena nedjelja. Slavi se milosrđe Božje, a čita se o Isusovu ukazanju apostolu Tomi.',
      'The second Sunday of Easter celebrates the mercy of God; the Gospel tells how Jesus appeared to Thomas.',
    ),
  ),
  42: ChurchFeast(
    id: 'ascension',
    rank: FeastRank.solemnity,
    name: L10nText('Uzašašće Gospodinovo (Spasovo)', 'Ascension of the Lord'),
    about: L10nText(
      'Uskrsli Isus uzlazi k Ocu i šalje učenike da naviještaju evanđelje. U Hrvatskoj se slavi u sedmu vazmenu nedjelju.',
      'The risen Jesus ascends to the Father and sends his disciples to preach the Gospel. In Croatia it is kept on the seventh Sunday of Easter.',
    ),
  ),
  49: ChurchFeast(
    id: 'pentecost',
    rank: FeastRank.solemnity,
    name: L10nText('Duhovi', 'Pentecost'),
    about: L10nText(
      'Duh Sveti silazi na apostole pedeseti dan po Uskrsu. Smatra se rođendanom Crkve i završava uskrsno vrijeme.',
      'The Holy Spirit comes down on the apostles on the fiftieth day of Easter. It is called the birthday of the Church and closes the Easter season.',
    ),
  ),
  50: ChurchFeast(
    id: 'mary_mother_of_church',
    rank: FeastRank.memorial,
    name: L10nText('Blažena Djevica Marija, Majka Crkve', 'Mary, Mother of the Church'),
    about: L10nText(
      'Dan poslije Duhova časti se Marija kao majka svih vjernika, koja je s apostolima molila za dar Duha.',
      'The day after Pentecost honours Mary as mother of all believers, who prayed with the apostles for the gift of the Spirit.',
    ),
  ),
  56: ChurchFeast(
    id: 'trinity',
    rank: FeastRank.solemnity,
    name: L10nText('Presveto Trojstvo', 'Trinity Sunday'),
    about: L10nText(
      'Slavi se jedan Bog u tri osobe: Otac, Sin i Duh Sveti.',
      'One God in three persons: the Father, the Son and the Holy Spirit.',
    ),
  ),
  60: ChurchFeast(
    id: 'corpus_christi',
    rank: FeastRank.solemnity,
    name: L10nText('Tijelovo', 'Corpus Christi'),
    about: L10nText(
      'Svetkovina Tijela i Krvi Kristove. U procesijama se Presveti Oltarski Sakrament nosi ulicama.',
      'The solemnity of the Body and Blood of Christ, when the Blessed Sacrament is carried in procession through the streets.',
    ),
  ),
  68: ChurchFeast(
    id: 'sacred_heart',
    rank: FeastRank.solemnity,
    name: L10nText('Presveto Srce Isusovo', 'Sacred Heart of Jesus'),
    about: L10nText(
      'Časti se Kristova ljubav prema ljudima, čiji je znak njegovo probodeno Srce.',
      'The love of Christ for humanity, shown in his pierced Heart.',
    ),
  ),
  69: ChurchFeast(
    id: 'immaculate_heart',
    rank: FeastRank.memorial,
    name: L10nText('Bezgrješno Srce Marijino', 'Immaculate Heart of Mary'),
    about: L10nText(
      'Spomen Marijina srca, koje je čuvalo Božju riječ i ljubilo bez zadrške.',
      'The heart of Mary, which treasured the word of God and loved without reserve.',
    ),
  ),
};

const _firstAdvent = ChurchFeast(
  id: 'advent_first',
  rank: FeastRank.observance,
  name: L10nText('Prva nedjelja došašća', 'First Sunday of Advent'),
  about: L10nText(
    'Počinje nova crkvena godina i vrijeme iščekivanja Božića. Na vijencu se pali prva svijeća.',
    'A new Church year begins, a time of waiting for Christmas. The first candle of the wreath is lit.',
  ),
);

const _christTheKing = ChurchFeast(
  id: 'christ_the_king',
  rank: FeastRank.solemnity,
  name: L10nText('Krist Kralj', 'Christ the King'),
  about: L10nText(
    'Posljednja nedjelja crkvene godine slavi Krista kao kralja istine, pravde i mira.',
    'The last Sunday of the Church year honours Christ as king of truth, justice and peace.',
  ),
);

const _baptism = ChurchFeast(
  id: 'baptism_of_the_lord',
  rank: FeastRank.feast,
  name: L10nText('Krštenje Gospodinovo', 'Baptism of the Lord'),
  about: L10nText(
    'Ivan krsti Isusa na Jordanu, a Otac ga objavljuje kao ljubljenog Sina. Time završava božićno vrijeme.',
    'John baptizes Jesus in the Jordan and the Father names him his beloved Son. The Christmas season ends here.',
  ),
);

const _holyFamily = ChurchFeast(
  id: 'holy_family',
  rank: FeastRank.feast,
  name: L10nText('Sveta Obitelj', 'The Holy Family'),
  about: L10nText(
    'Isus, Marija i Josip uzor su obiteljima: u ljubavi, strpljivosti i povjerenju u Boga.',
    'Jesus, Mary and Joseph are a model for families in love, patience and trust in God.',
  ),
);

typedef _Fixed = ({int month, int day, ChurchFeast feast});

const _fixed = <_Fixed>[
  (
    month: 1,
    day: 1,
    feast: ChurchFeast(
      id: 'mother_of_god',
      rank: FeastRank.solemnity,
      name: L10nText('Marija Bogorodica', 'Mary, Mother of God'),
      about: L10nText(
        'Osmi dan Božića i početak građanske godine. Časti se Marija kao Majka Božja, a moli se i za mir u svijetu.',
        'The eighth day of Christmas and the first of the year. Mary is honoured as Mother of God, and the Church prays for peace.',
      ),
    ),
  ),
  (
    month: 1,
    day: 6,
    feast: ChurchFeast(
      id: 'epiphany',
      rank: FeastRank.solemnity,
      name: L10nText('Bogojavljenje (Sveta tri kralja)', 'Epiphany'),
      about: L10nText(
        'Mudraci s Istoka dolaze pokloniti se Djetetu: Krist se objavljuje svim narodima.',
        'Wise men from the East come to adore the Child: Christ is shown to all nations.',
      ),
    ),
  ),
  (
    month: 1,
    day: 17,
    feast: ChurchFeast(
      id: 'anthony_abbot',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Antun, opat', 'St Anthony, Abbot'),
      about: L10nText(
        'Egipatski pustinjak iz 3. i 4. stoljeća, otac kršćanskog monaštva.',
        'An Egyptian hermit of the third and fourth centuries, father of Christian monks.',
      ),
    ),
  ),
  (
    month: 1,
    day: 25,
    feast: ChurchFeast(
      id: 'conversion_of_paul',
      rank: FeastRank.feast,
      name: L10nText('Obraćenje sv. Pavla', 'Conversion of St Paul'),
      about: L10nText(
        'Progonitelj Savao na putu u Damask susreće Krista i postaje apostol naroda.',
        'Saul the persecutor meets Christ on the road to Damascus and becomes the apostle to the nations.',
      ),
    ),
  ),
  (
    month: 1,
    day: 31,
    feast: ChurchFeast(
      id: 'john_bosco',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Ivan Bosco', 'St John Bosco'),
      about: L10nText(
        'Talijanski svećenik koji je život posvetio siromašnoj mladeži i osnovao salezijance.',
        'An Italian priest who gave his life to poor young people and founded the Salesians.',
      ),
    ),
  ),
  (
    month: 2,
    day: 2,
    feast: ChurchFeast(
      id: 'presentation',
      rank: FeastRank.feast,
      name: L10nText('Svijećnica (Prikazanje Gospodinovo)', 'Presentation of the Lord (Candlemas)'),
      about: L10nText(
        'Marija i Josip donose Isusa u hram, gdje ga starac Šimun naziva svjetlom naroda. Blagoslivljaju se svijeće.',
        'Mary and Joseph bring Jesus to the Temple, where Simeon calls him a light to the nations. Candles are blessed.',
      ),
    ),
  ),
  (
    month: 2,
    day: 3,
    feast: ChurchFeast(
      id: 'blaise',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Vlaho', 'St Blaise'),
      about: L10nText(
        'Biskup i mučenik, zaštitnik Dubrovnika. Na ovaj se dan blagoslivljaju grla.',
        'Bishop and martyr, patron of Dubrovnik. Throats are blessed on his day.',
      ),
    ),
  ),
  (
    month: 2,
    day: 10,
    feast: ChurchFeast(
      id: 'stepinac',
      rank: FeastRank.memorial,
      name: L10nText('Bl. Alojzije Stepinac', 'Blessed Aloysius Stepinac'),
      about: L10nText(
        'Zagrebački nadbiskup i kardinal koji je u progonstvu ostao vjeran Crkvi. Umro je 1960., a blaženim je proglašen 1998.',
        'Archbishop of Zagreb and cardinal who stayed faithful to the Church under persecution. He died in 1960 and was beatified in 1998.',
      ),
    ),
  ),
  (
    month: 2,
    day: 11,
    feast: ChurchFeast(
      id: 'lourdes',
      rank: FeastRank.memorial,
      name: L10nText('Gospa Lurdska', 'Our Lady of Lourdes'),
      about: L10nText(
        'Spomen ukazanja Gospe Bernardici 1858. godine. Ujedno je Svjetski dan bolesnika.',
        'The apparitions of Our Lady to Bernadette in 1858. It is also the World Day of the Sick.',
      ),
    ),
  ),
  (
    month: 2,
    day: 14,
    feast: ChurchFeast(
      id: 'valentine',
      rank: FeastRank.observance,
      name: L10nText('Sv. Valentin', 'St Valentine'),
      about: L10nText(
        'Mučenik iz rimskog doba, kojega predaja veže uz zaljubljene.',
        'A martyr of Roman times whom custom links with those in love.',
      ),
    ),
  ),
  (
    month: 3,
    day: 19,
    feast: ChurchFeast(
      id: 'joseph',
      rank: FeastRank.solemnity,
      name: L10nText('Sv. Josip', 'St Joseph'),
      about: L10nText(
        'Zaručnik Blažene Djevice Marije, Isusov skrbnik i zaštitnik hrvatskoga naroda.',
        'Husband of the Blessed Virgin Mary, guardian of Jesus and patron of the Croatian people.',
      ),
    ),
  ),
  (
    month: 3,
    day: 25,
    feast: ChurchFeast(
      id: 'annunciation',
      rank: FeastRank.solemnity,
      name: L10nText('Navještenje Gospodinovo (Blagovijest)', 'The Annunciation'),
      about: L10nText(
        'Anđeo Gabriel navješćuje Mariji da će roditi Spasitelja, a ona odgovara: „Neka mi bude po tvojoj riječi.“',
        'The angel Gabriel tells Mary she will bear the Saviour, and she answers: let it be done to me according to your word.',
      ),
    ),
  ),
  (
    month: 4,
    day: 23,
    feast: ChurchFeast(
      id: 'george',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Juraj', 'St George'),
      about: L10nText(
        'Mučenik s početka 4. stoljeća. U predaji pobjeđuje zmaja, znak pobjede dobra nad zlom.',
        'A martyr of the early fourth century. In legend he slays the dragon, a sign of good defeating evil.',
      ),
    ),
  ),
  (
    month: 4,
    day: 25,
    feast: ChurchFeast(
      id: 'mark',
      rank: FeastRank.feast,
      name: L10nText('Sv. Marko, evanđelist', 'St Mark, Evangelist'),
      about: L10nText(
        'Pisac najkraćeg evanđelja i suradnik apostola Petra i Pavla.',
        'Writer of the shortest Gospel and companion of the apostles Peter and Paul.',
      ),
    ),
  ),
  (
    month: 4,
    day: 27,
    feast: ChurchFeast(
      id: 'ozana',
      rank: FeastRank.memorial,
      name: L10nText('Bl. Ozana Kotorska', 'Blessed Osanna of Kotor'),
      about: L10nText(
        'Pastirica iz Crne Gore koja je kao dominikanska trećoredica desetljećima živjela u molitvi u Kotoru.',
        'A shepherd girl from Montenegro who lived for decades in prayer in Kotor as a Dominican tertiary.',
      ),
    ),
  ),
  (
    month: 5,
    day: 1,
    feast: ChurchFeast(
      id: 'joseph_worker',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Josip Radnik', 'St Joseph the Worker'),
      about: L10nText(
        'Na Praznik rada časti se Josip tesar i dostojanstvo svakoga poštenog posla.',
        'On Labour Day the Church honours Joseph the carpenter and the dignity of honest work.',
      ),
    ),
  ),
  (
    month: 5,
    day: 3,
    feast: ChurchFeast(
      id: 'philip_james',
      rank: FeastRank.feast,
      name: L10nText('Sv. Filip i Jakov, apostoli', 'Sts Philip and James, Apostles'),
      about: L10nText(
        'Dvojica od Dvanaestorice koje je Isus pozvao da ga slijede.',
        'Two of the Twelve whom Jesus called to follow him.',
      ),
    ),
  ),
  (
    month: 5,
    day: 7,
    feast: ChurchFeast(
      id: 'domnius',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Dujam (Duje)', 'St Domnius'),
      about: L10nText(
        'Biskup Salone i mučenik, zaštitnik Splita.',
        'Bishop of Salona and martyr, patron of Split.',
      ),
    ),
  ),
  (
    month: 5,
    day: 10,
    feast: ChurchFeast(
      id: 'ivan_merz',
      rank: FeastRank.memorial,
      name: L10nText('Bl. Ivan Merz', 'Blessed Ivan Merz'),
      about: L10nText(
        'Hrvatski laik i profesor koji je mlade vodio prema euharistiji i Crkvi.',
        'A Croatian layman and teacher who led young people to the Eucharist and the Church.',
      ),
    ),
  ),
  (
    month: 5,
    day: 12,
    feast: ChurchFeast(
      id: 'leopold_mandic',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Leopold Bogdan Mandić', 'St Leopold Mandić'),
      about: L10nText(
        'Kapucin iz Herceg Novoga, poznat po strpljivom i milosrdnom ispovijedanju u Padovi.',
        'A Capuchin from Herceg Novi, known for hearing confessions in Padua with patience and mercy.',
      ),
    ),
  ),
  (
    month: 5,
    day: 13,
    feast: ChurchFeast(
      id: 'fatima',
      rank: FeastRank.memorial,
      name: L10nText('Gospa Fatimska', 'Our Lady of Fatima'),
      about: L10nText(
        'Spomen prvog ukazanja trima pastirima 1917. godine, s pozivom na molitvu krunice i obraćenje.',
        'The first apparition to three shepherd children in 1917, with its call to the rosary and conversion.',
      ),
    ),
  ),
  (
    month: 5,
    day: 31,
    feast: ChurchFeast(
      id: 'visitation',
      rank: FeastRank.feast,
      name: L10nText('Pohod Blažene Djevice Marije', 'The Visitation'),
      about: L10nText(
        'Marija pohodi rođakinju Elizabetu i pjeva hvalospjev „Veliča duša moja Gospodina“.',
        'Mary visits her cousin Elizabeth and sings the Magnificat.',
      ),
    ),
  ),
  (
    month: 6,
    day: 13,
    feast: ChurchFeast(
      id: 'anthony_padua',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Antun Padovanski', 'St Anthony of Padua'),
      about: L10nText(
        'Franjevac i veliki propovjednik. Puk ga zaziva za izgubljene stvari i siromahe.',
        'A Franciscan and great preacher, invoked for lost things and for the poor.',
      ),
    ),
  ),
  (
    month: 6,
    day: 24,
    feast: ChurchFeast(
      id: 'john_baptist_birth',
      rank: FeastRank.solemnity,
      name: L10nText('Rođenje sv. Ivana Krstitelja', 'Nativity of St John the Baptist'),
      about: L10nText(
        'Rođendan Isusova preteče, koji je pripravio put Gospodinu.',
        'The birth of the forerunner who prepared the way of the Lord.',
      ),
    ),
  ),
  (
    month: 6,
    day: 29,
    feast: ChurchFeast(
      id: 'peter_paul',
      rank: FeastRank.solemnity,
      name: L10nText('Sv. Petar i Pavao', 'Sts Peter and Paul'),
      about: L10nText(
        'Dvojica prvaka među apostolima, obojica mučenici u Rimu.',
        'The two leading apostles, both martyred in Rome.',
      ),
    ),
  ),
  (
    month: 7,
    day: 3,
    feast: ChurchFeast(
      id: 'thomas',
      rank: FeastRank.feast,
      name: L10nText('Sv. Toma, apostol', 'St Thomas, Apostle'),
      about: L10nText(
        'Apostol koji je posumnjao, a zatim ispovjedio: „Gospodin moj i Bog moj!“',
        'The apostle who doubted and then confessed: my Lord and my God.',
      ),
    ),
  ),
  (
    month: 7,
    day: 5,
    feast: ChurchFeast(
      id: 'cyril_methodius',
      rank: FeastRank.feast,
      name: L10nText('Sv. Ćiril i Metod', 'Sts Cyril and Methodius'),
      about: L10nText(
        'Braća iz Soluna, apostoli Slavena, koji su evanđelje prenijeli na jezik naroda.',
        'Brothers from Thessalonica, apostles of the Slavs, who gave the Gospel in the language of the people.',
      ),
    ),
  ),
  (
    month: 7,
    day: 9,
    feast: ChurchFeast(
      id: 'marija_petkovic',
      rank: FeastRank.memorial,
      name: L10nText('Bl. Marija Propetog Isusa Petković', 'Blessed Marija of Jesus Crucified Petković'),
      about: L10nText(
        'Redovnica s Korčule, utemeljiteljica Kćeri Milosrđa za siromašne i djecu.',
        'A nun from Korčula who founded the Daughters of Mercy to serve the poor and children.',
      ),
    ),
  ),
  (
    month: 7,
    day: 16,
    feast: ChurchFeast(
      id: 'carmel',
      rank: FeastRank.memorial,
      name: L10nText('Gospa Karmelska', 'Our Lady of Mount Carmel'),
      about: L10nText(
        'Marijin blagdan vezan uz karmelski red i nošenje škapulara.',
        'A feast of Mary linked with the Carmelites and the wearing of the scapular.',
      ),
    ),
  ),
  (
    month: 7,
    day: 22,
    feast: ChurchFeast(
      id: 'mary_magdalene',
      rank: FeastRank.feast,
      name: L10nText('Sv. Marija Magdalena', 'St Mary Magdalene'),
      about: L10nText(
        'Prva je susrela Uskrsloga i javila apostolima da je živ.',
        'She was the first to meet the risen Lord and told the apostles that he lives.',
      ),
    ),
  ),
  (
    month: 7,
    day: 25,
    feast: ChurchFeast(
      id: 'james',
      rank: FeastRank.feast,
      name: L10nText('Sv. Jakov, apostol', 'St James, Apostle'),
      about: L10nText(
        'Prvi apostol mučenik; njegovo svetište u Composteli cilj je hodočasnika.',
        'The first apostle to be martyred; pilgrims walk to his shrine at Compostela.',
      ),
    ),
  ),
  (
    month: 7,
    day: 26,
    feast: ChurchFeast(
      id: 'joachim_anne',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Joakim i Ana', 'Sts Joachim and Anne'),
      about: L10nText(
        'Po predaji roditelji Blažene Djevice Marije, zaštitnici baka i djedova.',
        'By tradition the parents of the Virgin Mary, patrons of grandparents.',
      ),
    ),
  ),
  (
    month: 8,
    day: 5,
    feast: ChurchFeast(
      id: 'our_lady_of_snows',
      rank: FeastRank.observance,
      name: L10nText('Gospa Snježna', 'Our Lady of the Snows'),
      about: L10nText(
        'Spomen posvete bazilike Svete Marije Velike u Rimu. Toga se dana slavi i Dan pobjede i domovinske zahvalnosti.',
        'The dedication of the basilica of St Mary Major in Rome. In Croatia it is also Victory and Homeland Thanksgiving Day.',
      ),
    ),
  ),
  (
    month: 8,
    day: 6,
    feast: ChurchFeast(
      id: 'transfiguration',
      rank: FeastRank.feast,
      name: L10nText('Preobraženje Gospodinovo', 'The Transfiguration'),
      about: L10nText(
        'Isus na gori pred trojicom učenika zasja u svojoj slavi.',
        'On the mountain Jesus shines in glory before three of his disciples.',
      ),
    ),
  ),
  (
    month: 8,
    day: 10,
    feast: ChurchFeast(
      id: 'lawrence',
      rank: FeastRank.feast,
      name: L10nText('Sv. Lovro, đakon', 'St Lawrence, Deacon'),
      about: L10nText(
        'Rimski đakon i mučenik koji je siromahe nazvao blagom Crkve.',
        'A Roman deacon and martyr who called the poor the treasure of the Church.',
      ),
    ),
  ),
  (
    month: 8,
    day: 15,
    feast: ChurchFeast(
      id: 'assumption',
      rank: FeastRank.solemnity,
      name: L10nText('Velika Gospa', 'The Assumption'),
      about: L10nText(
        'Marija je dušom i tijelom uznesena u nebesku slavu. Mnogi tada hodočaste u Marijina svetišta.',
        'Mary is taken body and soul into heavenly glory. Many make pilgrimage to her shrines.',
      ),
    ),
  ),
  (
    month: 8,
    day: 16,
    feast: ChurchFeast(
      id: 'roch',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Rok', 'St Roch'),
      about: L10nText(
        'Hodočasnik koji je njegovao oboljele od kuge; zaziva se protiv bolesti.',
        'A pilgrim who nursed plague victims, invoked against disease.',
      ),
    ),
  ),
  (
    month: 8,
    day: 22,
    feast: ChurchFeast(
      id: 'queenship',
      rank: FeastRank.memorial,
      name: L10nText('Blažena Djevica Marija Kraljica', 'The Queenship of Mary'),
      about: L10nText(
        'Tjedan dana nakon Velike Gospe časti se Marija kao Kraljica neba i zemlje.',
        'A week after the Assumption, Mary is honoured as Queen of heaven and earth.',
      ),
    ),
  ),
  (
    month: 9,
    day: 7,
    feast: ChurchFeast(
      id: 'marko_krizin',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Marko Križevčanin', 'St Marko of Križevci'),
      about: L10nText(
        'Svećenik iz Križevaca, mučen i ubijen u Košicama 1619. jer se nije odrekao vjere.',
        'A priest from Križevci, tortured and killed at Košice in 1619 for refusing to give up his faith.',
      ),
    ),
  ),
  (
    month: 9,
    day: 8,
    feast: ChurchFeast(
      id: 'nativity_of_mary',
      rank: FeastRank.feast,
      name: L10nText('Mala Gospa', 'Nativity of the Virgin Mary'),
      about: L10nText(
        'Rođendan Blažene Djevice Marije.',
        'The birthday of the Blessed Virgin Mary.',
      ),
    ),
  ),
  (
    month: 9,
    day: 14,
    feast: ChurchFeast(
      id: 'holy_cross',
      rank: FeastRank.feast,
      name: L10nText('Uzvišenje Svetoga Križa', 'Exaltation of the Holy Cross'),
      about: L10nText(
        'Križ, nekoć sramota, slavi se kao znak spasenja.',
        'The cross, once a sign of shame, is honoured as the sign of salvation.',
      ),
    ),
  ),
  (
    month: 9,
    day: 15,
    feast: ChurchFeast(
      id: 'sorrows',
      rank: FeastRank.memorial,
      name: L10nText('Gospa Žalosna', 'Our Lady of Sorrows'),
      about: L10nText(
        'Spomen Marijine boli i vjernosti pod križem.',
        'The sorrow and faithfulness of Mary beneath the cross.',
      ),
    ),
  ),
  (
    month: 9,
    day: 29,
    feast: ChurchFeast(
      id: 'archangels',
      rank: FeastRank.feast,
      name: L10nText('Sv. Mihael, Gabriel i Rafael', 'Sts Michael, Gabriel and Raphael'),
      about: L10nText(
        'Blagdan svetih arkanđela, Božjih glasnika i zaštitnika.',
        'The holy archangels, messengers and protectors sent by God.',
      ),
    ),
  ),
  (
    month: 10,
    day: 1,
    feast: ChurchFeast(
      id: 'therese',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Terezija od Djeteta Isusa', 'St Thérèse of the Child Jesus'),
      about: L10nText(
        'Mlada karmelićanka koja je naučavala mali put povjerenja i ljubavi.',
        'A young Carmelite who taught the little way of trust and love.',
      ),
    ),
  ),
  (
    month: 10,
    day: 2,
    feast: ChurchFeast(
      id: 'guardian_angels',
      rank: FeastRank.memorial,
      name: L10nText('Anđeli čuvari', 'Guardian Angels'),
      about: L10nText(
        'Zahvala za anđele koje Bog daje da nas prate i čuvaju.',
        'Thanksgiving for the angels God gives to guide and guard us.',
      ),
    ),
  ),
  (
    month: 10,
    day: 4,
    feast: ChurchFeast(
      id: 'francis',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Franjo Asiški', 'St Francis of Assisi'),
      about: L10nText(
        'Siromah iz Asiza koji je ljubio Krista, siromahe i sve stvorenje.',
        'The poor man of Assisi who loved Christ, the poor and all creation.',
      ),
    ),
  ),
  (
    month: 10,
    day: 7,
    feast: ChurchFeast(
      id: 'rosary',
      rank: FeastRank.memorial,
      name: L10nText('Gospa od Krunice', 'Our Lady of the Rosary'),
      about: L10nText(
        'Blagdan krunice, molitve u kojoj se s Marijom razmatra Kristov život.',
        'The feast of the rosary, in which we ponder the life of Christ with Mary.',
      ),
    ),
  ),
  (
    month: 10,
    day: 18,
    feast: ChurchFeast(
      id: 'luke',
      rank: FeastRank.feast,
      name: L10nText('Sv. Luka, evanđelist', 'St Luke, Evangelist'),
      about: L10nText(
        'Liječnik, pisac trećeg evanđelja i Djela apostolskih.',
        'A physician who wrote the third Gospel and the Acts of the Apostles.',
      ),
    ),
  ),
  (
    month: 10,
    day: 22,
    feast: ChurchFeast(
      id: 'john_paul_ii',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Ivan Pavao II.', 'St John Paul II'),
      about: L10nText(
        'Papa od 1978. do 2005., tri puta pohodio je Hrvatsku.',
        'Pope from 1978 to 2005, who visited Croatia three times.',
      ),
    ),
  ),
  (
    month: 11,
    day: 1,
    feast: ChurchFeast(
      id: 'all_saints',
      rank: FeastRank.solemnity,
      name: L10nText('Svi sveti', 'All Saints'),
      about: L10nText(
        'Slave se svi koji su u nebu, poznati i nepoznati sveci.',
        'All who are in heaven, the saints known and unknown.',
      ),
    ),
  ),
  (
    month: 11,
    day: 2,
    feast: ChurchFeast(
      id: 'all_souls',
      rank: FeastRank.observance,
      name: L10nText('Dušni dan', 'All Souls'),
      about: L10nText(
        'Crkva moli za sve vjerne mrtve. Obilaze se groblja i pale svijeće.',
        'The Church prays for all the faithful departed. Graves are visited and candles lit.',
      ),
    ),
  ),
  (
    month: 11,
    day: 11,
    feast: ChurchFeast(
      id: 'martin',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Martin', 'St Martin'),
      about: L10nText(
        'Biskup Toursa, koji je kao vojnik prepolovio plašt za siromaha. Uz Martinje se blagoslivlja mošt.',
        'Bishop of Tours, who as a soldier cut his cloak in two for a beggar. In Croatia new wine is blessed on this day.',
      ),
    ),
  ),
  (
    month: 11,
    day: 14,
    feast: ChurchFeast(
      id: 'nikola_tavelic',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Nikola Tavelić', 'St Nicholas Tavelić'),
      about: L10nText(
        'Franjevac iz Šibenika, mučen u Jeruzalemu 1391.; prvi kanonizirani hrvatski svetac.',
        'A Franciscan from Šibenik martyred in Jerusalem in 1391, the first Croatian to be canonized.',
      ),
    ),
  ),
  (
    month: 11,
    day: 17,
    feast: ChurchFeast(
      id: 'elizabeth_hungary',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Elizabeta Ugarska', 'St Elizabeth of Hungary'),
      about: L10nText(
        'Kneginja koja je svoje bogatstvo dijelila siromasima i bolesnima.',
        'A princess who spent her wealth on the poor and the sick.',
      ),
    ),
  ),
  (
    month: 11,
    day: 22,
    feast: ChurchFeast(
      id: 'cecilia',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Cecilija', 'St Cecilia'),
      about: L10nText(
        'Rimska djevica i mučenica, zaštitnica glazbenika i crkvenih zborova.',
        'A Roman virgin and martyr, patron of musicians and church choirs.',
      ),
    ),
  ),
  (
    month: 11,
    day: 25,
    feast: ChurchFeast(
      id: 'catherine_alexandria',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Katarina Aleksandrijska', 'St Catherine of Alexandria'),
      about: L10nText(
        'Mučenica i zaštitnica učenika i filozofa.',
        'A martyr, patron of students and philosophers.',
      ),
    ),
  ),
  (
    month: 11,
    day: 30,
    feast: ChurchFeast(
      id: 'andrew',
      rank: FeastRank.feast,
      name: L10nText('Sv. Andrija, apostol', 'St Andrew, Apostle'),
      about: L10nText(
        'Brat Šimuna Petra, među prvima koje je Isus pozvao.',
        'Brother of Simon Peter and one of the first to be called.',
      ),
    ),
  ),
  (
    month: 12,
    day: 4,
    feast: ChurchFeast(
      id: 'barbara',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Barbara', 'St Barbara'),
      about: L10nText(
        'Mučenica, zaštitnica rudara. Na ovaj se dan sije božićna pšenica ili na Svetu Luciju.',
        'A martyr, patron of miners. In Croatia Christmas wheat is sown today or on St Lucy.',
      ),
    ),
  ),
  (
    month: 12,
    day: 6,
    feast: ChurchFeast(
      id: 'nicholas',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Nikola', 'St Nicholas'),
      about: L10nText(
        'Biskup Mire poznat po darežljivosti, zaštitnik djece i pomoraca.',
        'The bishop of Myra, famous for his generosity, patron of children and sailors.',
      ),
    ),
  ),
  (
    month: 12,
    day: 8,
    feast: ChurchFeast(
      id: 'immaculate_conception',
      rank: FeastRank.solemnity,
      name: L10nText('Bezgrješno začeće BDM', 'The Immaculate Conception'),
      about: L10nText(
        'Marija je od prvog trenutka svoga postojanja očuvana od istočnoga grijeha.',
        'From the first moment of her life Mary was preserved from original sin.',
      ),
    ),
  ),
  (
    month: 12,
    day: 13,
    feast: ChurchFeast(
      id: 'lucy',
      rank: FeastRank.memorial,
      name: L10nText('Sv. Lucija', 'St Lucy'),
      about: L10nText(
        'Mučenica iz Sirakuze, zaštitnica vida. Sije se božićna pšenica.',
        'A martyr of Syracuse, patron of sight. In Croatia Christmas wheat is sown.',
      ),
    ),
  ),
  (
    month: 12,
    day: 24,
    feast: ChurchFeast(
      id: 'christmas_eve',
      rank: FeastRank.observance,
      name: L10nText('Badnjak', 'Christmas Eve'),
      about: L10nText(
        'Dan bdjenja i posta uoči Božića. Navečer se unosi badnjak, a u noći slavi polnoćka.',
        'A day of watching before Christmas, ending in the midnight Mass.',
      ),
    ),
  ),
  (
    month: 12,
    day: 25,
    feast: ChurchFeast(
      id: 'christmas',
      rank: FeastRank.solemnity,
      name: L10nText('Božić', 'Christmas'),
      about: L10nText(
        'Rođenje Isusa Krista: Riječ tijelom postade i nastani se među nama.',
        'The birth of Jesus Christ: the Word became flesh and lived among us.',
      ),
    ),
  ),
  (
    month: 12,
    day: 26,
    feast: ChurchFeast(
      id: 'stephen',
      rank: FeastRank.feast,
      name: L10nText('Sv. Stjepan, prvomučenik', 'St Stephen, the First Martyr'),
      about: L10nText(
        'Đakon koji je prvi dao život za Krista i molio za svoje ubojice.',
        'The deacon who was first to die for Christ, praying for those who killed him.',
      ),
    ),
  ),
  (
    month: 12,
    day: 27,
    feast: ChurchFeast(
      id: 'john_evangelist',
      rank: FeastRank.feast,
      name: L10nText('Sv. Ivan, apostol i evanđelist', 'St John, Apostle and Evangelist'),
      about: L10nText(
        'Ljubljeni učenik koji je stajao pod križem.',
        'The beloved disciple who stood beneath the cross.',
      ),
    ),
  ),
  (
    month: 12,
    day: 28,
    feast: ChurchFeast(
      id: 'holy_innocents',
      rank: FeastRank.feast,
      name: L10nText('Nevina dječica', 'The Holy Innocents'),
      about: L10nText(
        'Spomen djece betlehemske koju je dao pobiti Herod.',
        'The children of Bethlehem killed on the orders of Herod.',
      ),
    ),
  ),
  (
    month: 12,
    day: 31,
    feast: ChurchFeast(
      id: 'sylvester',
      rank: FeastRank.observance,
      name: L10nText('Silvestrovo', 'St Sylvester'),
      about: L10nText(
        'Spomen pape Silvestra I. i zahvala Bogu za proteklu godinu.',
        'Pope Sylvester I, and thanksgiving to God for the year gone by.',
      ),
    ),
  ),
];
