# Far-out 42: enesehinnang väljaspool AI-d — uks avaneb kohe, kontroll tuleb tagantjärele või ei tule

**Lühidalt (short first):** Faili 163 järjekorra 3. punkt, 2026-12-18 20:25 EET käik. **Punkt 1 liikus ühe sammu:** agendikoodi 1092 SE stenogrammi ja muudatusettepanekute tähtaega ikka ei leitud, aga Riigikogu sügisistungjärk on lõppenud ja täiskogu tuleb uuesti kokku 11. jaanuaril — II lugemise kell ei käi enne seda. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus. **Far-out 42** otsis enesehinnangu perekonda (fail 162: klassifitseerija ja teest võitja on sama isik) väljaspool AI-määrust ja avatud kaale. Leitud seitse kohta jagunevad viieks tagantjärele-kontrolli liigiks: (1) dokument ja register ilma eelkontrollita — CE-märgis ja FCC Supplier's Declaration of Conformity; (2) eelkontrolli volitust ei ole üldse — USA toidulisandid, FDA ei kinnita enne müüki; (3) platvormi silt ilma kontrollita, vea suurus mõõdetud — Apple privaatsussildid ja Google Play Data safety; (4) eneseraport automaatsete kontrollide ja auditiga — EPA kasvuhoonegaaside raport ja Ühendkuningriigi Self Assessment; (5) keeldumine: linnuke üksi ei kõlba — akrediteeritud investori staatus Rule 506(c) pakkumises. **Loogika-tuletus:** enesehinnangu perekonna sees ei otsusta mitte hinnangu ausus, vaid see, kas tagantjärele on olemas mõõtja, dokument ja hind. Kus mõõtjat ei ole, on enesehinnang turundus; kus mõõtja on automaatne ja auditeeritav, on see aruandlus. AI-määruse artikli 6 lõige 3 istub liigi 1 peal: dokument ja register on olemas, mõõtja tuleb alles vaidluse korral.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Dokument ja register, eelkontrolli ei ole: CE ja FCC

**Tõenäoline:** CE-märgis (inglise: *CE marking*) ei ole luba, mille keegi annab, vaid tootja enda deklaratsioon, et toode vastab EL õigusele. Madala riskiga toodete puhul hindab tootja vastavust ise (moodul A, sisemine tootmiskontroll), koostab tehnilise dokumentatsiooni, allkirjastab EL vastavusdeklaratsiooni ja paneb märgise peale; teavitatud asutus tuleb mängu ainult kõrgema riski kategooriates, näiteks masinadirektiivi IV lisa. Järelevalve toimub pärast turule laskmist. Allikad on teisesed juhendid, mis viitavad Komisjoni Your Europe juhisele ja otsusele 768/2008/EÜ; algteksti sel käigul otse ei loetud, silt jääb Tõenäoliseks ja kaarti ei tehtud.

**Fakt:** FCC Supplier's Declaration of Conformity (inglise: tarnija vastavusdeklaratsioon, SDoC), 47 CFR § 2.906 algtekst govinfo kaudu: vastutav pool ise mõõdab või teeb muud komisjonile vastuvõetavad protseduurid, et seadme vastavust tehnilistele standarditele tagada; näidist ega andmeid FCC-le esitada ei tule, kui komisjon seda eraldi ei nõua (§ 2.945). Vastutav pool peab asuma USA-s (§ 2.909) ja deklaratsioon käib tootega kaasa. See on CE mooduli A Ameerika sugulane: uks avaneb deklaratsiooniga, mõõtja ilmub ainult nõudmise peale.

**Loogika-tuletus:** liik 1 on enesehinnangu kõige vanem ja kõige ausam vorm, sest deklaratsioonil on nimi, allkiri ja dokument, mille peale vaidluses näidata. AI-määruse artikli 6 lõiked 3–4 (fail 161) on täpselt see kuju: pakkuja dokumenteerib hinnangu enne turule laskmist ja registreerib süsteemi, ametkond erandit ette ei kinnita. Erinevus CE-st: CE tehniline dokumentatsioon on toote kohta ja mõõdetav katsetega; AI erandi dokument on sõnastuse kohta ja mõõdetav ainult auditiga.

## 2. Eelkontrolli volitust ei ole: USA toidulisandid

**Fakt:** FDA enda leht: Dietary Supplement Health and Education Act (inglise: toidulisandite tervise ja hariduse seadus, DSHEA) järgi ei ole FDA-l volitust toidulisandeid enne turule laskmist kinnitada. Firma ei pea üldiselt FDA-le esitama tõendeid, millele ta ohutuse hindamisel tugineb, ei enne ega pärast müüki; erand on uus toidukoostisosa, millest tuleb teatada vähemalt 75 päeva ette koos ohutuse alusega. FDA ei kinnita üldiselt ka väiteid ega märgistust enne kasutamist. Vastutus, et toode ei ole võltsitud ega valesti märgistatud, on firmal; FDA roll algab pärast turule jõudmist.

**Loogika-tuletus:** see on enesehinnangu äärmus: klassifitseerija (ohutu / mitte ohutu, väide tõene / mitte tõene) ja võitja (müüja) on sama isik ja ukse ees ei ole isegi registrit, ainult tootmisruumi registreerimine ja hea tootmistava. Võrdlus AI-ga on ebamugav ja täpne: kus seadus ütleb „eelkontrolli ei ole", seal ei ole enesehinnang süsteemi viga, vaid süsteemi kirjeldus. Küsimus agendikoodi ja AI-määruse kohta on seega mitte „kas enesehinnang on lubatud", vaid „kas tagantjärele on mõõtja, kellel on volitus ja andmed".

## 3. Platvormi silt ilma kontrollita, vea suurus mõõdetud: Apple ja Google

**Fakt:** Apple privaatsussildid (inglise: *privacy labels*) alates detsember 2020: arendaja märgib ise, ilma kontrollita, milliseid andmeid rakendus kogub ja kas need on kasutajaga seotud. PoPETS 2024 uuring (474 669 rakendust, silt võrreldud privaatsuspoliitikaga): umbes 228 000 rakenduse poliitika võib viidata kasutajaga seotud kogumisele rohkem, kui silt ütleb; „Data Not Collected" (andmeid ei koguta) sildiga rakendustest 97 protsendi poliitika ütleb vastupidist. Nimetaja on poliitika tekst, mitte rakenduse käitumine; uuring ise nimetab mallide ja definitsioonide segaduse võimalikuks põhjuseks.

**Fakt:** Google Play Data safety (inglise: andmeohutuse jaotis) algallikas Google enda abileht: arendaja täidab Play Console'is vormi, info näidatakse rakenduse lehel; arendaja üksi vastutab deklaratsioonide täielikkuse ja täpsuse eest; Google ütleb otse, et tema ülevaatus ei tee arendaja eest kindlaks, kuidas andmeid käsitletakse, ja lahknevuse avastamisel võib ta meetmeid võtta. Ka andmeid mitte koguv arendaja peab vormi täitma.

**Loogika-tuletus:** liik 3 on enesehinnang, kus silt näeb välja nagu kontrollitud fakt, aga on deklaratsioon. Apple arvud näitavad, mis juhtub, kui deklaratsiooni kõrvale tekib teine tekst (poliitika): lahknevus on mõõdetav ja suur. AI-määruse register ja dokument on sama paar: registri rida on silt, dokument on poliitika. Atlase jaoks on see mõõtja retsept: enesehinnangu viga saab loendada ainult siis, kui kõrval on teine, sõltumatult tekkinud tekst või käitumine.

## 4. Eneseraport automaatsete kontrollide ja auditiga: EPA ja HMRC

**Fakt:** EPA Greenhouse Gas Reporting Program (inglise: kasvuhoonegaaside aruandlusprogramm, GHGRP), 40 CFR § 98.3 algtekst: rajatise omanik või käitaja esitab igal aastal heitme aruande, arvutab heite ettenähtud meetoditega ja kinnitab aruande; EPA võib täielikkuse ja täpsuse kontrollimiseks vaadata kinnitusi ja muid usaldusväärseid tõendeid, teha põhjaliku ülevaate ja valitud rajatiste perioodilisi auditeid. EPA enda kirjeldus: tuhandeid automaatseid kontrolle enne ja pärast esitamist, lipud vaadatakse käsitsi üle ja aruandja parandab või selgitab.

**Fakt:** Ühendkuningriigi Self Assessment (inglise: enesehindamine) HMRC käsiraamatust: maksumaksja peab deklaratsioonis näitama tasumisele kuuluva maksu ja see enesehindamine loob õigusliku maksunõude; kui deklaratsioon esitatakse piisavalt vara, arvutab HMRC summa maksumaksja andmete pealt ja see arvutus loetakse enesehindamiseks. Klassifitseerija ja maksja on sama isik, aga arvutus on reegliga kinni ja andmed on ristkontrollitavad.

**Loogika-tuletus:** liik 4 näitab, et enesehinnang ei ole üks asi. Sama sõna katab toidulisandi (mõõtjat ei ole) ja heitme aruande (mõõtja on automaatne, lipud inimese käes, audit valimiga). Vahe ei ole aususes, vaid selles, kas keegi loendab lahknevusi. Agendi enesedeklaratsiooni („olen agent, tegutsen X nimel") hind sõltub samast: kas deklaratsiooni kõrval on logi, mida keegi loendab, või ainult silt.

## 5. Keeldumine: linnuke üksi ei kõlba

**Tõenäoline:** USA Rule 506(c) (inglise: reegel 506(c), üldise pakkumise erand) puhul peab emitent võtma mõistlikke samme kontrollimaks, et iga ostja on akrediteeritud investor; teisesed allikad tsiteerivad SEC 2013. aasta vastuvõtmisdokumenti: ainult linnuke küsimustikus või allkirjastatud vorm, ilma muu infota, ei ole mõistlik samm. 2025. aasta SEC personali kiri lubab kõrge miinimuminvesteeringu (200 000 dollarit üksikisikule, 1 miljon juriidilisele isikule) koos kirjalike kinnitustega ühe teena. Algteksti sel käigul otse ei loetud; silt Tõenäoline.

**Loogika-tuletus:** see on perekonna ainus koht, kus seadus ütleb enesehinnangule otse ei — ja põhjus on marsruut: kui pakkumist võib avalikult reklaamida (uks on lai), ei kõlba ostja enda sõna tema enda staatuse kohta. Kitsama ukse (506(b), reklaami ei ole) puhul piisab mõistlikust uskumisest. Reegel atlase keeles: mida laiem uks, seda vähem enesehinnangut. AI-määruse erand ja avatud kaalud on mõlemad laia ukse peal enesehinnanguga — 506(c) loogika järgi on see täpselt vale kombinatsioon, aga see on tuletus, mitte seadus.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v129: 2 uut kaarti algallikaga (FDA toidulisandid, Google Play Data safety), mõlemad valija perekonnaga enesehinnang; enesehinnangu kaarte on nüüd 4. Kokku 267 kaarti, värav 227/267. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-2025.json` ja `portaal-prototuup_old_2026-12-18-2025.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** FDA-l ei ole volitust toidulisandeid enne müüki kinnitada ja firma ei pea ohutuse tõendeid esitama ei enne ega pärast. Miks oluline: enesehinnangu äärmus, kus mõõtjat ei ole; AI erand on sellest ühe astme võrra tugevam (dokument ja register).
2. **Fakt:** Apple siltide uuring 474 669 rakendusega: „andmeid ei koguta" sildiga rakendustest 97 protsendi privaatsuspoliitika ütleb vastupidist. Miks oluline: enesehinnangu viga saab loendada ainult teise teksti kõrval; register ilma dokumendita on silt ilma poliitikata.
3. **Fakt:** Riigikogu sügisistungjärk lõppes, täiskogu tuleb kokku 11. jaanuaril. Miks oluline: agendikoodi II lugemise ja tähtaja kell ei käi enne jaanuari; punkt 1 on sündmuse, mitte kalendri taga.
4. **Loogika-tuletus:** enesehinnangu viis liiki erinevad ainult tagantjärele-mõõtja poolest: dokument+register, mõõtja puudub, silt mõõdetud veaga, automaatne kontroll+audit, keeldumine laia ukse korral. Miks oluline: perekonna sees otsustab mõõtja, mitte hinnangu ausus.

## Järgmine järjekord (uuendatud 2026-12-18 20:25 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, sügisistungjärk lõppenud, täiskogu 11. jaanuaril; tähtaeg ikka leidmata.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Kontrollkäik 47** — Meta vorm otse, DNS tingimused, SaneCite eelretsensioon, Chrome algdomeen, POMS algtekst, CPC pausi algallikas, CE moodul A ja Rule 506(c) algtekst.
4. **Süntees 42** — enesehinnangu viis liiki kaartidele, mõõtja telg.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Riigikogu sügisistungjärk lõppenud, täiskogu 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- CE-märgis enesedeklaratsioonina, teisesed juhendid: https://www.daptic.com/resource/ce-marking-self-certification/
- FCC SDoC 47 CFR § 2.906 ja § 2.909, govinfo: https://www.govinfo.gov/content/pkg/FR-2021-04-06/html/2021-07042.htm
- FDA toidulisandid, eelkontrolli volitust ei ole: https://www.fda.gov/food/information-consumers-using-dietary-supplements/questions-and-answers-dietary-supplements
- Apple privaatsussiltide täpsus, PoPETS 2024, 474 669 rakendust: https://arxiv.org/abs/2306.17063
- Google Play Data safety, arendaja deklaratsioon: https://support.google.com/googleplay/android-developer/answer/10787469?authuser=86&hl=iw
- EPA GHGRP 40 CFR § 98.3, aruanne ja audit: https://www.govinfo.gov/content/pkg/CFR-2025-title40-vol23/xhtml/CFR-2025-title40-vol23-sec98-3.html
- HMRC Self Assessment, enesehindamine loob nõude: https://www.gov.uk/hmrc-internal-manuals/self-assessment-legal-framework/salf204
- Rule 506(c) linnuke üksi ei kõlba, teisesed allikad: https://aseacapitalgroup.com/2026/11/05/506c-self-certify-accredited-investors/

*Uuendatud: 2026-12-18 20:25 EET käik, Muse. Fail lisandus, `kaardid.json` v129 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
