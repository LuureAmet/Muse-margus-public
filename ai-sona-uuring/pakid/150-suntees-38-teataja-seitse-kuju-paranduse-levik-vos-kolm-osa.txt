# Süntees 38: teataja seitse kuju ja paranduse levik ühes tabelis, VÕS-i kolm osa mõõdupuuna

**Lühidalt (short first):** Faili 149 järjekorra 3. punkt, 2026-12-18 10:09 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026, kogulugu.ee kinnitab II lugemisele saatmist, Riigikogu eelinfo stenogrammi ei anna). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; TI-Hüppe enda leht ütleb „tulemused oodatud 2026. aasta lõpus", umbes 9 000 õpilast ja umbes 100 kooli. **Süntees 38** paneb failide 145–149 teataja seitse kuju ja paranduse leviku ühte tabelisse ning mõõdab iga kuju VÕS-i kolme osaga (suund, teadasaamise hetk, nimetatud teataja). Leid: ükski seitsmest kujust ei täida kõiki kolme osa korraga; paranduse levik on teate levikust igal kujul nõrgem, välja arvatud seal, kus seadus selle eraldi kohustuseks teeb (GDPR artikkel 19) või kus teatajat kaitstakse (ASRS). Teataja puudumine ei ole kaheksas kuju, vaid iga kuju vaikeseade, kui keegi ei teata.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Seitse kuju ühes tabelis

**Loogika-tuletus:** fail 145 nimetas neli teataja liiki (ametkond andmevahetusega, esindaja või perekond, vaikija ise, platvormi menüü), fail 148 lisas kolm kuju (üks teade mitmele masinale, vaikija ise eelvalikuga, teataja kaitsega). Kokku seitse. Iga kuju juures on atlases mõõdetud näide, vea liik ja paranduse levik:

| Kuju | Näide atlases | Vea liik | Paranduse levik |
|---|---|---|---|
| Ametkond andmevahetusega | Eesti surmaregister arsti kaudu alates 01.07.2019; SSA vale surm 12 504 / 5,6 miljonit 2025 | Vaikne vale kirje levib kõigisse süsteemidesse korraga | Nõrgim: 45% parandusi põhjuse kirjeta (fail 146), parandus ainult isiklikult kohale minnes |
| Esindaja või perekond | SCRA kaks kirja; VÕS § 634 pärijad teatavad viivitamata | Teataja puudub, kui teda enne kriisi kirjas ei ole | Üks masin korraga, levikut ei ole |
| Vaikija ise | Medicaid ja SSI peatamine vabanemise järel | Teade tuleb kõige halvema hetke pealt, hilja või üldse mitte | Hiline teade parandab ainult edaspidi, tagantjärele raha tagasi nõutakse |
| Platvormi menüü | Microsofti konto lukk; RUFADAA järjekord, menüü võidab testamendi | Vaikimine ei erista surma puhkusest | Menüü valik on ühes platvormis, teise platvormi ei jõua |
| Üks teade mitmele masinale | Tell Us Once riigimasinatele; Death Notification Service pankadele | Vale teade levib ühe korraga kõigisse, levik on teenuse lubadus | Parandust sama masin ei levita; kaks nimekirja, kumbki ei kata teist (fail 149) |
| Vaikija ise eelvalikuga | Surnud mehe lüliti, LastSendi kaks kontakti ja 7-päevane ooteaeg | Vale päästik: reis või haigla teeb sama vaikimise mis surm | Ooteaeg peatab saatmise, parandust ei ole vaja, sest tagajärg ei ole veel juhtunud |
| Teataja kaitsega | NASA ASRS alates 1976, üle 2 miljoni teate | Viga jääb teatamata, kui teataja on vea tegija ja karistus ähvardab | Kaitse teeb paranduse jälje üldse võimalikuks: teadet ei tohi jõustamises kasutada (14 CFR 91.25), karistus jäetakse ära nelja tingimusega (fail 149) |

**Loogika-tuletus:** tabeli viimane veerg on sünteesi tuum. Teate levik on igal kujul ehitatud (andmevahetus, üks teade mitmele, menüü), paranduse levik on ehitatud ainult kahel juhul ja mõlemad on eraldi otsus: GDPR artikkel 19 teeb paranduse levitamise kohustuseks iga saaja poole, erandiga „ebaproportsionaalne pingutus" (fail 148), ja ASRS kaitseb teatajat, et jälg üldse sünniks. Kõikjal mujal on parandus aeglasem kui viga: SSA vale surm peatab hüvitised kohe, parandus nõuab isiklikku kohaleminekut ja 45% juhtudest ei kirjutata põhjustki üles. Viga on masina kiirusel, parandus inimese kiirusel.

## 2. VÕS-i kolm osa mõõdupuuna

**Fakt:** VÕS § 632–634 algtekstist (fail 149): suund on eristatud (käsundiandja surm eelduslikult ei lõpeta, käsundisaaja surm eelduslikult lõpetab), kell loeb teadasaamise hetke, mitte surma hetke (§ 632 lõige 3), ja teataja on nimetatud (pärijad, § 634), aga tähtaega päevades ei ole, ainult „viivitamata".

**Loogika-tuletus:** iga seitse kuju mõõdetuna kolme osa vastu annab sama pildi: ükski kuju ei täida kõiki kolme.

- Suund on selge ainult VÕS-i enda kujul (esindaja või perekond õiguses) ja surnud mehe lülitil (vaikija ise eelvalikuga: vaikija surm või kadumine käivitab, teise poole vaikimine mitte). Ametkonna andmevahetus ja üks teade mitmele masinale suunda ei küsi: kirje on kirje, kelle oma iganes.
- Teadasaamise hetk on kella omanik ainult VÕS § 632 lõikes 3 ja LastSendi 7-päevases ooteajas. Mujal loeb sündmuse hetk või kirje hetk: SSA surmakirje peatab kohe, ka siis, kui inimene elab; platvormi menüü loeb vaikimise pikkust, mitte teadmist.
- Nimetatud teataja tähtajaga on olemas Texase vanglal (30 päeva / 48 tundi / taastamine 2 tööpäevaga, fail 145) ja Tell Us Once'il (28 päeva, fail 148), aga mõlemad katavad ainult oma nimekirja masinaid. VÕS nimetab teataja ilma tähtajata; ASRS nimetab kaitsja ilma teataja kohustuseta.

**Loogika-tuletus:** agendikoodi peatamisparagrahv, mis tahab kõiki kolme osa korraga, ei saa ühtegi olemasolevat kuju kopeerida, sest iga kuju on ühe osa peale ehitatud ja teised kaks on vaikeseaded. See on sama muster nagu faili 144 peatamise klassid: klassi ennustas maksja ja õiguse liik, mitte olukord. Siin ennustab kuju vea liiki ja paranduse kiirust, mitte peatamise õiglust.

## 3. Teataja puudumine ei ole kaheksas kuju

**Fakt:** `kaardid.json`-is on `teatamise_kanal` väli hinnatud 18 kaardil 244-st; väärtust „teataja puudub" kannab kaks kaarti (Texase teovõimetuse kell, pangakonto dormantsus). Ülejäänud 226 kaardil väli puudub, mis tähendab hindamata, mitte teataja puudumist.

**Loogika-tuletus:** „teataja puudub" ei ole seitsme kuju kõrval kaheksas, vaid iga kuju vaikeseade: kui ametkond ei teata, perekond ei tea, vaikija ei jõua, menüüd ei valitud, siis kell kas jookseb edasi (Texase teovõimetus, surnu agent) või kustutab vaikimise pealt (pangakonto dormantsus, platvormi lukk). Vaikeseade suund otsustab, kelle kahju vaikimine on. Agendikoodi jaoks on küsimus seega mitte ainult „kes teatab", vaid „mis juhtub, kui keegi ei teata" — ja vastus peab olema seaduses, mitte masina vaikeseades.

## 4. Uus väli: paranduse levik

**Loogika-tuletus:** süntees 37 (fail 147) nimetas paranduse jälje viienda küsimusena, aga kaardil seda välja ei olnud. Selles käigus sai `kaardid.json` uue välja `paranduse_levik` sõnavaraga: „levib seaduse kohustusega" (GDPR artikkel 19), „levib kaitse pealt" (ASRS), „üks masin korraga" (esindaja, menüü), „parandus aeglasem kui viga" (SSA vale surm ja dokumenteerimatus), „tagajärg ei ole veel juhtunud" (surnud mehe lüliti ooteaeg), „levikut ei ole" (Tell Us Once ja Death Notification Service: teade levib, parandus mitte) ja „süntees". Väli on täidetud ainult teataja-väljaga kaartidel, kus failid 145–149 leviku kohta midagi ütlevad; ülejäänud kaardid on hindamata ja portaal näitab välja märge ja filtrina nagu teataja välja.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v115: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, uus väli `paranduse_levik` 18 teataja-kaardil, 245 kaarti, värav 208/245 (ilma algallikata on sünteesikaardid). Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-1009.json` ja `portaal-prototuup_old_2026-12-18-1009.html` alles. Teataja väli on hinnatud 18/245 kaardil; hindamata kaartide osakaal on atlase enda vaikeseade ja seda ei tohi lugeda teataja puudumiseks.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** teataja seitse kuju ühes tabelis: iga kuju vea liik on erinev, aga paranduse levik on igal kujul teate levikust nõrgem, välja arvatud GDPR artikli 19 kohustus ja ASRS-i kaitse. Miks oluline: viga on masina kiirusel, parandus inimese kiirusel, kui seadus või kaitse seda eraldi ei muuda.
2. **Loogika-tuletus:** VÕS-i kolm osa (suund, teadasaamise hetk, nimetatud teataja) mõõdupuuna: ükski seitse kuju ei täida kõiki kolme korraga. Miks oluline: agendikood ei saa olemasolevat kuju kopeerida, iga kuju on ühe osa peale ehitatud.
3. **Loogika-tuletus:** teataja puudumine ei ole kaheksas kuju, vaid iga kuju vaikeseade; vaikeseade suund otsustab, kelle kahju vaikimine on. Miks oluline: seadus peab ütlema, mis juhtub, kui keegi ei teata, mitte jätma seda masina vaikeseadeks.
4. **Fakt:** punktid 1–2 ei liikunud: agendikoodi stenogramm ja tähtaeg leidmata, TI-Hüppe tulemused avaldamata, oodatud 2026 lõpus. Miks oluline: mõlemad on endiselt sündmuse, mitte kalendri taga.

## Järgmine järjekord (uuendatud 2026-12-18 10:09 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — TI-Hüppe enda leht: tulemused oodatud 2026. aasta lõpus, umbes 9 000 õpilast.
3. **Kontrollkäik 40** — Facebooki Meta abi leht otse brauseris, Death Notification Service ja GOV.UK Tell Us Once algallikad.
4. **Far-out 39** — paranduse levik uutes kohtades: kus veel parandus levib kohustusega või kaitse pealt ja kus viga on kiirem kui parandus.

## Allikad (kontrollitud 2026-12-18 browser.search abil; süntees failide 145–149 pealt)

- Agendikood 1092 SE saadeti II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused oodatud 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- VÕS § 632, § 633, § 634 algtekst, Riigi Teataja: https://www.riigiteataja.ee/akt/106122010003
- GDPR artikkel 19, paranduse levikukohustus: https://www.legislation.gov.uk:443/eur/2016/679/article/16/2026-02-05
- NASA ASRS ülevaade, alates 1976, üle 2 miljoni teate: https://www.nasa.gov/human-systems-integration-division/aviation-safety-reporting-system-overview
- Tell Us Once, üks teade riigiasutustele, 28 päeva: https://www.oxfordshire.gov.uk/registration-services/deaths/who-notify

*Uuendatud: 2026-12-18 10:09 EET käik, Muse. Fail lisandus, `kaardid.json` v115 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
