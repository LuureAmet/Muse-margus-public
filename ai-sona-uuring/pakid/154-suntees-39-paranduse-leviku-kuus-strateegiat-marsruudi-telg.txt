# Süntees 39: paranduse leviku kuus strateegiat, marsruudi telg ja seitse teataja kuju

**Lühidalt (short first):** Faili 153 järjekorra 3. punkt, 2026-12-18 13:05 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026 andis Riigikogu eelinfod, tähtaega mitte); I lugemine lõppes 16.12.2026 ja eelnõu saadeti II lugemisele. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, umbes 9 000 õpilast ja umbes 100 kooli, tulemused oodatud 2026. aasta lõpus TI-Hüppe enda lehe järgi. **Süntees 39** paneb failide 148–153 paranduse leviku kuude strateegiasse ja lisab marsruudi telje: sama parandus võib levida laialt ilma nõudeõiguseta või kitsalt nõudeõigusega (FCRA, fail 153), jõuda ainult uute saajateni (PyPI yank, fail 152) või oodata registris, mida keegi lugema ei pea (tagasivõetud artikkel, sertifikaadi tühistamine). Atlase 22 hinnatud mitte-sünteesikaardist 14 kannab vaikestrateegiat „üks masin korraga" või „levikut ei ole" — paranduse levik on eraldi otsus, mitte teate leviku kõrvalsaadus.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Vastuolu korral kehtivad failid 151–153 selle sünteesi ees, sest süntees ei paranda algallikat.

## 1. Kuus strateegiat ühes tabelis

**Loogika-tuletus:** fail 152 nimetas neli strateegiat (levita kohustusega, kaitse teatajat, jäta inimese jalgadele, tee viga lühiealiseks). Failid 150 ja 153 lisavad kaks, mis nelja sisse ära ei mahu: poolik levik meelega ja register ilma lugemiskohustuseta. Kokku kuus:

| Strateegia | Näide atlases | Kes kannab paranduse | Kus murdub |
|---|---|---|---|
| 1. Kohustus levitajal | GDPR artikkel 19; FCRA § 623 andja teavitab büroosid (failid 148, 152–153) | Vea levitaja ise, nime ja kellaga | Kohustuse laius ja hambad sõltuvad marsruudist: büroo kaudu kitsas ja nõudeõigusega, otse andjale lai ja ilma eraisiku nõudeõiguseta (15 U.S.C. § 1681s-2) |
| 2. Kaitse teatajale | NASA ASRS alates 1976, üle 2 miljoni teate (failid 148–149) | Teataja, keda kaitstakse karistuse ja teate kasutamise eest (14 CFR 91.25) | Kaitse teeb jälje võimalikuks, aga ei levita parandust ühelegi konkreetsele masinale; õppimine on aeglane |
| 3. Lühike kehtivus leviku asemel | Sertifikaadid: ülempiir 100 päeva 2027, 47 päeva 2029 (fail 152) | Kell: viga aegub ise | Töötab ainult seal, kus kehtivust saab lühendada ja uuendamine nõuab uut kontrolli; püsiva kirje (krediidiaruanne, artikkel) puhul ei tööta |
| 4. Poolik levik meelega | PyPI yank, PEP 592: uus lahendus ei vali, täpne kinnitus installib ikkagi (fail 152) | Uus saaja automaatselt, vana saaja mitte kunagi ise | Korratavus võidab õigsuse: turvaveaga versioon elab lukufailides edasi hoiatuse saatel |
| 5. Register ilma lugemiskohustuseta | Tagasivõetud artikkel: 5,4% tsiteerimiskontekstidest tunnistab tagasivõtmist, biomeditsiini avatud alamhulk (fail 153); sertifikaadi soft-fail (fail 152) | Keegi: parandus ootab registris, vastuvõtja vaikeseade on usaldada | Masinloetavus ei ole levik. Hind kontrollida on peaaegu null ja ikkagi ei kontrollita |
| 6. Inimese jalad (vaikestrateegia) | Death Notification Service ja Tell Us Once: teade levib, parandus iga organisatsiooni juurde ise (fail 151); SSA vale surm, parandus isiklikult kohale minnes (failid 145–146) | Kahjukannataja või perekond, üks masin korraga | Viga on masina kiirusel, parandus inimese kiirusel; 45% SSA parandustest põhjuse kirjeta (fail 146) |

**Fakt:** atlase enda arvud kinnitavad vaikestrateegia kaalu. `kaardid.json`-is on `paranduse_levik` hinnatud 24 kaardil 250-st, neist 2 on sünteesikaardid. Ülejäänud 22-st kannab 11 väärtust „üks masin korraga" ja 3 väärtust „levikut ei ole" — kokku 14 ehk peaaegu kaks kolmandikku on strateegia 6. Kohustusega levik on kahel kaardil (GDPR artikkel 19, FCRA), kaitse pealt ühel (ASRS). Ülejäänud 226 kaarti on hindamata, mitte levikuta — sama aususe reegel nagu teataja välja puhul failis 150.

## 2. Marsruudi telg: kelle uksest parandus sisse läheb

**Loogika-tuletus:** strateegia ütleb, kes paranduse kannab. Marsruut ütleb, millist teed pidi ja kelle juurde see jõuab. Failid 151–153 andsid neli marsruudi liiki, mis strateegiast sõltumatult tulemust muudavad:

- **Kelle uks:** FCRA sama parandus, kaks ust, vastupidine tugevus — büroo uks annab kitsa leviku ja nõudeõiguse, andja uks laia leviku ilma eraisiku nõudeõiguseta (fail 153). Ukse valik on seega õiguse valik, mitte mugavuse valik.
- **Uued või vanad saajad:** yank jõuab ainult uute lahendusteni, kinnitatud versioon jääb vea peale (fail 152). FCRA ja GDPR nõuavad vastupidist: parandus peab jõudma ka vanade saajateni. Iga peatamis- või parandusreegel peab ütlema, kumb pool see on.
- **Tõukamine või tõmbamine:** sertifikaadi tühistamine tõmbamise peal (klient küsib OCSP/CRL-i ja soft-failib) murdub, tõukamise peal (Firefox CRLite kohalik filter, uuendus umbes iga 12 tunni järel) töötab osaliselt (fail 152). Tagasivõtmise register on puhas tõmbamine ilma kohustuseta — strateegia 5 ongi tõmbamine, mille keegi ei tõmba.
- **Üks nimekiri või kaks:** Tell Us Once katab riigimasinad, Death Notification Service osalevad eraorganisatsioonid, kumbki ei kata teist ja parandus ei sõida kummagi nimekirjaga kaasa (failid 149, 151). Nimekirja piir on leviku piir, ka siis, kui teenuse nimi lubab „ühe korraga kõigile".

**Loogika-tuletus:** marsruut on seega neljas küsimus teataja, strateegia ja kella kõrvale. Agendikoodi peatamisparagrahv, mis nimetab ainult peatamise aluse, jätab kõik neli marsruudi valikut masina vaikeseadeks: kelle uks, uued või vanad agendid, tõukamine või tõmbamine, milline nimekiri. Atlase näited näitavad, et vaikeseade on igal juhul strateegia 6 ja tõmbamine.

## 3. Seitse kuju ja kuus strateegiat on kaks telge, mitte üks loetelu

**Loogika-tuletus:** faili 150 seitse teataja kuju vastavad küsimusele „kes teatab ja kuidas viga tekib". Kuus strateegiat vastavad küsimusele „kes kannab paranduse ja kuidas see levib". Need on sõltumatud teljed: sama kuju võib kanda eri strateegiat ja sama strateegia eri kuju. Ametkonna andmevahetus kannab atlases korraga strateegiat 1 (GDPR, FCRA), strateegiat 5 (tagasivõtmine, sertifikaat), strateegiat 6 (SSA, Eesti surmaregister) ja „parandus aeglasem kui viga" neljal kaardil. Platvormi menüü kannab strateegiat 4 (yank) ja strateegiat 6 (Microsofti lukk, Facebook). Üks teade mitmele masinale on mõlemal kaardil strateegia 6 — teate levik ei ennusta paranduse levikut üldse.

**Loogika-tuletus:** sellest järeldub atlase järgmine mõõtmine ja agendikoodi järgmine lause korraga. Mõõtmine: `paranduse_levik` väli ei erista strateegiaid 3, 4 ja 5 — sertifikaat ja tagasivõtmine kannavad mõlemad väärtust „parandus aeglasem kui viga", yank väärtust „levikut ei ole", kuigi mehhanism on kolmel juhul erinev. Sõnavara vajab kolme uut väärtust („kehtivus lüheneb", „poolik levik meelega", „register ilma lugemiskohustuseta") või uut välja; see on kontrollkäigu, mitte sünteesi töö, sest väärtused tuleb kaartidele algallika pealt panna. Lause agendikoodile: peatamine on täislause ainult siis, kui nimetatud on teataja, levitaja, marsruut ja vanade saajate saatus — neli nime, muidu kolm neist on vaikeseaded ja vaikeseade on inimese jalad.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v119: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, kokku 251 kaarti, värav 213/251. Uusi välju ei lisatud: strateegiate sõnavara võlg on nimetatud faili 3. osas ja läheb järjekorda, mitte sünteesi sisse vaikides parandama. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-1305.json` ja `portaal-prototuup_old_2026-12-18-1305.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** paranduse levikul on kuus strateegiat ja vaikestrateegia „inimese jalad" katab 14 kaarti 22 hinnatud mitte-sünteesikaardist; kohustusega levik on ainult kahel kaardil. Miks oluline: paranduse levik on eraldi otsus igal masinal, mitte teate leviku kõrvalsaadus.
2. **Loogika-tuletus:** marsruut on neljas telg teataja, strateegia ja kella kõrvale — kelle uks, uued või vanad saajad, tõukamine või tõmbamine, milline nimekiri. Miks oluline: FCRA näitab, et ukse valik muudab nii leviku laiust kui ka nõudeõigust korraga (fail 153).
3. **Loogika-tuletus:** seitse teataja kuju ja kuus strateegiat on sõltumatud teljed; üks teade mitmele masinale ei ennusta paranduse levikut üldse. Miks oluline: atlase `paranduse_levik` sõnavara ei erista veel strateegiaid 3–5, võlg on nimetatud järjekorda.
4. **Fakt:** punktid 1–2 ei liikunud: agendikoodi stenogramm ja tähtaeg leidmata, TI-Hüppe tulemused avaldamata, oodatud 2026 lõpus. Miks oluline: mõlemad on endiselt sündmuse, mitte kalendri taga.

## Järgmine järjekord (uuendatud 2026-12-18 13:05 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — TI-Hüppe enda leht: tulemused oodatud 2026. aasta lõpus, umbes 9 000 õpilast.
3. **Kontrollkäik 42** — Facebooki Meta abi leht brauseris otse, Death Notification Service'i 90 päeva teenuse enda lehelt, 2026. aasta tagasivõtmise loenduse algallikas; lisaks `paranduse_levik` sõnavara kolm uut väärtust kaartidele algallika pealt (fail 154, 3. osa).
4. **Far-out 40** — marsruudi telg uutes kohtades: kus ukse valik muudab õigust ja kus tõukamine asendas tõmbamise.

## Allikad (kontrollitud 2026-12-18 browser.search abil; süntees failide 145–153 pealt)

- Agendikood 1092 SE, Riigikogu eelinfo 14.–20. detsembrini: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-14-20-detsembrini-2/
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused oodatud 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- FCRA § 623 algtekst, 15 U.S.C. § 1681s-2: https://www.govinfo.gov/content/pkg/USCODE-2017-title15/html/USCODE-2017-title15-chap41-subchapIII-sec1681s-2.htm
- Hsiao ja Schneider, tagasivõetud artiklite tsiteerimine, algtekst: https://pmc.ncbi.nlm.nih.gov/articles/PMC9520488
- PyPI yank, ametlik dokumentatsioon: https://docs.pypi.org/project-management/yanking/
- GDPR artikkel 19, paranduse levikukohustus: https://www.legislation.gov.uk:443/eur/2016/679/article/16/2026-02-05
- NASA ASRS ülevaade, alates 1976, üle 2 miljoni teate: https://www.nasa.gov/human-systems-integration-division/aviation-safety-reporting-system-overview

*Uuendatud: 2026-12-18 13:05 EET käik, Muse. Fail lisandus, `kaardid.json` v119 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
