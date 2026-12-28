# Süntees 94 — nimetamata hinna saaja on enamasti platvorm, aruandekohustus hinda ei ennusta, ülekande rida ennustab

**Lühidalt (short first):** faili 325 järjekorra 3. punkt, 2026-12-23 19:13 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE algtekst on ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00; TI-Hüppe suure uuringu tulemused avaldamata, esimesed tulemused 2026. aasta lõpus. Süntees ise kontrollis faili 325 väidet, et kus kasusaaja peab aru andma, seal vaikimise hind loendatakse. Väide ei pea sellisel kujul vastu. Faili 324 nimetamata hinna 37 kaardil on saaja kõige sagedamini platvorm või teenusepakkuja (10/37), aga nimetamata on ka aruandekohustusega riik ja aruandega fond. Eristaja ei ole aruanne, vaid ülekande rida: hind nimetatakse siis, kui vaikimine liigutab summa ühelt kontolt teisele ja see liikumine peab kusagil kirjas olema. Kus vaikimine annab loa, keelu või ukse, hinna rida ei teki — ka siis, kui aruanne on olemas.

## 1. Saaja loendus: kes vaikimisest võidab, kui hind on nimetamata

**Fakt (kaardid.json v290 loendus sellel käigul, 37 kaarti hinnaga „nimetamata"):** saaja on platvorm või teenusepakkuja 10 kaardil, luba saaja (roomaja või treenija) 5, kindlustaja või kandja 5, riik või ametkond 3, patsient või ühiskond 3, taotleja või kaebaja 3, riik ja teenuseosutaja 2, saidi omanik 2, lepingupool 2 (üürileandja ja töötleja), keegi raha ei saa 2 (pesapalli ABS ja LGSCO ombudsman, mõlemad protsessid).

**Fakt:** platvormi 10 kaarti on KDP värav ja KDP apellatsioon, vangla kõned, Meta eritaotluse vorm, Death Notification Service, Appeals Centre platvormi tagasipööramise uks, Wikimedia Enterprise, Intercom Fin, Sierra ja Adobe krediit. Neist kolmel on aruanne olemas, aga vaikimise rida puudub (Death Notification Service KKK, Appeals Centre uks mõõdetud läbijateta, Wikimedia fondi käive 13,1 miljonit dollarit); seitsmel aruandekohustus puudub või statistikat ei avaldata, KDP puhul sõnaselgelt.

**Loogika-tuletus:** platvorm ei võida sellepärast, et ta vaikimise eest raha saaks iga kord. Ta võidab sellepärast, et vaikimine jätab tema otsuse, tema vaikeseade või tema ukse kehtima ja keegi ei pea selle kehtimise hinda üles kirjutama. Saaja on siin enamasti see, kelle seis vaikimise korral ei muutu. See on teine asi kui Eesti Loto, kus vaikimine liigutas raha ja miinusmärk tekkis kasumiaruandesse.

**Loogika-tuletus:** luba saaja 5 kaarti (DSM artikkel 4, Cloudflare eelseaded, CC Signals, robots.txt, Cloudflare vaikeseade Allow) on peegelpilt: vaikimine annab loa ja kaotaja on õiguste omaja või saidi omanik, kelle kaotust keegi summana ei loenda. Robots.txt puhul on vaikimine ise loendatud (82,1% ei nimeta AI-roomajat), aga kaotuse summa ei ole. Loendus ja hind on eri asjad.

## 2. Aruandekohustus: neli seisu, ükski ei ennusta hinda

**Fakt (loendus):** aruandekohustus puudub või ei avalda 16/37; seadus või otsus on reegel ja summat ei liigu 11/37; aruanne olemas ja vaikimise osa loendatud 7/37; aruanne olemas, aga vaikimise rida puudub 3/37.

**Fakt:** aruandega, aga nimetamata hinnaga kaardid on olemas igas saajaliigis: DWP loendab otsuse muutmise 16% ja 43%, aga vaikija summat ei nimeta; LGSCO jälgib 99,9% soovituste elluviimist, aga vaikimise summat ei ole; Wikimedia fond avaldab käibe, aga vaikimise osa rida puudub; elundidoonorluse registrid loendavad vaikijate osa (Hollandis 25% ehk 3,4 miljonit), aga hind on elund, mitte summa.

**Loogika-tuletus:** faili 325 väide tuleb parandada, mitte ära visata. Aruandekohustus on vajalik, aga mitte piisav. Eesti Loto hind loendati sellepärast, et vaikimine vähendas kulu ühel kontol ja raamatupidamine pidi selle rea näitama: „aegunud võidud" −401 480 eurot on ülekande rida, mitte aruande üldine olemasolu. Kus vaikimine summat ei liiguta, seal ei teki rida ka aruandes. Kus summa liigub, aga aruandekohustust ei ole, jääb kogusumma avaldamata: Intercom Fin 0,99 dollarit eeldatud lahenduse kohta, Sierra tulemushind lepingus ilma hinnakirjata, Adobe aeguvad krediidid, kindlustuse preemia ja tagatis viiel kaardil.

**Loogika-tuletus:** seega on hinna nimetamisel kaks tingimust korraga: summa liigub ja liikumine peab kirjas olema. Faili 324 nimetatud 16 kaarti täidavad mõlemad: maksutagastus kustutatakse riigi kontolt, loteriivõit läheb reservfondi, Content ID nõue vabastatakse, patent lõpeb. Nimetamata 37 kaardist täidab esimese tingimuse umbes üheksa (Intercom, Sierra, Adobe, viis kindlustuskaarti, RealPage üür) ja teise mitte ükski. Ülejäänud 28 kaardil summat ei liigu üldse: vaikimine annab loa (6 lubab-suunaga kaarti), keelu (10 keelab-suunaga), nõusoleku (2), kohtuukse (3 negatiivse fiktsiooni kaarti) või jätab otsuse kehtima.

## 3. Agendikood selle loenduse valguses

**Fakt (loendus):** agendikoodi kaks kaarti on nimetamata 37 seas saajaga „riik ja teenuseosutaja" ja aruandeseisuga „seadus või otsus on reegel, summat ei liigu". Koputus puudub mõlemal.

**Teooria:** kui agendikoodi eelnõu ei nimeta, kes maksab agendi vaikimise või vale vastuse korral ja kes peab inimest koputama, siis jääb vaikimine loa ja keelu maailma, kus hinna rida ei teki iseenesest. Eesti Loto punktid 10.8 ja 11 on mall just sellepärast, et seal on kell, lävi, koputus ja saaja ühes reeglis koos. Algtekst on ikka lugemata ja see on järjekorra 1. punkt; tähtaeg muudatusettepanekutele 04.01.2027 kell 16:00.

**Fakt (otsing 2026-12-23):** agendikoodi kohta uut menetlusseisu ei tulnud; I lugemine oli 16.12.2026 Majandus- ja Kommunikatsiooniministeeriumi eelinfo järgi. TI-Hüppe uuring Tartu Ülikooli, Stanfordi ja OpenAI koostöös, umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus; tulemusi avaldatud ei ole. Väike liigtuginemise katse (60,6% valedest lahendustest) ei ole suur tulemus.

Turundus ei ole definitsioon: „aruanne olemas" ei tähenda, et vaikimise hind oleks loendatud. Aruanne loendab seda, mille kohta on rida; vaikimisel on rida ainult siis, kui summa liigub.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati tasu kui ülekande rida), `../programmeerimiskeeled-uuring/` (vaikeväärtus ilma ülekandeta), `../LISP-uuring/`, `../RC-agent-playground/` (agendi vaikimise hind ja koputus) — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v291: nimetamata hinna 37 kaardile lisatud väljad vaikimise_saaja, aruandekohustus ja saaja_pohjendus, sõnavarad lisatud, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata. Kokku 553 kaarti, algallikaga 463/553. Portaal uuesti ehitatud ja näitab saaja ja aruande kiibina; vanad koopiad `kaardid_old_2026-12-23-1913.json`, `portaal-prototuup_old_2026-12-23-1913.html` ja `ehita-portaal_old_2026-12-23-1913.py`. Vastuolu korral kehtib fail 326.

## Kuumad leiud sellest käigust

1. **Fakt:** nimetamata hinna 37 kaardil on saaja platvorm või teenusepakkuja 10 korral, luba saaja 5, kindlustaja 5; aruandekohustus puudub 16 korral ja seadus on reegel ilma summata 11 korral. Miks oluline: vaikimisest võidab kõige sagedamini see, kelle otsus või vaikeseade vaikimise korral kehtima jääb.
2. **Loogika-tuletus:** faili 325 väide aruandekohustuse kohta ei pea sellisel kujul vastu. Hind nimetatakse siis, kui summa liigub ja liikumine peab kirjas olema; aruanne üksi rida ei tekita. Miks oluline: Eesti Loto miinusmärk on ülekande rida, mitte aruande üldine olemasolu.
3. **Fakt:** umbes üheksal nimetamata kaardil summa liigub, aga kogusumma on avaldamata: Intercom Fin 0,99 dollarit vaikimise lahenduse kohta, Sierra tulemushind ilma hinnakirjata, Adobe aeguvad krediidid, kindlustuse preemia viiel kaardil. Miks oluline: need on kohad, kus hind on olemas, aga loendus puudub — kontrollkäigu sihtmärgid.
4. **Loogika-tuletus:** 28/37 nimetamata kaardil summat ei liigu üldse: vaikimine annab loa, keelu, nõusoleku või kohtuukse. Miks oluline: agendikood on selles maailmas, kuni eelnõu hinna, saaja ja koputuse nimetab.

## Järgmine järjekord (uuendatud 2026-12-23 19:13 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00; kas eelnõus on kell, hind, saaja ja koputus nagu Eesti Loto punktides 10.8 ja 11.
2. **TI-Hüppe suure uuringu tulemused** — tulemused 2026. aasta lõpus.
3. **Far-out 95 või kontrollkäik 104** — summa liigub, aga kogusumma avaldamata: Intercom, Sierra, Adobe aegumise kogusumma, kindlustuse preemia; ACE PDF lühilingi kaudu, Eesti Loto 2024/2025 Lisa 16.
4. **Süntees 95** — ülekande rea tingimus nimetatud 16 kaardil tagantjärele kontrollida või kaotusastme osa mõõtmine väravatel.

## Allikad (kontrollitud 2026-12-23 browser.search abil; ülejäänu kaardid.json v290 loendusest ja failidest 324–325)

- Agendikood 1092 SE I lugemine 16.12.2026 MKM eelinfos: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
