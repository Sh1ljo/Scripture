# Ideja: Liturgija dana

**Stanje (23.12.2026.):** čeka se dopuštenje za tekstove. Kod još nije diran.

## Cilj

Korisnik za svaki dan može čitati misna čitanja (liturgiju dana), po mogućnosti
bez interneta. Hilp ih ima već unaprijed, uključujući cijelu 2027.

## Prava na tekstove

- Tekstove s Hilpa ne kopirati u aplikaciju ni repozitorij bez pisanog
  dopuštenja. Repozitorij i APK su javni, a `AGENTS.md` zabranjuje kopiranje
  modernih prijevoda.
- Hilpovi uvjeti korištenja i sadržaj za 2027. nisu provjereni, jer stranica
  nije bila dostupna iz razvojnog okruženja.
- Ako prava drži netko drugi (npr. Kršćanska sadašnjost ili Hrvatska biskupska
  konferencija), treba pitati i njih.

## Gdje u aplikaciji

Prijedlog: tanki redak na vrhu ekrana STIH (`scripture/lib/screens/verse_screen.dart`),
npr. `LITURGIJA DANA · 23.12. ›`. Dodir otvara čitanja.

Druge mogućnosti: prekidač `PLAN | MISA` na ekranu DANAS (ekran je već pun, a
dani plana i datumi se lako pomiješaju). Šesti tab: ne.

## Koraci

1. **Odmah, ako se želi:** redak otvara Hilpovu stranicu za taj dan u
   pregledniku. Treba paket `url_launcher`. Provjeriti adresu za pojedini dan.
2. **Nakon dopuštenja:** tekstovi u aplikaciji, čitanje bez interneta, isti redak
   otvara vlastiti ekran. Uz čitanja navesti izvor i sve što dopuštenje traži, a
   izvor upisati i u `scripture/README.md`.

Potrebno je dogovoriti oblik u kojem se tekstovi dobivaju i što s engleskim
jezikom aplikacije (Hilp je samo na hrvatskom).

## Ako dopuštenje ne stigne

Spremiti samo reference po datumu (npr. `Lk 1,57-66`) i tekst uzimati iz
`scripture/assets/bible.db`. Prepreke:

- Baza ima 66 knjiga. Nedostaju Tobija, Judita, 1. i 2. Makabejaca, Mudrost,
  Sirah i Baruh, koje se koriste u čitanjima.
- Brojevi psalama i redaka mogu se razlikovati od lekcionara.
- Tekst neće biti isti kao na misi.
- Provjeriti i otkud je postojeći hrvatski tekst u bazi te smije li se koristiti.

## Mail za dopuštenje

Kontakt: <https://www.arhiva.hilp.hr/kontakt/>

> **Predmet:** Upit za dopuštenje korištenja liturgijskih čitanja u besplatnoj aplikaciji
>
> Poštovani,
>
> izrađujem besplatnu aplikaciju za Android s Biblijom, molitvama i dnevnikom,
> bez oglasa i bez zarade. Želio bih u nju dodati liturgiju dana, tako da
> korisnici mogu čitati dnevna misna čitanja i bez interneta.
>
> Molim Vas dopuštenje za korištenje čitanja s Vaše stranice, od sada do kraja
> 2027. godine. Uz svako čitanje naveo bih izvor i poveznicu na hilp.hr te
> poštovao sve druge uvjete koje postavite.
>
> Ako prava na tekstove drži netko drugi, bio bih zahvalan da me uputite kome se
> obratiti. Također, postoji li način da tekstove dobijem u obliku pogodnom za
> aplikaciju?
>
> Srdačan pozdrav,
> [ime i prezime]
