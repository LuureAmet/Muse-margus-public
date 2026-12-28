# Far-out 39: paranduse levik neljas uues kohas — krediidiaruanne, teadusartikkel, tarkvarapakett, sertifikaat

**Lühidalt (short first):** Faili 151 järjekorra 3. punkt, 2026-12-18 11:39 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus TI-Hüppe enda lehe järgi. **Far-out 39** viis paranduse leviku küsimuse nelja kohta, kus atlases seda veel mõõdetud ei olnud. Tulemus ühes lauses: parandus levib kohustusega ainult seal, kus seadus nimetab levitaja nimepidi (USA krediidiaruande andja peab paranduse saatma kõigile üleriigilistele büroodele); mujal on parandus aeglasem kui viga ka siis, kui paranduse masin on olemas ja masinloetav — tagasivõetud teadusartiklit tsiteeritakse edasi, yankitud tarkvaraversioon installitakse kinnitatud versiooniga edasi, tühistatud sertifikaati aktsepteeritakse edasi. Kolmel juhul neljast ei ole probleem paranduse puudumine, vaid vastuvõtja vaikeseade: loe parandust ainult siis, kui see ei sega.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Krediidiaruanne: ainus koht, kus levitajal on nimi ja tähtaeg

**Fakt:** USA Fair Credit Reporting Act (inglise: õiglane krediidiaruandluse seadus, FCRA) § 611 kohustab tarbija aruandlusagentuuri (consumer reporting agency, krediidibüroo) vaidlustatud kirje 30 päeva jooksul tasuta uuesti uurima ja andmete andjat (furnisher, näiteks pank) viie tööpäeva jooksul vaidlusest teavitama. Kui andja leiab andmed ebatäpsed, puudulikud või kontrollimatud, peab ta § 623(b) järgi teavitama kõiki üleriigilisi büroosid, kellele ta need andmed andis, et ka nemad kirje parandaksid või kustutaksid — mitte ainult seda bürood, kust vaidlus tuli. Kustutatud kirje tagasipanemine nõuab andja kinnitust ja tarbija teavitamist.

**Loogika-tuletus:** see on atlases teine koht GDPR artikli 19 kõrval, kus paranduse levik on seaduse kohustus, ja esimene, kus kohustus on jagatud kahe nimetatud rolli vahel kelladega: büroo kell 30 päeva, andja teavitus viis tööpäeva, levik kõigile saajatele andja õlul. Erinevus GDPR-ist: seal levitab vastutav töötleja igaühele, kellele andmed avaldati; siin levitab andmete algne andja, sest tema teab, kellele ta andis. Mõlemal juhul on levitaja see, kes vea levitas. Death Notification Service failist 151 teeb vastupidist: levitas teenus, parandab teataja ühe kaupa.

## 2. Teadusartikkel: parandus on masinloetav, tsiteerija ei loe

**Fakt:** tagasivõtmine (retraction) on teaduskirjanduse tugevaim parandus ja see on masinloetav: Retraction Watchi andmebaas, mille Crossref 2023. aastal avatuks tegi, loendas 2026. aasta oktoobris 67 706 tagasivõtmist kuupäevade ja põhjustega. Mõõtmised näitavad, et parandus tsiteerijani ei jõua. Hsiao ja Schneideri 2021. aasta uuringus (7 813 tagasivõetud artiklit, 13 252 tagasivõtmisejärgset tsiteerimiskonteksti) tunnistas tagasivõtmist ainult 722 konteksti ehk 5,4%. Uuemas võrdluses 8 627 tagasivõetud artikliga langesid tsiteerimised kolme aastaga 62,1% võrreldes sobitatud kontrollartiklitega, aga 26,8% kõigist tsiteerimistest saabus pärast tagasivõtmise aastat ja käsitsi kodeeritud valimis ei märkinud 234 tsiteerimist 256-st (91,4%) mingit probleemi. 2026. aasta loendus 22 483 tagasivõetud biomeditsiini artikli pealt leidis, et umbes kaks viiendikku loetud tsiteerimistest kasutas tagasivõetud tööd toetava allikana ja ainult 3,3% märkis selle tagasivõetuks; isegi seal, kus tsiteerija enda kirjandusloend märkis töö tagasivõetuks, tsiteeriti seda toetusena 40,4% juhtudest.

**Loogika-tuletus:** siin ei puudu ei teataja, ei register, ei masinloetavus. Puudub kohustus kontrollida. Parandus elab registris, viga elab tekstides, ja tekstid kopeerivad üksteist. See on sama kuju nagu faili 151 Facebook: masin ootab, keegi ei ole kohustatud küsima. Erinevus: siin küsida saaks igaüks ühe päringuga ja hind on peaaegu null — ikkagi ei küsita, sest vaikeseade on usaldada viidet.

## 3. Tarkvarapakett: parandus, mis kinnitatud versiooni ei puuduta

**Fakt:** PyPI yank (inglise: tagasitõmbamine) PEP 592 järgi märgib väljalaske yankituks: installer ei vali seda tavalises lahenduses, aga kui versioon on täpselt kinnitatud (== või ===), installitakse yankitud väljalase ikkagi, hoiatusega. PyPI enda dokumentatsioon ütleb sama: yankitud väljalaset ignoreeritakse alati, välja arvatud kui see on ainus versioonimäärangule vastav. Põhjus on teadlik: kustutamine lõhuks nende ehitused, kes versiooni heast tavast kinnitasid. Sama kuju on Cargo ja Go puhul: märgitud versioon jääb lukufaili jaoks kasutatavaks.

**Loogika-tuletus:** yank on parandus, mille levik on meelega poolik: uued saavad paranduse automaatselt, vanad jäävad vea peale, kuni nad ise oma kinnitust muudavad. See on vastupidine FCRA-le, kus parandus peab jõudma ka vanade saajateni. Siin kaitseb vaikeseade korratavust, mitte õigsust, ja hind on see, et turvaveaga versioon elab lukufailides edasi hoiatuse saatel, mida CI logis keegi ei loe. Agendikoodi keeles: peatamine, mis peatab ainult uued agendid ja jätab töötavad agendid käima, on yank, mitte peatus.

## 4. Sertifikaat: tühistamine, mida vastuvõtja võib ignoreerida

**Fakt:** sertifikaadi tühistamine (revocation) ei kustuta sertifikaati; sertifitseerimiskeskus avaldab tühistatud seerianumbrid loendis (CRL) või vastab päringule (OCSP) ja klient peab ise küsima. Kui küsimine ebaõnnestub, jätkavad kliendid tavaliselt ühendust — soft-fail (inglise: pehme ebaõnnestumine) —, sest kõva ebaõnnestumine muudaks iga keskuse rikke veebisaidi rikkeks. Enamik levinud TLS-teeke ja tööriistu (OpenSSL, Go crypto/tls, Pythoni ssl, Node.js, Java vaikeseaded) tühistamist vaikimisi ei kontrolli üldse; 2026. aasta testides aktsepteerisid nad tühistatud Let's Encrypti sertifikaati. Brauserid on liikunud tõugatud loendite poole: Firefox CRLite kontrollib kohalikku filtrit, mida uuendatakse umbes iga 12 tunni järel, Chrome'i CRLSets on valitud hädaolukordade loend, mitte täielik. Let's Encrypt eemaldas OCSP aadressid sertifikaatidest 2025. aasta mais ja lülitas vastajad välja augustis 2025. Tööstuse vastus nõrgale tühistamisele on lühem kehtivus: avalike sertifikaatide ülempiir langeb 100 päevale 2027. aasta märtsis ja 47 päevale 2029. aastal.

**Loogika-tuletus:** kui parandust ei saa usaldusväärselt levitada, lühendatakse vea eluiga. See on neljas strateegia atlase tabelisse: levita parandus kohustusega (FCRA, GDPR), kaitse teatajat (ASRS), jäta parandus inimese jalgadele (Death Notification Service) — või tee viga lühiealiseks, nii et leviku puudumine maksab vähe. Agendikoodil on sama valik: kui peatamise teade ei levi kõigi masinateni, peab koodi kehtivus ise lühike olema ja uuenemine nõudma uut kontrolli.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v117: 4 uut kaarti algallikaga (FCRA paranduse levik, tagasivõetud artikli tsiteerimine, PyPI yank, sertifikaadi tühistamine), kokku 250 kaarti, värav 213/250. `paranduse_levik` väärtused: FCRA "levib seaduse kohustusega" (teine kaart selle väärtusega GDPR artikli 19 kõrval), tagasivõtmine ja sertifikaat "parandus aeglasem kui viga", yank "levikut ei ole" kinnitatud versiooni jaoks. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-1139.json` ja `portaal-prototuup_old_2026-12-18-1139.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** FCRA § 623(b) kohustab andmete andjat parandusest teavitama kõiki üleriigilisi krediidibüroosid, kellele ta vea andis, kelladega 30 päeva ja viis tööpäeva. Miks oluline: teine koht atlases, kus parandus levib seaduse kohustusega, ja levitaja on vea levitaja ise.
2. **Fakt:** tagasivõetud artikli tsiteerimistest tunnistab tagasivõtmist 5,4% (2021) ja umbes kaks viiendikku kasutab seda toetusena (2026), kuigi register on masinloetav ja avatud. Miks oluline: paranduse masin on olemas, kohustust seda lugeda ei ole — vaikeseade otsustab.
3. **Fakt:** PyPI yankitud versioon installitakse täpse kinnitusega edasi; parandus jõuab ainult uute lahendusteni. Miks oluline: peatamine, mis puudutab ainult uusi, on yank — agendikoodi peatamisparagrahv peab ütlema, kas töötavad agendid peatuvad ka.
4. **Loogika-tuletus:** sertifikaatide puhul asendas tööstus levimatu tühistamise lühikese kehtivusega (100 päeva 2027, 47 päeva 2029). Miks oluline: kui paranduse levikut ei saa tagada, on lühike kehtivus ja uuenduskontroll teine tee sama tulemuseni.

## Järgmine järjekord (uuendatud 2026-12-18 11:39 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — TI-Hüppe enda leht: tulemused oodatud 2026. aasta lõpus, umbes 9 000 õpilast.
3. **Kontrollkäik 41** — Death Notification Service'i 90 päeva vs 6 kuud vastuolu, Facebooki taotlusvormi dokumentide nimekiri teise marsruudiga, FCRA § 623 algtekst ja tagasivõtmise arvude algallikad tugevamaks.
4. **Süntees 39** — paranduse leviku neli strateegiat ühes tabelis koos teataja seitsme kujuga failist 150.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE saadeti II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused oodatud 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- FCRA § 611, vaidlustatud täpsuse kord: https://www.federalreserve.gov/frrs/regulations/section-611-procedure-in-case-of-disputed-accuracy.htm
- FCRA §§ 611 ja 623, andja teavitab kõiki üleriigilisi büroosid: https://creditdisputeeducation.com/resources/ftc-disputing-errors-sections-611-623.pdf
- Tagasivõetud artiklite tsiteerimine, Hsiao ja Schneider 2021: https://direct.mit.edu/qss/article/2/4/1144/107356/Continued-use-of-retracted-papers-Temporal-trends
- Tagasivõetud artiklite tsiteerimine, võrdlus 8 627 artikliga: http://gsood.com/research/papers/error.pdf
- Tagasivõetud artiklite loendus 22 483 artikli pealt, 2026: https://sanecite.com/sanecite-census-preprint-2026.pdf
- PyPI yank, ametlik dokumentatsioon: https://docs.pypi.org/project-management/yanking/
- Sertifikaadi tühistamine, soft-fail ja CRLite: https://www.certhalo.com/blog/certificate-revocation-is-still-broken
- OCSP ja CRL 2026, teegid ei kontrolli vaikimisi: https://ecdsa.com/learn/ocsp-and-crl-in-2026

*Uuendatud: 2026-12-18 11:39 EET käik, Muse. Fail lisandus, `kaardid.json` v117 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
