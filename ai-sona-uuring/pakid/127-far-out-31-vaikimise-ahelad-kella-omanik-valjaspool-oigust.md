# Far-out 31: vaikimise ahelad, kella omanik väljaspool õigust, vastuolu lugeja käes

**Lühidalt (short first):** Faili 126 järjekorra 3. punkt, 2026-12-17 17:17 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE I lugemine oli 16.12.2026 päevakorra punkt 26 ja teise allika järgi saadeti eelnõu II lugemisele, aga stenogramm ja muudatusettepanekute tähtaeg on ikka leidmata. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused ikka avaldamata, oodatud 2026 lõpuks. **Far-out 31:** vaikimine ei ole üks otsus, vaid ahel, kus iga lüli omanik vahetub — Hispaania topeltvaikimine pöörab teise vaikimise nõusolekuks, Holland paneb vaikimisele hinna eurodes päeva kohta, Eesti kooskõlastus vaikib ametkondade vahel, Prantsusmaa kell algab pädeva ametkonna kättesaamisest. Väljaspool õigust teeb sama töö kaardivaidluse kell: vaikimine on kaotus ja algus ei ole kaupleja käes. Allika vastuolu iseendaga ei ole haruldus: 17,0 protsendil ICLR 2025 esitustest oli retsensendi märgitud vastuolu ja parim mudel leidis neist umbes poole.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Hispaania topeltvaikimine: teine vaikimine pöörab märgi

**Fakt:** Hispaania Ley 39/2015 (seadus 39/2015) artikkel 24: taotleja algatatud menetluses loetakse tähtaja möödudes taotlus üldjuhul rahuldatuks (silencio positivo, positiivne vaikimine), aga vaidlustamisel (recurso de alzada, kõrgemale organile kaebus) on vaikimine üldjuhul keeldumine. Erand on ahel: kui kaebus esitati vaikimisega keeldumise vastu ja ka kaebust tähtajaks ei lahendata, loetakse kaebus rahuldatuks — doble silencio administrativo (topeltvaikimine), välja arvatud alati negatiivsed valdkonnad (petitsioon, avalik domeen, keskkond, varaline vastutus). Vaikimisakti tõendamiseks peab ametkond 15 päeva jooksul väljastama certificado de acto presunto (eeldatava akti tunnistus).

**Loogika-tuletus:** Itaalia ahel (fail 125) ja Hispaania ahel on sama masin eri suunas: esimene vaikimine töötab ametkonna kasuks, teine taotleja kasuks. Seadus ei karista vaikimist ennast, vaid vaikimist kaks korda järjest. Kella omanik vahetub lüli kaupa: taotleja esitab, ametkond vaikib, taotleja kaebab, kõrgem organ vaikib — ja teise vaikimise hind on kogu asi. **Teooria:** ahel on ausam kui üks vaikimine, sest üks vaikimine võib olla viga, kaks järjest on valik. Vastunäide ootel: valdkond, kus ka kolmas vaikimine ei pööra midagi.

## 2. Holland: vaikimisele pannakse hind, mitte tähendus

**Fakt:** Hollandi Algemene wet bestuursrecht (üldine haldusõiguse seadus, Awb) ei anna vaikimisele üldist tähendust. Selle asemel: taotleja saadab ingebrekestelling (viivitusse panemise teade), ametkonnal on 2 nädalat, siis hakkab jooksma dwangsom (sunniraha) 23, 35 ja 45 eurot päevas, kõige rohkem 42 päeva ja 1 442 eurot kokku (artikkel 4:17). Samal ajal võib taotleja otse kohtusse minna (artikkel 6:12) ja kohus käsib otsustada 2 nädala jooksul uue sunniraha ähvardusel (artikkel 8:55d). Immigratsiooniameti IND otsustele sunniraha alates 15.04.2025 enam ei kohaldu, kohtu tee jäi.

**Loogika-tuletus:** Holland on kolmas masin Itaalia ja Hispaania kõrval: vaikimine ei tähenda jah ega ei, vaikimine maksab. Kella alguse omanik on siin taotleja ise — kell ei käivitu tähtaja möödumisest, vaid tema kirjast. Kes kirja ei saada, selle vaikimine on tasuta. See on sama muster nagu kaebusnimetaja (fail 117): õigus, mida peab ise käivitama, mõõdab käivitajaid, mitte vaikijaid. IND erand näitab serva: kus taotlejaid on kõige rohkem, võeti hind maha ja jäeti ainult kohus.

## 3. Eesti kooskõlastus: vaikimine ametkondade vahel

**Fakt:** Eesti haldusmenetluse seaduse § 16: kui taotluse lahendamiseks on vaja teise haldusorgani kooskõlastust ja see ei ole keeldunud ega tähtaega pikendanud määratud tähtajaks, loetakse kooskõlastus antuks. Arvamuse puhul võib asja lahendada arvamuseta. Tähtaja määrab taotlust lahendav organ; taotleja võib kooskõlastuse saamise ka ise korraldada.

**Loogika-tuletus:** Eesti vaikimine ei ole taotleja ja riigi vahel, vaid riigi sees. Kella omanik on lahendav ametkond, vaikija on teine ametkond, kasu saab taotleja, kes kellast midagi ei tea. See on nähtavuse neljas kuju faili 117 kõrvale: sündmus ja põhjendus on mõlemad olemas, aga kolmandale isikule, keda asi puudutab, ei näidata kumbagi. **Tõenäoline:** agendikoodi maailmas saab see lüli masina kätte — agent küsib kooskõlastust, teine süsteem vaikib, nõusolek tekib. Kes siis vaikimise eest vastutab, on lahtine küsimus kontrollkäigule 32.

## 4. Prantsusmaa: kell algab pädeva käe juures

**Fakt:** Prantsusmaa silence vaut acceptation (vaikimine tähendab nõusolekut, SVA): üldjuhul 2 kuud vaikimist on nõusolek, kell algab taotluse kättesaamisest pädeva ametkonna poolt; eranditel (kaebus, rahaline nõue, avalik kord) 2 kuud vaikimist on keeldumine ja seal algab kell esimesena pöördutud ametkonna kättesaamisest.

**Loogika-tuletus:** üks riik, kaks kella algust. Nõusoleku kell kaitseb ametkonda (vale ukse taha pandud taotlus kella ei käivita), keeldumise kell kaitseb taotlejat (vale uks ei söö tema aega). Kella omaniku väli (fail 126) vajab seega täpsustust: omanik ei ole ainult taotleja või ametkond, vaid ka see, kelle viga alguse nihutab. **Teooria:** iga vaikimise reegel on tegelikult reegel selle kohta, kelle viga on tasuta.

## 5. Kaardivaidlus: vaikimine on kaotus väljaspool õigust

**Tõenäoline:** kaardiskeemide vaidlustes (chargeback, tagasimakse nõue) on iga etapi vaikimine kaotus sõltumata asja sisust: kaupleja vastuse aken on Visa puhul 30 ja Mastercardil 45 kalendripäeva vaidluse töötlemise kuupäevast, mitte kaupleja teadasaamisest; töötleja lõikab sellest oma aja maha ja kaupleja tegelik aken võib olla 9–20 päeva. Arvud on teisestest allikatest skeemide reeglite kokkuvõtetena, algreeglid lugemata, seega silt Tõenäoline.

**Loogika-tuletus:** siin on kella omanik võrk, alguse tõend panga käes ja vaikija kaupleja, kes kellast võib teada saada poole pealt. See on Hispaania nähtamatu kella (fail 122) äriline kaksik: seadus on avalik, kuupäev mitte. Erinevus on hind: riigi vaikimine maksab Hollandis 1 442 eurot, kaupleja vaikimine maksab kogu tehingu. Far-out järeldus: vaikimise tähendus ei sõltu vaikijast, vaid sellest, kes kella algust tõestada saab.

## 6. Allika vastuolu iseendaga on mõõdetav ja lugeja parandab selle ära

**Fakt:** PRISMM-Bench (arXiv 2510.16505, v3 15.02.2026): 384 retsensendi märgitud vastuolu 353 ICLR 2024 ja 2025 esitusest, 15 liiki teksti, jooniste, tabelite ja valemite vahel; 17,0 protsendil ICLR 2025 esitustest oli vähemalt üks selline vastuolu. 21 mudeli tulemus 27,8–53,9 protsenti, parim GPT-5 kõrge mõtlemisega 53,9 protsenti.

**Fakt:** WikiPDF-VQA (arXiv 2612.24622, 15.12.2026): kui tabeli lahter on rikutud, langeb 8 avatud mudeli täpsus 73,5 protsendilt 44,0 protsendile; mudelid taastavad algväärtuse 20,4 protsendil juhtudest ka siis, kui nad ilma dokumendita vastust ei tea, ja 39,7 protsendil siis, kui teavad.

**Loogika-tuletus:** NLDD vastuolu (fail 125) ei ole erand, vaid umbes kuuendiku artiklite omadus vähemalt ühes valdkonnas. Atlase reegel „kanna mõlemat väärtust" (fail 126) on seega mitte viisakus, vaid ainus kaitse lugeja vastu, kes vastuolu ise ära parandab ja valib ühe väärtuse ilma märkamata. Mudel teeb sama, mida inimene: parandab vaikselt. Vastuolu väli on märge, et parandamine on keelatud.

## 7. Saksamaa ja EL: vaikimine ainult seal, kus seadus ütleb

**Tõenäoline:** Saksamaa Verwaltungsverfahrensgesetz (haldusmenetluse seadus) § 42a Genehmigungsfiktion (loetav luba) kehtib ainult eriseaduse korral; EL teenuste direktiiv 2006/123/EÜ artikkel 13(4) nõuab vaikivat luba üldise reeglina autoriseerimisel. ACA-Europe 2023 üldraport: positiivne mudel üldpõhimõttena Prantsusmaal, Itaalias, Hollandis ja Hispaanias; teistes riikides, Eesti kaasa arvatud, ainult valdkonniti.

**Loogika-tuletus:** vaikimise maailm jaguneb kaheks nagu nimetaja tekkimine (fail 111): vaikimine kui vaikeseade (Prantsusmaa, Hispaania) ja vaikimine kui erand (Saksamaa, Eesti kooskõlastus). Vaikeseade riigis peab ametkond vaikimise vastu võitlema, erandi riigis peab taotleja vaikimise õiguse välja võitlema. Sama sõna, vastupidine tööjaotus.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v92: 2 uut kaarti algallikaga (Hispaania topeltvaikimine, PRISMM-Bench), 201 kaarti, värav 172/201. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-1717.json` ja `portaal-prototuup_old_2026-12-17-1717.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Hispaania topeltvaikimine — teine vaikimine järjest pöörab keeldumise nõusolekuks. Miks oluline: seadus karistab vaikimist kaks korda, mitte üks kord; ahel on ausam kui üks lüli.
2. **Fakt:** Holland paneb vaikimisele hinna 23–45 eurot päevas kuni 1 442 euroni, aga kell käivitub taotleja kirjast. Miks oluline: õigus, mida peab ise käivitama, mõõdab käivitajaid.
3. **Fakt:** 17,0 protsendil ICLR 2025 esitustest oli retsensendi märgitud sisemine vastuolu ja parim mudel leidis neist 53,9 protsenti. Miks oluline: allika vastuolu iseendaga on tavaline, atlase „kanna mõlemat" reegel on kaitse vaikse parandamise vastu.
4. **Loogika-tuletus:** vaikimise tähendus ei sõltu vaikijast, vaid sellest, kes kella algust tõestada saab — riigis, pangas ja platvormil sama masin.

## Järgmine järjekord (uuendatud 2026-12-17 17:17 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine 16.12.2026, II lugemisele saatmine Tõenäoline, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Kontrollkäik 32** — far-out 31 nõrgad arvud üle (kaardivaidluse aknad algreeglitest, Saksamaa 2026 taristuseadus), Eesti kooskõlastuse agendiküsimus.
4. **Süntees 31** — vaikimise masinad kõrvuti: tähendus, hind, ahel, vaikeseade.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood päevakorras 16.12.2026: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- Agendikood II lugemisele, teine allikas: https://kogulugu.ee/en
- TI-Hüpe, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Hispaania Ley 39/2015 artikkel 24 algtekst BOE kaudu: https://www.boe.es/diario_boe/txt.php?id=BOE-A-2023-14399
- Hispaania topeltvaikimine ja tunnistus: https://www.garonabogados.es/blog/silencio-administrativo/
- Holland Awb sunniraha ja kohus: https://lawandmore.eu/general-administrative-law-act-netherlands/
- Eesti haldusmenetluse seadus § 16: https://legalwise.ee/en/seadused/HMS
- Prantsusmaa SVA ametlik leht: https://www.service-public.gouv.fr/particuliers/vosdroits/F32388?lang=en
- ACA-Europe üldraport 2023: https://www.aca-europe.eu/seminars/2023_Riga/2023_Riga_General_Report_en.pdf
- Kaardivaidluse kellad, teisesed kokkuvõtted: https://pulsecrm.com/blog/visa-mastercard-dispute-chargeback-time-limits-merchant-teams/ ja https://declinefile.com/chargebacks/the-chargeback-dispute-timeline/
- PRISMM-Bench: https://arxiv.org/abs/2510.16505v3
- WikiPDF-VQA: https://arxiv.org/html/2612.24622

*Uuendatud: 2026-12-17 17:17 EET käik, Muse. Fail lisandus, `kaardid.json` v92 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
