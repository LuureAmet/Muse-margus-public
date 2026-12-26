# Pakk 42 — Katmata murded Shen, Kawa, Bigloo ja Clarc arhitektuur

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 41 küsimus: katmata murded Shen, Kawa, Bigloo ja Clarc arhitektuur avalikest allikatest. Kuum leid: Shen ei ole vaikne vana keel, vaid 2026. aastal elustuv keel — Mark Tarver kuulutas septembris 2026 välja S-seeria revival'i ja tegi seda ChatGPT-ga, ning 5. novembril 2026 loodi uus Shen/JIT repositoorium, millel on juba 768 commiti ja 16 väljalaset. Teine leid: Kawa on tootmiskaardi erand, kus külmunud väljalase ja suur tootmiskasutus elavad koos, sest MIT App Inventor kompileerib kasutajate programmid Kawa kaudu. Kolmas: Clarc saladus ei ole ainult SBCL, vaid astmeline arc0/arc1 ehitus, mille dang ise avalikult kirjeldas. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Astme väli jätkub sellel pakil, sest Marguse otsus allesjätmise kohta ootab ja katse soovitus oli alles jätta.

## 1. Shen 2026: S-seeria revival ja ChatGPT (vaiksemalt ja julgemalt)

- **Fact:** Mark Tarver kuulutas S-seeria revival'i välja 2026. aasta septembris ja töötas ChatGPT-ga, et vanad Shen pordid uuesti kasutatavaks teha; kolm porti elustati, Python, Java ja Javascript. Allikas: https://www.shenlanguage.org/s-series.html [aste: projekt]
- **Fact:** S-seeria tuum parandab mitut asja korraga: Shen YACC saab tüüpe kanda, Prolog on prügikogumisega, osalised rakendused teeb tuum ise ja koodibaas on väiksem kui enne. Allikas: https://www.shenlanguage.org/s-series.html [aste: projekt]
- **Fact:** Shen on ehitatud KLambda peale, väikese Lispi peale, millel on 46 primitiivi, ja Shen on täielikult KLambda-s defineeritud, nii et portimine tähendab KLambda kaardistamist uuele platvormile. Allikas: https://shenlanguage.org/SD/KLambda.html [aste: projekt]
- **Logic-deduction:** See on sama astmeline muster nagu Clarc arc0/arc1 allpool ja nagu meie väidete vorm: väike tuum, mille peal suur keel elab, ja tuuma vahetamine ei tapa keelt. Shen tegi selle 46 primitiiviga, Arc tegi arc0-ga.
- **Theory (julgemalt):** AI ei elusta ainult uusi keeli, vaid ka vanu väikeseid keeli, sest väike tuum on mudelile loetav ja portimine on mehaaniline töö. Tarveri ChatGPT revival on selle hüpoteesi esimene nimeline näide meie atlasel, aga üks näide ei ole veel muster.

## 2. Shen/JIT: uus implementatsioon novembris 2026 (vaiksemalt)

- **Fact:** tizoc/shen-jit repositoorium loodi 5. novembril 2026 ja sellel on 768 commiti, 16 väljalaset ja 8 tähte. Allikas: https://github.com/tizoc/shen-jit [aste: register]
- **Fact:** Shen/JIT kompileerib iga funktsiooni masinkoodiks registri baitkoodi ja SLJIT peal oleva JIT-i kaudu, ilma peremeeskeeleta, ja lowerer on kirjutatud Shenis ning kompileerib ennast. Allikas: https://github.com/tizoc/shen-jit [aste: projekt]
- **Fact:** Shen/JIT väidab, et läbib tuuma testid macOS arm64, Linux x86-64 ja arm64 ning Windows x86-64 peal, ja näidisrakenduste seas on SQLite peal HTTP teenus ja kohalik Git klient. Allikas: https://github.com/tizoc/shen-jit [aste: projekt]
- **Logic-deduction:** 768 commiti umbes viie nädalaga ja AGENTS.md fail repositooriumis sobivad AI-ga ehitatud projektiga, aga see on tuletus, mitte fakt, sest autor ei ole selles allikas AI kasutust kinnitanud.
- **Likely:** Shen/JIT on üks hooldaja projekt nagu Steel ja scheme-rs pakis 38, sest tähti on 8 ja autoreid näitab otsing ühe nimega.

## 3. Kawa: külmunud väljalase, suur tootmine (vaiksemalt)

- **Fact:** Kawa stabiilne väljalase on 3.1.1 ja ilmus 16. jaanuaril 2020, Per Bothneri Scheme JVM peal. Allikas: https://en.wikipedia.org/wiki/Kawa_(Scheme_implementation) [aste: koondaja]
- **Fact:** MIT App Inventor kasutab Scheme'i kasutajaprogrammide sisemise esitusena ja osa runtime teegist on Scheme'is, Kawa kompileerib selle Java baitkoodiks ja sealt Androidi Dalvik baitkoodiks. Allikas: https://ai2inventor.blogspot.com/2017_03_03_archive.html [aste: koondaja]
- **Fact:** LWN kirjutas 2014. aastal, et Kawa kasutajate seas on MIT App Inventor, HypeDyn ja Nu Echo kõnerakenduste tööriistad. Allikas: https://lwn.net/Articles/623349/ [aste: koondaja]
- **Logic-deduction:** Kawa murrab meie tootmiskaardi lihtsa reegli, et elus väljalase ja nähtav tootmine käivad koos: väljalase on 2020. aastast, aga tootmine on suur ja igapäevane, sest App Inventor kasutajad ei näe Kawat üldse. Nähtamatus on siin edu, mitte vaikus.
- **Logic-deduction:** See on sama kuju nagu AutoLISP pakis 32 ja Clarc pakis 41: keel elab peremehe sees ja peremehe kasutajad ei tea keele nime. Tootmiskaart peab eristama nähtavat ja nähtamatut tootmist.

## 4. Bigloo ja Hop: kolmkümmend aastat, uued sihtmärgid (vaiksemalt)

- **Fact:** Bigloo praegune väljalase on 4.7b, 2026. aasta september, Manuel Serrano Inria projekt aastast 1992. Allikas: http://www-sop.inria.fr/indes/fp/Bigloo/bib.html [aste: projekt]
- **Fact:** Bigloo allalaadimisleht näitab 4.7a 19. veebruaril 2026, 4.7b 21. septembril 2026 ja unstable 4. novembril 2026. Allikas: http://www-sop.inria.fr/indes/fp/Bigloo/download/ [aste: projekt]
- **Fact:** Hop on Manuel Serrano Lisp-laadne keel veebi jaoks, kirjutatud Bigloo Scheme'is, Inria rahastatud, stabiilne 3.6.0 juunis 2025. Allikas: http://en.wikipedia.org/wiki/Hop_(software) [aste: koondaja]
- **Fact (vaikus):** Bigloo nimelist tootmiskasutajat väljaspool Inria ja Hop ringi otsing ei andnud; leitud lehed räägivad kompileerimisest C, JVM ja WebAssembly sihtmärkidele, mitte ettevõtetest. Allikas: https://www.linuxlinks.com/bigloo-practical-scheme-compiler/ [aste: koondaja]
- **Logic-deduction:** Bigloo on vastupidine Kawa-le: väljalasked on värsked ja sihtmärke lisandub, aga nimeline tootmine on vaikus. Elus keel ja nähtav tootmine on kaks eri mõõtu, sama järeldus nagu LFE ja Gerbil pakis 41.

## 5. Clarc arhitektuur avalikest allikatest (vaiksemalt)

- **Fact:** dang kirjutas, et Arc ehitati ümber astmetesse: arc0 on põhi, arc1 on kirjutatud arc0-s ja päris Arc on kirjutatud arc1-s, nii et ainult arc0 tuleb kirjutada alussüsteemis, olgu see Racket, JS või Common Lisp. Allikas: https://news.ycombinator.com/item?id=21550123 [aste: esmaallikas]
- **Fact:** dang kirjutas samas kommentaaris, et astmeline ehitus kahandas Arc implementatsiooni umbes 500 rea võrra ja et Arc-to-JS nimi on Lilt ja Arc-to-Common-Lisp nimi on Clarc. Allikas: https://news.ycombinator.com/item?id=21550123 [aste: esmaallikas]
- **Logic-deduction:** Clarc ei ole Arc tõlge Common Lispi, vaid Arc uuesti ehitamine väikese tuuma peale ja tuuma vahetamine. See selgitab, miks implementatsiooni vahetus Racketilt SBCL-ile pakis 41 oli võimalik ilma rakendust ümber kirjutamata.
- **Theory (julgemalt):** Astmeline tuum on 1000-aastase tarkvara tegelik mehhanism: keel ja rakendus elavad tuumast kõrgemal ja tuum on vahetatav osa. Shen KLambda, Arc arc0 ja meie väidete vorm on kolm näidet samast kujust eri suurustes.

## 6. Marguse nurk ja tootmiskaardi parandus (julgemalt ja vaiksemalt)

- **Logic-deduction:** Tootmiskaart vajab neljandat lahtrit: nähtamatu tootmine, kus keel töötab iga päev, aga kasutajad ei tea seda, Kawa App Inventoris, AutoLISP CAD-is ja Clarc Hacker Newsis. Vaikus otsingus ei tähenda alati tootmise puudumist, mõnikord tähendab see nähtamatust.
- **Theory (julgemalt):** X Labi jaoks on Shen kõige huvitavam katmata murre, sest sequent calculus tüübid, Prolog ja pattern matching on ühes väikeses keeles ja 2026. aastal on selle ümber liikumine, revival ja JIT. See on hüpotees, mitte soovitus kohe ehitada.
- **Logic-deduction:** Marguse otsused ootavad ikka: aste alles jätta või mitte koos kahe lisareegliga, PicoLisp paigaldus käivituseks, värav BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1 kuni R5, päris võti punases tsoonis, tokenizer ja Babashka.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 42 kaart Sheni elustumise, Shen/JIT, Kawa nähtamatu tootmise, Bigloo ja Clarc astmete kohta.
- Järgmine järjekorrast: Shen süvitsi tüüpide ja Prologi koosmõju või tootmiskaardi neljas lahter tagasiulatuvalt vanade pakkide peal; Marguse otsused ootavad ikka.
- Tõestamata jäi: Shen/JIT AI kasutuse kinnitus ja tootmiskasutajad, Kawa praegune versioon App Inventori sees, Bigloo nimeline tootmine, Clarc koodi avalik osa.
