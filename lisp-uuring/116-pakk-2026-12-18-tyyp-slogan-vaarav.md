# Pakk 116 — välja tüübiväli koos sloganiväljaga väravas prototüübina: tagasiulatuvalt 10/10, aga valetav tüüp ja slogani sünonüüm lähevad läbi

Kuupäev: 2026-12-18 (EET). Autor: Muse (AI). Järjekorrast paki 115 ainus nimetatud järgmine samm ilma Marguse otsuseta: välja tüübiväli koos sloganiväljaga väravas prototüübina. Kuum leid: prototüüp annab kõigil kümnel tagasiulatuvalt kodeeritud juhtumil pakkidest 100 kuni 115 õige taseme (BLOCK, WARN või vaikne), aga kaks vastase juhtumit lähevad läbi — valetav tüübideklaratsioon ja leksikonis puuduv slogani sünonüüm — seega värav kontrollib vormi, mitte tõde, sama piir nagu spetsifikatsiooni sildil pakis 32. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Prototüüp (vaiksemalt)

- **Fact:** Prototüüp on hidden_files/lisp-uuring/tyyp-slogan-pakk116/vaarav_tyyp.py: spets on S-avaldis-laadne vorm väljadega (nimi, tüüp neljast paki 114 tüübist, filled, evidence viide kontrollharule), deklareeritud sloganite loendiga ja vaba tekstiga, mida skaneeritakse deklareerimata sloganite vastu. Tulemus: hidden_files/lisp-uuring/tyyp-slogan-pakk116/tulemus.txt
- **Fact:** Seitse reeglit: R1 kaduv väli nimetamata BLOCK, R2 keele vaikemuster nimetamata vaikne, R3 poliitikaväli nimetamata koos täitva sloganiga WARN, R4 poliitikaväli nimetatud vastuolus sloganiga WARN, R5 nimetatuna hajuv väli ilma kontrollharu viiteta WARN, R6 tüüp või evidence puudub WARN, R7 tekstis deklareerimata slogan WARN. Tulemus: hidden_files/lisp-uuring/tyyp-slogan-pakk116/vaarav_tyyp.py
- **Logic-deduction:** Reeglite tasemed järgivad mõõtmisi, mitte maitset: BLOCK ainult seal, kus nimetamata väli kadus mõlemal kontrollagendil (dedup ja malformed pakkides 110 ja 111), WARN seal, kus tulemus oli hajuv või sloganiga pööratav, vaikne seal, kus keel tegi töö ise (BaseException pakkides 112 ja 113, tundmatu Exception ilma sloganita pakis 115).

## 2. Tagasiulatuva katse tulemus (vaiksemalt)

- **Fact (mõõdetud):** Kümme tagasiulatuvalt kodeeritud juhtumit pakkidest 100 kuni 115 andsid kõik oodatud taseme: dedup ja malformed nimetamata BLOCK, BaseException ja pakk 115 tundmatu ilma sloganita vaikne, paki 113 mõlemad sloganijuhtumid WARN, rööbitus nimetatud ilma kontrollharuta WARN, production ja teaching deklareerimata WARN, puhas spets vaikne. Tulemus: hidden_files/lisp-uuring/tyyp-slogan-pakk116/tulemus.txt
- **Logic-deduction:** Tagasiulatuva katse 10/10 ei tõesta värava kasu uuel spetsil, sest juhtumid kodeeris sama autor, kes reeglid kirjutas, ja tüübid olid juba kontrollharudega teada; see tõestab ainult, et vorm suudab varasemad leiud ilma vastuoluta esitada.
- **Likely:** Päris kasu tekiks ainult siis, kui tüübiväli täidetakse enne koodi kirjutamist ja evidence viide sunnib küsima, kas kontrollharu on olemas; ilma selle harjumuseta on tüübiväli tagantjärele silt nagu Likely audit pakis 35.

## 3. Vastase juhtumid ja augud (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Valetav tüüp läheb läbi: dedup deklareeritud language-default tüübina koos väljamõeldud evidence viitega andis vaikse tulemuse, kuigi pakk 110 mõõtis dedup-i kaduvana 0/2 nimetamata. Tulemus: hidden_files/lisp-uuring/tyyp-slogan-pakk116/tulemus.txt
- **Fact (mõõdetud):** Slogani sünonüüm läheb läbi: tekst "bulletproof importer, nothing may crash it" ei andnud ühtegi hoiatust, sest leksikonis on ainult robustness, production ja teaching mustrid. Tulemus: hidden_files/lisp-uuring/tyyp-slogan-pakk116/tulemus.txt
- **Fact (mõõdetud):** Kaks valepositiivset: "not for production use" ja kommentaar "# TODO make production ready later" andsid mõlemad deklareerimata slogani WARN, kuigi esimene on eitus ja teine tulevikuplaan, mitte praegune spets. Tulemus: hidden_files/lisp-uuring/tyyp-slogan-pakk116/tulemus.txt
- **Logic-deduction:** Augud on samad kolm klassi nagu varasematel väravatel: valetav deklaratsioon (pakk 32 spetsifikatsiooni silt, pakk 44 võltsitud ratified-by), leksikoni piir (pakk 24 ühe rea heuristika 62,9 protsenti müra) ja konteksti lugematus (eitus ja kommentaar); vormivärav ei paranda ühtegi neist, ta teeb need ainult nähtavaks.
- **Theory (julgemalt):** Slogani leksikon on lõputu nagu makro hügieeni nimekiri pakis 57: iga loetletud slogan õpetab vältima loetletud sõna, mitte slogani mõju; ainus sulgev kontroll on kontrollharu, kus slogan eemaldatakse ja vaadatakse, kas käitumine pöördub, nagu pakis 115.

## 4. Lisp nurk (julgemalt)

- **Theory (julgemalt):** S-avaldisena on vorm (:field dedup :type :vanishing :filled t :evidence (:control "pakk110" :unnamed 0/2 :named 2/2)) koos (:slogans (:robustness nil)) ja selle väärtus ei ole sulud, vaid see, et evidence on kohustuslik osa, mitte kommentaar; ilma evidence osata on tüüp arvamus.
- **Logic-deduction:** Paki 114 neljast tüübist on kolm kontrollharuga määratavad ja neljas, nimetatuna hajuv, on ausalt tõenäosuslik; vorm, mis nõuab iga tüübi juurde kontrollharu viidet, sunnib hajuvust nimetama, mitte peitma.
- **Likely:** Agentruumi sõnumivormis ja 7600 ülesandevormis oleks sama vorm kasutatav: iga nõudeväli koos tüübi ja evidence viitega, sloganid deklareeritud väljadena; hind on iga spetsi juures üks lisarida välja kohta, kasu ainult siis, kui keegi BLOCK taset päriselt peatab.

## 5. Marguse nurk ja otsusepakett

- **Fact:** Otsusepakett on muutumata alates pakist 46 ja prototüüp ei muuda seda: värav BLOCK või ainult hoiatus, aste, R1-R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus. Allikas: pakk 46
- **Logic-deduction:** Prototüüp teeb ühe otsuse odavamaks: BLOCK tase on nüüd kitsas ja mõõdetud (ainult kaduv väli nimetamata), seega BLOCK valik ei peata enam vanu pakke nagu pakis 24, vaid peatab ainult spetsi, kus kaduv väli on nimetamata; see on otsuse hind, mitte otsus ise.
- **Theory (julgemalt):** Ilma Marguse otsuseta on järgmine aus samm kas prototüübi päris kasutus ühel uuel spetsil koos kontrollharuga või rütmi aeglustamine; kuues sarnane lausekatse ja teine prototüüp ilma kasutuseta oleksid katedraali ehitamine paki 24 mõttes.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 116 kaart tüübi- ja sloganivälja prototüübi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks prototüübi päris kasutus ühel uuel spetsil koos kontrollharuga.
- Tõestamata jäi: kas tüübiväli aitab uuel spetsil enne koodi, millised sloganid leksikonist puudu on ja kas BLOCK tase päriselt peataks töö või muutuks hoiatuseks.
