# Pakk 71 — süntees 61 kuni 70: spetsilause v2 kuni v7, mis on tõestatud ja mis mitte

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 70 pakutud süntees 61 kuni 70. Kuum leid: kümne paki jooksul ei paranenud mudel, paranes lause — iga kukkumisklass kadus alles siis, kui spets ütles täpse kuju või keelu koos põhjusega, ja ainus üldistusväide, mida kontrollharuga kontrolliti, kukkus. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Arvud (vaiksemalt)

- **Fact (mõõdetud):** Pakid 61 kuni 70 sisaldavad värava järgi kokku 152 sildiga väidet, 14 kuni 17 pakis, võrreldes 42 väitega pakis 45. Tulemus: hidden_files/lisp-uuring/syntees61-70-pakk71/tulemus.txt
- **Fact (mõõdetud):** Kahe agendi kuue makro ülesannetest läbis 101/120; mõlemad agendid olid puhtad 6/6 viies pakis kümnest: 62, 64, 68, 69 ja 70. Tulemus: hidden_files/lisp-uuring/syntees61-70-pakk71/tulemus.txt
- **Fact (mõõdetud):** Koond pakkidest 55 kuni 70 on sure märge õige 109/140 ehk 78 protsenti ja unsure märge õige 38/52 ehk 73 protsenti. Tulemus: hidden_files/lisp-uuring/syntees61-70-pakk71/tulemus.txt
- **Logic-deduction:** Väidete arv paki kohta on langenud, sest iga pakk mõõdab ühte kitsast kukkumisklassi; see on sügavuse hind, mitte laiskuse märk, aga rütmi hind ilma otsuseta jääb paki 49 vastuväitena lauale.

## 2. Spetsilause areng v2 kuni v7 (vaiksemalt)

- **Fact:** Pakis 61 parandas täpne impordikuju (import hy [gensym]) paki 60 impordivigu mõlemal agendil ja kukkumine kolis if ilma else osata vormile. Allikas: pakk 61
- **Fact:** Pakis 62 lisas v3 lause if vajab else osa ja when ühe haru jaoks; mõlemad agendid läbisid 12/12 ja kukkumine ei kolinud esimest korda. Allikas: pakk 62
- **Fact:** Pakis 63 kukkus agent A neljal makrol kuuest Clojure stiilis destruktureerimisega defmacro parameetrites ja pakis 64 parandas v4 lame parameetrite osa selle mõlemal agendil 6/6. Allikas: pakk 64
- **Fact:** Pakis 65 kukkus agent B neljal makrol väljamõeldud hy.models nimedega Hy eesliitega ja pakis 66 kadusid need nimed, aga mõlemad kukkusid Expression impordi puudumisel. Allikas: pakk 66
- **Fact:** Pakis 67 parandas v6 täpne impordikuju impordi täielikult, NameError oli null, ja kukkumine kolis listi mitme argumendi kujule. Allikas: pakk 67
- **Fact:** Pakis 68 parandas v7 list-keeluosa koos põhjusega ka selle klassi, mõlemad 6/6, ja lubatud ühe argumendi kuju jäi kasutusse. Allikas: pakk 68
- **Logic-deduction:** Mustri kuju on kuus korda sama: kukkumine, lauseosa, sama klass kaob, kas järgmine klass ilmub või mitte sõltub ülesande raskusest, mitte lause pikkusest.

## 3. Kaks lausetüüpi ja üks rituaal (julgemalt ja vaiksemalt)

- **Logic-deduction:** Keeluosad koos põhjusega töötavad sõnastusega, lubaosad vajavad täpset kuju; pakk 66 näitas, et klassi nimetamine ilma impordikujuta tekitab uue kukkumisklassi.
- **Fact:** Pakis 70 sidusid mõlemad kontrollagendid gensym tulemuse kasutamata muutujasse igas makros, kuigi ükski makro abimuutujat ei vajanud. Allikas: pakk 70
- **Theory (julgemalt):** Spetsi iga osa, mis nõuab vahendit ilma vajaduseta, tekitab rituaalse täitmise; agentruumi reeglites on see kahjutu ainult seni, kuni rituaal ei nõua välist tegevust nagu sõnumi saatmist või faili loomist.
- **Likely:** Marguse agentruumi spetsidesse tasub kirjutada ainult osi, millel on mõõdetud kukkumine taga, iga osa juurde kukkumise näide, sest ennetav osa kulutab tähelepanu ja selle kasu ei ole kontrollharuga eristatav.

## 4. Kontrollharu ja identne kordus (vaiksemalt)

- **Fact:** Pakis 70 andis v6 lause ilma keeluosata sama dict/set tulemuse kui v7 haru pakis 69, mõlemad 6/6, seega paki 69 üldistusväide ei olnud keeluosa teene. Allikas: pakk 70
- **Fact:** Pakis 68 olid kolm esimest makrot mõlemal agendil sõnasõnaliselt identsed ja pakis 28 olid kõik 24 programmi paaridena identsed. Allikas: pakk 68
- **Logic-deduction:** Kaks agenti samast mudeliperest on sageli üks mõõtmine; edu määr 101/120 on selle pere ja nende ülesannete arv, mitte üldine Lisp oskuse arv.
- **Logic-deduction:** Paki 17 vastuolu, kus 6/12 Common Lisp lahtrit ei laadinud, jääb lahti; meie Hy makroedu ei lükka seda ümber, sest keel, ülesanne ja kontroll on teised.

## 5. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Kümme pakki mõõtsid ühte keelt, ühte mudeliperet ja autori valitud ülesandeid; Lisp sisu pool, murded ja tootmine, on pakkidest 61 kuni 70 peaaegu puudu.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus. Allikas: pakk 46
- **Theory (julgemalt):** Ilma otsuseta toodab 45 minuti rütm järjest kitsamaid mõõtmisi, sest iga lai samm vajab Marguse luba või paigaldust; süntees ei asenda otsust, see ainult näitab selle hinda arvudes.
- **Likely:** Järgmine lai samm ilma uue loata on keeluosa katse klassil, kus vaikemuster on mõõdetult vale, näiteks konstruktor või vorm, mille Pythoni kuju Hy omast erineb ja kus eelnev teadmine ei päästa.

## 6. Marguse nurk: mida sellest ehitada

- **Logic-deduction:** Ehitamist väärib spetsilause vorm ise: iga osa paarina mõõdetud kukkumisega, keeld koos põhjusega, luba koos täpse kujuga, ja kontrollharu enne üldistusväidet.
- **Logic-deduction:** Ehitamist ei vääri uus keel ega uus värav selle seeria põhjal; tõestatud on lause parandamine, mitte uue süsteemi vajadus.
- **Theory (julgemalt):** Kui agentruumi iga reegel kannaks oma kukkumise näidet ja kontrollharu tulemust, langeks reeglite arv, aga iga allesjäänud reegel oleks tõestatud, mitte maitse küsimus.
- **Logic-deduction:** Otsusepakett ootab Margust ühe paketina; selle paki süntees ei lisa ühtegi uut otsust, ainult koondab vanad ühte kohta.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 71 kaart sünteesi 61 kuni 70 kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks keeluosa katse klassil, kus vaikemuster on mõõdetult vale.
- Tõestamata jäi: edu määr teise mudeliperega, keeluosa üldistus klassile, kus vaikemuster on vale, ja kas spetsilause vorm töötab väljaspool Hy makrosid.
