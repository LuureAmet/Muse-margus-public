# Pakk 43 — Shen tüübid ja Prolog süvitsi, nähtamatu tootmine tagasiulatuvalt

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 42 küsimused: Shen tüübid ja Prolog süvitsi, nähtamatu tootmise lahter vanade pakkide peal, Shen/JIT AI kasutuse kinnitus, Kawa versioon App Inventori sees. Kuum leid: Shen tüübisüsteem ei ole eraldi kontrollija, vaid Prolog ise — iga datatype reegel tõlgitakse defprolog funktsiooniks ja tüübikontroll on Horn-loogika otsing, seega tüübid, Prolog ja pattern matching ei ole kolm omadust, vaid üks mehhanism kolmes rõivas. Teine leid: Tarver ise kasutab Sheni koos ChatGPT-ga teoreemide tõestamiseks, kus plaanide datatype kodeerib tõendi sammud tüübina — see on meie väidete vormi sugulane, ainult tugevam. Kolmas: nähtamatu tootmine ei ole üks Kawa juhtum, tagasiulatuvalt on atlasel vähemalt seitse sellist, aga tootmisvaikuse read ei kao, sest enamik vaikusi on päris vaikused. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Shen tüübid: sequent calculus on Prolog (vaiksemalt)

- **Fact:** Shen sequent calculus on Turing-täielik keel loogiliseks tõestuseks ja arvutuseks ning tüübikontrollis annab see rohkem jõudu kui Horn-loogika ehk Prolog, mille peal ta on ehitatud. Allikas: https://github-wiki-see.page/m/Shen-Language/wiki/wiki/Sequent-Calculus [aste: projekt]
- **Fact:** Iga datatype definitsioon tõlgitakse Prolog funktsiooniks: reegli pea saab defprolog pea ja keha klauslid saavad shen.t* kutsed, ning kõik datatype funktsioonid kutsutakse välja vastupidises järjekorras, nii et need sulavad üheks tüübikontrollijaks. Allikas: https://github-wiki-see.page/m/Shen-Language/wiki/wiki/Sequent-Calculus [aste: projekt]
- **Fact:** Tüübisüsteem on valikuline, tc pluss lülitab sisse ja tc miinus välja, ning programmid jooksevad vabalt ka tüübita režiimis. Allikas: https://www.hourtab.com/blog/shen-lang-developer-retainer [aste: koondaja]
- **Fact:** Shen käsiraamat loetleb eksootiliste tüüpide all sõltuvad tüübid, negatiivsed tüübid, alamtüübid ja kõigi hulkade tüübi. Allikas: https://shenlanguage.org/OSM/License.html [aste: projekt]
- **Fact:** Alamtüüp defineeritakse ühe sequent reegliga: kui A on B alamtüüp ja X on A, siis X on B, ning int defineeritakse predikaadiga integer? reegli kehas. Allikas: https://shenlanguage.org/OSM/Subtypes.html [aste: projekt]
- **Logic-deduction:** See on meie väidete vormi täpne sugulane, ainult et Shen reegel on käivitatav: meie Fact silt ja aste on andmed, mille kontrollija loeb, Shen datatype on reegel, mille Prolog mootor ise täidab. Vahe on selles, kas reegel on tekst või programm.
- **Theory (julgemalt):** Turing-täielik tüübisüsteem on kahe teraga: ta suudab väljendada iga kontrolli, kaasa arvatud meie aste ja ratified-by, aga kontroll võib mitte lõppeda, nagu õpetus ise näitab lõputu reegliga. Värav, mis võib igavesti mõelda, ei ole värav.

## 2. Shen Prolog: defprolog ja prolog? sild (vaiksemalt)

- **Fact:** Shen Prolog defineeritakse defprolog vormiga, kus klauslid eraldatakse semikooloniga ja nool <-- eraldab pea kehast, ning prolog? kutsub eesmärgi ja return toob seotuks muutuja väärtuse tagasi funktsionaalsesse koodi. Allikas: https://shenlanguage.org/OSM/Prolog.html [aste: projekt]
- **Fact:** Tarveri loogikatee on SEQUEL 1993, Qi 2005 ja Shen 2011, ning THORN teoreemitõestaja kasutab Shen Prologi esimest järku aksioomide kompileerimiseks. Allikas: https://marktarver.com/logic.html [aste: esmaallikas]
- **Fact:** Qi kandis Sheni edasi sequent calculus tüübid, pattern matchingu ja sisseehitatud Prologi, ning Shen ehitati KLambda tuuma peale, et joosta paljudel peremeestel. Allikas: https://www.codearchaeology.dev/languages/qi/ [aste: koondaja]
- **Fact:** Scryer Prologi autor loodab kasutada Scryerit kiire Shen implementatsiooni loogikamootorina, see on plaan, mitte valmis Shen. Allikas: https://lib.rs/crates/scryer-prolog [aste: projekt]
- **Logic-deduction:** Shen on ainus murre atlasel, kus Lisp, Prolog ja tüübiteooria on üks keel ühe autori käes kolmkümmend aastat. Pakk 3 kombinatsioonide loendis oli Lisp pluss Prolog Poplogi kujul, Shen on selle kombinatsiooni elus ja 2026. aastal liikuv vorm.

## 3. Tarver ja ChatGPT: plaanide datatype (julgemalt ja vaiksemalt)

- **Fact:** Tarver kirjeldab katset, kus inimene ja ChatGPT tõestavad koos teoreeme ning Shenis on tüübikindel plaanide datatype, mis kodeerib tõendid lemma kutsete jadana koos teadmusbaasi ulatuse ja kommentaariga. Allikas: https://independent.academia.edu/MarkTarver1 [aste: koondaja]
- **Fact (vastuolu):** Sama allikas on koondaja profiil, mitte paberi täistekst, seega katse detailid ja kuupäev on selles pakis nõrgalt allikastatud ja neid ei tõsteta faktist kõrgemale. Allikas: https://independent.academia.edu/MarkTarver1 [aste: koondaja]
- **Logic-deduction:** Plaanide datatype on meie ratified-by ja evidence vormi tugevam vend: meil on tõend andmeväljana, Tarveril on tõendi kuju tüüp, mida kontrollija ei lase valesti ehitada. Kui X Lab kunagi väidete vormi keeleks teeb, on Shen datatype selle loomulik eeskuju, mitte JSON skeem.
- **Theory (julgemalt):** Mudel kirjutab plaani, tüübikontrollija on värav ja inimene on ratifitseerija — see on täpselt meie kolmik mudel, värav, Margus, ainult et Tarver ehitas selle ühte keelde sisse. See ei tõesta, et meie vorm on õige, aga näitab, et sama kuju leiab sõltumatu autor.

## 4. Litsentsi vastuolu: BSD või omand (vaiksemalt)

- **Fact:** Shen tuum läks 2015. aasta veebruaris versiooniga 19 avatud lähtekoodile 3-klausli BSD litsentsiga. Allikas: https://shenlanguage.org/OSM/License.html [aste: projekt]
- **Fact (vastuolu):** Üks 2026. aasta koondaja leht nimetab Sheni ikka omandilitsentsiga vabalt kasutatavaks keeleks, mis on vastuolus projekti enda BSD teatega ja näitab, kuidas vana litsentsikuulsus elab koondajates edasi. Allikas: https://www.hourtab.com/blog/shen-lang-developer-retainer [aste: koondaja]
- **Fact:** Hacker News arutelu 2015. aastast näitab, et BSD kõrval olnud selgitav kommentaar tekitas vaidluse, kas litsents on puhas BSD, ja see vaidlus ise peletas kasutajaid eemale. Allikas: https://news.ycombinator.com/item?id=8991807 [aste: koondaja]
- **Logic-deduction:** See on sama muster nagu Genera pakis 2 ja Clarity pakis 31: litsentsi kuulsus ja litsentsi tekst on kaks eri asja ning koondaja kordab kuulsust. Aste väli teeb selle nähtavaks, sest koondaja väide ei saa esmaallika kaalu.

## 5. Nähtamatu tootmine tagasiulatuvalt (vaiksemalt, mõõdetud)

- **Fact (mõõdetud):** Atlasel on 43 pakki ja kava, 1317 sildiga väiterida, vaikus sõna esineb 121 korda ja tootmisvaikuse kujulisi ridu on 21. Tulemus: hidden_files/lisp-uuring/shen-suvitsi-pakk43/tulemus.txt
- **Logic-deduction:** Nähtamatu tootmise lahtrisse kuuluvad tagasiulatuvalt vähemalt seitse juhtumit varasematest pakkidest: Kawa App Inventoris pakist 42, AutoLISP CAD-is ja Electrical toolset pakist 32, Clarc Hacker Newsis pakkidest 41 ja 42, Nyquist Audacity sees pakist 5, Guile GNU peremeeste sees pakist 33, Picrin App Inventori iOS versioonis allpool ja GOAL Naughty Dog mängudes pakist 5. Ühine joon: kasutaja ei vali keelt, peremees valib.
- **Fact:** MIT App Inventori iOS versioonis täidab Kawa rolli SchemeKit, mis mähib C keeles kirjutatud Scheme Picrin ja suhtleb Objective-C koodiga. Allikas: http://appinventor.mit.edu/blogs/evan/2023/03/27-open-sourcing-ios [aste: projekt]
- **Fact (vaikus):** Kawa täpne versioon App Inventori sees jäi selles otsingus leidmata, leitud on ainult see, et App Inventor stabiilne väljalase on nb207 2026. aasta oktoobrist ja Kawa on loetletud keelte seas. Allikas: https://en.wikipedia.org/wiki/MIT_App_Inventor [aste: koondaja]
- **Logic-deduction:** Seitse nähtamatut juhtumit ei tühista 21 tootmisvaikuse rida, sest vaikused on enamasti murrete kohta, kus peremeestki ei ole, Hy, Carp, Bigloo, LFE, Gerbil ja Janet pakkidest 25 kuni 42. Nähtamatus selgitab osa vaikust, mitte vaikust ennast.
- **Theory (julgemalt):** Lisp võidab seal, kus keele nimi ei pea müüma: peremehe sees, mängumootoris, CAD-is, õpilaste blokkide all. Kus nimi peab müüma, tööturul ja raamistikus, võidab Python pakist 6. Nähtamatus on strateegia, mitte õnnetus.

## 6. Shen/JIT AI kinnitus ja Marguse nurk

- **Fact (vaikus):** Shen/JIT AI kasutuse kinnitust selles otsingus ei leidunud, repositoorium kirjeldab ennast iseseisva JIT implementatsioonina BSD 3-klausli litsentsiga ja viimane uuendus on 12. detsembrist 2026. Allikas: https://github.com/tizoc/shen-jit [aste: register]
- **Logic-deduction:** AGENTS.md ja 768 commiti jäävad tuletuseks pakist 42, kinnitus puudub ja seda ei tohi vaikimisest faktiks teha, sama reegel nagu Ksenia ja teiste inimeste puhul atlasel.
- **Theory (julgemalt):** Marguse nurk: Shen on X Labile huvitavaim katmata murre mitte kiiruse, vaid reegli kuju pärast — datatype reegel on värav, mis on ise programm, ja plaanide datatype on tõend, mis on ise tüüp. Katse, mida saaks teha ilma paigalduseta, on kirjutada meie R1 kuni R5 reeglid Shen datatype kujul paberil ja vaadata, milline reegel ei mahu.
- **Logic-deduction:** Marguse otsused ootavad ikka: aste alles jätta või mitte koos kahe lisareegliga, PicoLisp paigaldus, värav BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1 kuni R5, päris võti punases tsoonis, tokenizer ja Babashka.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 43 kaart Shen tüüpide ja Prologi ühe mehhanismi, Tarveri plaanide datatype, litsentsi vastuolu ja nähtamatu tootmise seitsme juhtumi kohta.
- Järgmine järjekorrast: R1 kuni R5 Shen datatype kujul paberil või katmata murded edasi, näiteks Bel, Ferret ja uLisp süvitsi; Marguse otsused ootavad ikka.
- Tõestamata jäi: Tarveri katse täistekst ja kuupäev, Shen/JIT AI kinnitus, Kawa versioon App Inventori sees, Shen tootmiskasutajad nimeliselt.
