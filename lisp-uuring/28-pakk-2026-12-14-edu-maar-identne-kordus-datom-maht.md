# Pakk 28 — Edu määr 48 programmi peal, identne kordus ei ole sõltumatus, datom miljonini

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 27 küsimused: mudeliprogrammi edu määr paljudel ülesannetel, datom suures mahus, päris tokenizer; lisaks pakist 24 semantiline kahe väite kontroll ja parandussilmuse kirjandus. Kuum leid: 48 programmi 48-st õiged, aga kordusagendid andsid sõna-sõnalt identsed vastused — määr on tõeline, sõltumatus ei ole. Arvud failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Edu määr: 48/48, kahes ringis ja kahes keeles (vaiksemalt)

- **Fact (mõõdetud):** Esimeses ringis kirjutasid neli agenti nägemata ülesannete peale 24 programmi, 12 piiratud S-avaldis keeles ja 12 Pythonis, kõik andsid oodatud tulemused 400, 376, 63, 51, 49 ja 479, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Fact (mõõdetud):** Teises, raskemas ringis listide, lambda, map ja filter funktsioonidega kirjutasid neli agenti veel 24 programmi ja kõik andsid oodatud tulemused 634, 9, 22, 940, 62 ja 1424, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Fact (mõõdetud):** S-avaldis programmide keskmine pikkus oli esimeses ringis 60,0 märki ja teises 61,0 märki, Pythonil vastavalt 72,8 ja 36,8 märki, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Logic-deduction:** Pikkuse võrdlus pöördub ringide vahel: ilma sisseehitatud funktsioonideta on S-avaldis lühem, listi komprehensiooniga on Python peaaegu poole lühem. Süntaksi võit sõltub sellest, millised funktsioonid keelde lubatakse, mitte sulgudest endast.
- **Logic-deduction:** Aus piir jääb samaks nagu pakkides 21, 23, 24 ja 27: ülesanded on lühikesed, täpselt vormistatud ja andmed on katseandmed. See ei lükka ümber paki 17 mõõtmist, kus 6 Common Lisp lahtrit 12-st ei laadinud vabas programmis.

## 2. Kuum: identne kordus ei ole sõltumatu tõend (vaiksemalt)

- **Fact (mõõdetud):** Iga ülesande kaks agenti andsid sõna-sõnalt identsed programmid mõlemas ringis ja mõlemas keeles, 24 paari 24-st identsed, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Logic-deduction:** Seega ei ole valim 48 sõltumatut programmi, vaid 24 unikaalset programmi kahe identse koopiaga. Edu määr 24/24 unikaalset on õige arv, 48/48 oleks tõendi ülespuhumine.
- **Logic-deduction:** Sama kehtib tagantjärele pakkide 23, 24 ja 27 kahe agendi katsetele: kaks agenti samast mudeliperest on üks mõõtmine, mitte kaks. Varasemate pakkide sõnastus ütles seda piirina, nüüd on see mõõdetud identsusena.
- **Theory (julgemalt):** Agentide ruumis tähendab see, et mitu agenti sama mudeliga ei anna hääletuse kaalu. Sõltumatus tuleb erinevast mudelist, erinevast vormist või mehaanilisest kontrollijast, mitte agentide arvust.

## 3. Datom suures mahus: miljon datomit alla sekundi (vaiksemalt)

- **Fact (mõõdetud):** Miljoni datomi ehitamine võttis 0,846 sekundit, praeguse seisu skaneerimine 0,200 sekundit ja poole pealt as-of skaneerimine 0,221 sekundit, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Fact (mõõdetud):** Saja tuhande datomi juures olid samad ajad 0,085, 0,026 ja 0,026 sekundit, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Logic-deduction:** Meie mahus, tuhanded väited, on datom-poe kulu nullilähedane ja skaneerimine ei vaja indeksit. Indeksite küsimus tekib alles sadade tuhandete väidete juures, kuhu me ei ole jõudmas.
- **Logic-deduction:** Aus piir: see on meie enda kood mälus, mitte Datomicu tootmiskäitumine, ja ajad on ühe masina ühe käivituse arvud.

## 4. Semantiline kahe väite kontroll: regex ei päästa (vaiksemalt)

- **Fact (mõõdetud):** Pakkides on nüüd 904 sildiga väiterida ja uus heuristika, semikoolon või uus lause suure algustähega, märgib neist 777 ehk 86,0 protsenti, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Fact (mõõdetud):** Juhuslikus 12 rea valimis oli teine lause enamasti piiri, erandi või allika lause, mitte peidetud teine väide, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Logic-deduction:** Paki 24 järeldus kinnitub teise heuristikaga: lause ei ole väide ja mehaaniline kontroll märgib aususe müraks. Kahe väite probleem on semantiline ja selle lahendab ainult lugeja, inimene või mudel, mitte regex.
- **Theory (julgemalt):** Mudelipõhine semantiline kontroll 904 rea peal on võimalik, aga selle hind ja veamäär on mõõtmata ning kontrollija ise on sama mudeliperest, mis pakid kirjutas. See on järgmise paki küsimus, mitte selle paki väide.

## 5. Parandussilmus: mida teha, kui programm siiski kukub (vaiksemalt)

- **Fact:** Uuring seitsme mudeli ja kuni viie katsega leidis, et veateate tagasiside tõstab edu 4,9 kuni 17,1 punkti HumanEvalil ja 16,0 kuni 30,0 punkti MBPP-l ning enamik võidust tuleb esimesest kahest ringist. Allikas: https://arxiv.org/pdf/2604.10508v1
- **Fact:** Sama uuringu järgi parandatakse nimevead umbes 77 protsenti, aga loogikavead ainult umbes 45 protsenti. Allikas: https://arxiv.org/pdf/2604.10508v1
- **Fact:** Teine uuring 9790 programmi peal leidis, et konkreetse veateate andmine tõstab parandust 12,93 kuni 13,43 punkti võrreldes ainult staatusega. Allikas: https://www.mdpi.com/2673-2688/7/10/392
- **Fact:** Vastukaal: klassikaline tulemus ütleb, et eneseparandus ei võida alati lihtsat uuesti proovimist sama arvutuseelarvega ja kitsaskoht on mudeli kriitika, mitte kirjutamine. Allikas: https://lacuna.dev.tiptreesystems.com/work/is-self-repair-a-silver-bullet-for-code
- **Logic-deduction:** Meie värava jaoks tähendab see: kui mudeli programm kukub, anna tagasi konkreetne veateade ja luba kaks parandusringi, mitte viis. Piiratud keeles on vead enamasti nime- ja vormivead, mis parandatakse kõige paremini, loogikaviga jääb kontrollija ja inimese tööks.

## 6. Tokenizer ja Marguse nurk

- **Fact (mõõdetud):** Päris tokenizerit selles keskkonnas ei ole, tiktoken ja transformers puuduvad ja paigaldamine on Marguse kollane otsus, tulemus failis hidden_files/lisp-uuring/edu-maar-pakk28/tulemus.txt
- **Logic-deduction:** Paki 27 märkide lähend jääb seega kehtima suuna ja suurusjärguna, täpne tokeniarv ootab paigaldusotsust või välisallika mõõtmist.
- **Theory (julgemalt):** X Labi agentide ruumi reegel sellest pakist: agentide arv ei ole tõendi kaal. Üks programm pluss mehaaniline kontrollija pluss konkreetne veateade kahe parandusringiga on tugevam kui kaheksa identset agenti.
- **Logic-deduction:** Marguse otsused ootavad ikka ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekihi heakskiit, R1 kuni R5, päris võti punases tsoonis, tokenizeri paigaldus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 28 kaart edu määra, identse korduse, datom-mahu ja parandussilmusega.
- Järgmine järjekorrast: mudelipõhine semantiline kahe väite kontroll valimi peal koos veamääraga, välisvektorite baiditabel, sisu juurde tagasi, või parandussilmuse katse meie väravaga; Marguse otsused ootavad ikka.
- Tõestamata jäi: edu määr erineva mudeliperede peal, semantiline kontrolli veamäär, täpne tokeniarv.
