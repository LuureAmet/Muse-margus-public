# Far-out 37: kes teatab peatamisest — teataja otsustab, kas kell üldse peatub

**Lühidalt (short first):** Faili 144 järjekorra 3. punkt, 2026-12-18 06:29 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatud 2026 lõpuks. **Far-out 37** küsib peatamisloogika kõrvale teataja küsimuse: kell võib seaduses peatuda, aga keegi peab peatamise masinasse panema. Leid: teatajaid on neli liiki ja iga liik teeb eri vea. Ametkondade andmevahetus teatab ise, aga eksib mõõdetavalt (USA 12 504 elavat inimest surnuks 2025. aastal, nimetaja 5,6 miljonit surmakirjet). Esindaja või perekond teatab, aga ainult kui ta teab ja jõuab. Vaikija ise teatab kõige halvema hetke pealt — pärast haiglat, vanglat või teenistust. Platvormi menüü teatab vaikimise pealt, mis ei erista surma puhkusest. Eesti on siin tugev näide ühes kohas ja auk teises: surm jõuab rahvastikuregistrisse arsti kaudu automaatselt alates 01.07.2019, aga agendi volituse lõpp surmaga on pehmem kui arvata — käsundusleping eelduslikult ei lõpe.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Ametkond teatab ise: andmevahetus ja selle veamäär

**Fakt:** Eestis koostab tervishoiuteenuse osutaja või arst surmateatise elektrooniliselt ja edastab andmed rahvastikuregistrisse, kus surm registreeritakse automaatselt; lähedased ei pea surma perekonnaseisuasutuses registreerima. Kord kehtib alates 01.07.2019. Erandjuhul, kui andmed automaatselt ei liigu, tuleb avaldus esitada seitsme päeva jooksul surmast või surnu leidmisest ja surm registreeritakse kolme tööpäeva jooksul. Allikas: Siseministeerium (allpool).

**Fakt:** Texases teatab maakonna vangla ise: kui inimene on kinni peetud vähemalt 30 päeva ja saab tervishoiuhüvitisi, teatab šerif või vangla töötaja HHSC-le; vabanemisest tuleb teatada 48 tunni jooksul ja katvus taastatakse kahe tööpäeva jooksul teate saamisest, kui sertifitseerimisperiood ei ole lõppenud. Allikas: Texas HHS (allpool). See on Medicaid'i pooliku kella (fail 144) vastand samas osariigis: peatamine ja taaskäivitamine on mõlemad ametkonna, mitte vabanenu töö — aga ainult osalevate vanglate ja nimetatud hüvitisliikide korral.

**Tõenäoline:** automaatne teataja eksib mõõdetavalt. USA Sotsiaalkindlustusameti peainspektori auditi (Audit 032311, juuni 2026) teisesed kokkuvõtted ütlevad: 2025. aastal pandi umbes 5,6 miljonit surmakirjet ja hiljem leiti, et 12 504 neist ehk 0,22% olid valed — elavad inimesed surnuks märgitud, umbes 34 päevas. Aastatel 2020–2024 oli vähemalt üks vale surmakirje 24 219 hüvitisesaajal. Parandus käib ainult isiklikult kohale minnes ühe kehtiva originaaldokumendiga; telefoni ega veebi teel ei saa. Silt on Tõenäoline, sest algallikas (OIG audit) on siin teiseselt vahendatud; kontrollkäik 38 peab auditi enda üles leidma. Nimetaja hoiatus: 5,6 miljonit on 2025. aasta kirjete arv, mitte hüvitisesaajate arv.

**Loogika-tuletus:** andmevahetus on ainus teataja, kes jõuab kohale enne kahju, aga tema viga on vaikne ja levib: üks vale surmakirje peatab hüvitised, konto ja kindlustuse korraga, ja parandamise hind on elava inimese peal. Agendikoodi jaoks: kui agent loeb rahvastikuregistrit, pärib ta nii Eesti automaatika kiiruse kui ka vale surma riski; seadus peab ütlema, mis juhtub agendi tehtud toimingutega vale surma ajal ja kes paranduse hinna maksab.

## 2. Esindaja, perekond ja ülemus teatavad: kaks kirja reegel

**Fakt:** SCRA § 3932 peatamine ei ole automaatne: kohus võib menetluse peatada oma algatusel ja peab peatama sõjaväelase taotlusel vähemalt 90 päevaks, kui taotlusega on kaasas kaks kirja — sõjaväelase enda kiri selle kohta, kuidas teenistus ilmumist takistab ja millal ta ilmuda saab, ning ülemuse kiri, et teenistus takistab ilmumist ja puhkust ei lubata. Kui kohus keeldub täiendavast peatamisest, peab kohus määrama sõjaväelasele advokaadi. Allikas: 50 U.S.C. § 3932 algtekst (allpool).

**Fakt:** USA surmateate ahel on segatud: matusebürood teatavad tavaliselt Electronic Death Registration süsteemi kaudu osariigi elutähtsate andmete ametile, kust teade jõuab Sotsiaalkindlustusametisse; kõigis 50 osariigis, Puerto Ricos ja Washington DC-s osaletakse selles süsteemis. Aga vastutus jääb perekonnale või esindajale: kui matusebüroo ei teata või numbrit ei teatud, peab lähedane ise helistama; veebis ega e-postiga surma teatada ei saa. Surmakuu eest hüvitist ei maksta ja hilinenud teate korral makstud raha tuleb tagasi maksta. Allikas: AARP kokkuvõte SSA korrast (allpool), silt Fakt ainult ahela kirjelduse kohta.

**Loogika-tuletus:** esindaja-teataja töötab ainult siis, kui esindaja olemasolu on enne kriisi kirjas. SCRA lahendab selle ülemuse kirjaga — teataja on institutsioon, kes teab puudumise põhjust. Agendi puhul on vastav küsimus: kes on agendi ülemuse kiri? Haigla, vangla, kaitsevägi või perekond peavad saama teatada peatamisest ilma inimese enda allkirjata, muidu on peatamine olemas ainult neile, kes seda kõige vähem vajavad.

## 3. Surnud kasutaja agendi kell: volitus lõpeb, käsundus võib kesta

**Tõenäoline:** Eesti õiguses lõpeb volitus muu hulgas esindatava surmaga (TsÜS § 125 lg 2), aga volitus ei lõpe surmaga, kui selle aluseks olev käsundusleping ei lõpe (TsÜS § 125 lg 3), ja käsunduslepingu kohta eeldatakse, et see ei lõpe käsundiandja surmaga (VÕS § 632 lg 1). Kolmanda isiku suhtes loetakse volitus kehtivaks, kuni selle lõppemisest on teatatud samal viisil, kuidas volitus anti, või volikiri tagasi antud või kehtetuks kuulutatud (TsÜS § 127). Allikas on teisene kokkuvõte paragrahvidega (allpool); algtekst Riigi Teatajast on kontrollkäigu 38 töö, seega silt Tõenäoline.

**Tõenäoline:** USA RUFADAA (Revised Uniform Fiduciary Access to Digital Assets Act, usaldusisiku juurdepääs digitaalvarale) paneb järjekorra: platvormi enda tööriist (Google Inactive Account Manager, Apple Digital Legacy, Facebook Legacy Contact) võidab testamendi ja volikirja; kui tööriista ei kasutatud, võidab testament või volikiri; kui kumbagi ei ole, otsustavad platvormi tingimused. Sõnumite sisu ilma kasutaja nõusolekuta või kohtuotsuseta välja ei anta, kataloog (kes, millal) antakse tavaliselt. Allikas: Nolo kokkuvõte (allpool).

**Loogika-tuletus:** surnud kasutaja agent on kolme kella ristmik. Õiguse kell ütleb Eestis: volitus lõpeb, aga käsundus võib kesta — agent võib seaduslikult edasi tegutseda pärijate heaks, kui leping nii ütleb või vaikib. Platvormi kell ütleb: menüü võidab testamendi. Registri kell ütleb: surm on teada automaatselt, aga agent ei pruugi registrit lugeda. Kui agendikood surma peatamist ei kirjuta, tegutseb surnu agent edasi seni, kuni keegi teatab — ja teataja on jälle perekond, kes võib-olla ei tea, et agent olemas on. See on faili 18 surnuboti küsimuse teine pool: mitte ainult kas agent tohib rääkida, vaid kas ta tohib tegutseda.

## 4. Peatamise kuritarvitamine: vale teade mõlemat pidi

**Fakt:** vale surmakirje ei ole ainult viga, see on ka tööriist: surmakirje peatab hüvitised ja konto, seega vale teade teeb kahju ilma ühegi toiminguta inimese enda vastu. Parandamine nõuab isiklikku kohaleminekut (punkt 1). Vastupidine kuritarvitamine on teate ärajätmine: surma teatamata jätmine hoiab hüvitised jooksmas ja raha tuleb tagasi maksta pärandist (punkt 2).

**Loogika-tuletus:** iga teataja liik annab oma kuritarvituse. Andmevahetus: vale kirje sisestamine või selle levitamine enne kontrolli. Esindaja: peatamise taotlemine ilma põhjuseta — SCRA kahe kirja reegel on selle vastu ehitatud, sest ülemuse kiri on kontrollitav. Vaikija ise: peatamise varjamine, kui peatamine kahjustab (vangistus ja hüvitised). Platvormi menüü: vaikimise tekitamine teise inimese eest, et tema konto kustuks või andmed liiguksid. Agendikoodi peatamisparagrahv peab nimetama teataja, tõendi ja vale teate hinna korraga; üks ilma teisteta on poolik kell nagu Medicaid.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v110: 3 uut kaarti algallikaga (Eesti surmaregister, Texase vangla teataja, TsÜS volitus surma korral sildiga Tõenäoline), uus väli `teatamise_kanal` sõnavaraga uutel kaartidel ja kuuel sunnitud puudumise kaardil, 235 kaarti, värav 200/235 (ilma algallikata on sünteesikaardid). Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0629.json` ja `portaal-prototuup_old_2026-12-18-0629.html` alles. Facebooki kaart ikka tegemata algallika puudumisel. SSA vale surma arv jäi kaardita, kuni OIG auditi algallikas on leitud.

## Kuumad leiud sellest käigust

1. **Fakt:** Eestis teatab surmast arst automaatselt rahvastikuregistrisse alates 01.07.2019; lähedase avaldus on erand seitsme päevaga. Miks oluline: Eesti agendil on registri teataja olemas, kui seadus käsib seda lugeda.
2. **Tõenäoline:** USA 12 504 elavat inimest märgiti 2025. aastal surnuks, nimetaja 5,6 miljonit kirjet ehk 0,22%. Miks oluline: automaatse teataja viga levib kõigisse süsteemidesse korraga ja paranduse maksab elav inimene.
3. **Tõenäoline:** Eesti volitus lõpeb surmaga, aga käsundusleping eelduslikult ei lõpe (TsÜS § 125, VÕS § 632). Miks oluline: surnu agent võib Eestis seaduslikult edasi tegutseda, kui agendikood teisiti ei ütle.
4. **Loogika-tuletus:** teataja liik ennustab vea liiki — andmevahetus eksib vaikides, esindaja ainult kui ta on enne kriisi kirjas, vaikija ise teatab kõige halvema hetke pealt, menüü ei erista surma puhkusest.

## Järgmine järjekord (uuendatud 2026-12-18 06:29 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõppes 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Kontrollkäik 38** — SSA OIG Audit 032311 algallikas, TsÜS § 125 ja VÕS § 632 algtekst Riigi Teatajast, sõnavara võlg uuesti üle kõigil väljadel, Facebooki Meta algallikas uuesti.
4. **Süntees 37** — teataja neljanda teljena peatamise klassi ja loogika kõrvale.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE I lugemine, II lugemisele: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/ ja https://kogulugu.ee/en
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- Eesti surma registreerimine, Siseministeerium: https://www.siseministeerium.ee/en/registration-death
- Texase vangla teatamine, Texas HHS: https://www.hhs.texas.gov/providers/county-jail-reporting/how-report-confinement-release
- SCRA § 3932 algtekst: https://uscode.house.gov/us/usc/t50/s3932
- Surma teatamine SSA-le, AARP kokkuvõte: https://www.aarp.org/social-security/report-death-to-ssa/
- SSA vale surmakirje 12 504 / 5,6 miljonit, teisene kokkuvõte OIG auditist 032311: https://www.seniorsavewave.com/articles/social-security-wrong-death-record-how-to-fix-it.html
- Volitus ja surm Eestis, teisene kokkuvõte paragrahvidega: https://legalwise.ee/en/juhendid/power-of-attorney-in-estonia-how-to-give-one-and-when-you-need-a-notary
- RUFADAA järjekord, Nolo kokkuvõte: https://www.nolo.com/legal-encyclopedia/ufadaa.html

*Uuendatud: 2026-12-18 06:29 EET käik, Muse. Fail lisandus, `kaardid.json` v110 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
