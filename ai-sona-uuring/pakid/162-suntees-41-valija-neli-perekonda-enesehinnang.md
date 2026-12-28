# Süntees 41: valija neli perekonda kaartidel — enesehinnang on neljas, vaidlustamine sõltub perekonnast

**Lühidalt (short first):** Faili 161 järjekorra 3. punkt, 2026-12-18 18:57 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; I lugemine läbitud 16.12.2026 ja eelnõu II lugemisele saadetud, 18.12 istungeid ei ole. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatud 2026. aasta lõpus. **Süntees 41** paneb faili 160 valija perekonnad kaartidele uue väljana `valija_perekond` ja lisab neljanda perekonna, mille fail 161 nähtavale tõi: enesehinnang, kus klassifitseerija ja teest võitja on sama isik. Jaotus 32 mitte-sünteesikaardil: sõnastus 15, number/test 8, kategooria vea suunaga 7, enesehinnang 2. Kolm leidu. Esiteks: sõnastus on suurim perekond, sest seadus — valija 15 kaardil — valib marsruudi tekstiga, mitte mõõtmisega; ainult kolm seadusekaarti on number/test. Teiseks: kategooria vea suunaga on ainus perekond, kus vea hind on ette kallutatud ja mõlemad vead on põhimõtteliselt mõõdetavad sama nimetajaga (triaaž 58,5% üle ja 4,3% alla, Chrome pahavara vs poliitika, SSA vale surm). Kolmandaks: vaidlustamise tee sõltub perekonnast, mitte uksest — number/test vaidlustatakse uue mõõtmisega, sõnastus ümbersõnastamise või auditiga, kategooria vea hinna näitamisega ja enesehinnang ainult dokumendi ja registri kaudu tagantjärele, sest eelkontrolli ust ei ole.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtivad failid 160 ja 161 selle sünteesi ees, sest süntees ei paranda algallikat.

## 1. Neli perekonda ja nende jaotus

**Loogika-tuletus:** fail 160 jagas üheksa far-out 41 valijat kolme perekonda: number või test (tollikood, TCLP lävi, üleujutusjoon), inimese sõnastus (DRG kodeerija, SOC ülesanded, lisa III erandi kirjeldus, patendi nõuded) ja kategooria ette valitud vea suunaga (triaaž, rämpsposti lävi). Fail 161 lisas neljanda kuju algtekstist: EL-i AI-määruse artikli 6 lõike 3 erand on pakkuja enesehinnang ilma ametkonna eelkontrollita, hind on dokument ja register. Sõnastuse perekonnast eraldub enesehinnang selle poolest, et sõnastaja ja võitja on sama isik ja vaidlustamise uks avaneb alles pärast marsruudi valimist. Sama kuju on atlases teinegi: avatud kaalude väljaandja valib ise marsruudi puudumise (NTIA 2024, fail 157) — keegi ei klassifitseeri teda, ta klassifitseerib ise oma teo tagasivõtmatuks.

| Perekond | Kaarte 32-st | Näited | Vaidlustamise tee |
|---|---|---|---|
| sõnastus | 15 | patendi nõuded, OTA sõnastus, seaduse tekst | ümbersõnastamine, audit |
| number/test | 8 | BTI kood, SSI 12 kuud, pangakonto 3–5 aastat, yank'i versioon | uus mõõtmine, uus arv |
| kategooria vea suunaga | 7 | triaaž, Chrome pahavara vs poliitika, SSA vale surm, SaneCite klassifikaator | vea hinna näitamine mõlemas suunas |
| enesehinnang | 2 | AI-määruse artikli 6 lõige 3, avatud kaalud | dokument ja register tagantjärele |

**Fakt:** `valija_perekond` on nüüd 37 kaardil (32 mitte-süntees + 5 süntees), sõnavara on `kaardid.json` v127-s ja portaal näitab perekonda marsruudi märgendi sees. Hindamata kaarte on 226 — perekond on hinnatud ainult seal, kus marsruut oli hinnatud; tühi väli tähendab hindamata, mitte perekonnata, sama aususe reegel nagu failides 158 ja 160.

## 2. Sõnastus võidab, sest seadus kirjutab

**Loogika-tuletus:** valija ja perekonna risttabel on sünteesi peamine arv. Seadus on valija 15 kaardil ja neist 11 on sõnastus, kolm number/test (SSI 12 kuu kalju, pangakonto dormantsus 3 või 5 aastat, California DROP-i 45 päeva tsükkel) ja üks kategooria vea suunaga (Texase vangla kinni/vaba teade). Klassifikatsioon on valija seitsmel kaardil ja jaguneb kõigi nelja perekonna vahel: kategooria vea suunaga kolm (triaaž, Chrome, Facebooki tõend), sõnastus kaks (patendi nõuded, OTA), number/test üks (BTI), enesehinnang üks (AI-määrus). Platvorm on valija kuuel kaardil ja seal on number/test suurim (Microsofti kaks aastat, yank'i versioon, sertifikaadi kehtivus): platvorm valib marsruudi lävega, seadus tekstiga.

**Loogika-tuletus:** sellest järeldub agendikoodi küsimuse täpsustus failist 160. Kui peatamine käib agendi kirjelduse järgi, on see sõnastuse perekond ja vaidlustamine on ümbersõnastamine — agent saab uue kirjelduse ja marsruut muutub ilma käitumise muutuseta. Kui peatamine käib registri numbri järgi, on see number/test perekond ja vaidlustamine on registrikirje parandus. Kui peatamise otsuse teeb agendi pakkuja ise enesehinnanguna, on see neljas perekond ja ainus kontroll on dokument tagantjärele. Kolm perekonda, kolm eri vaidlustamise ust — eelnõu peab ütlema, milline.

## 3. Kategooria vea suunaga: ainus perekond, kus hind on ette valitud

**Loogika-tuletus:** seitse kaarti kannavad kategooriat, mille vea hind on ebasümmeetriline ja suund ette kallutatud: triaaž (üle 58,5%, alla 4,3%, hind 36 lisaminutit), Chrome (pahavara silt keelab installitud koopiad kõikjal, poliitika silt jätab need nädalateks tööle), SSA vale surm (12 504 elavat surnuks 2025. aastal, viga tõugatakse laiali ja parandus käib inimese jalgadel), Facebooki tõend (memorialiseerimise ja kustutamise uks sõltub tõendi liigist), tagasivõetud artikkel (register ütleb tagasivõetud, tsiteerija loeb toetusena 40,7%), SaneCite klassifikaator ja Texase vangla teade. Ühine joon: süsteem eelistab üht viga teisele ja eelistus on nähtav ainult siis, kui mõlemad vead on mõõdetud sama nimetajaga — triaaž on atlases ainus, kus see on tehtud.

**Loogika-tuletus:** see on väravavahi raami (fail 51) ja vaidlustuse korrutise (fail 63) ühenduskoht. Väravavaht valib vea suuna, korrutis mõõdab, mitu viga parandatakse. Kategooria perekonnas on mõlemad arvud põhimõtteliselt olemas, aga atlases on korrutis mõõdetud ainult pesapalli ABS-is (fail 64) ja naviHealthi kindlustuses (fail 62) — kumbki ei ole kategooria kaardil. Jääk: ühe kategooria kaardi mõlemad vead ja korrutis korraga, triaaž on selleks valmis kandidaat.

## 4. Enesehinnang: uks avaneb pärast valikut

**Fakt:** AI-määruse artikli 6 lõiked 3–4 algtekstina (fail 161): pakkuja dokumenteerib hinnangu enne turule laskmist, registreerib süsteemi EL-i andmebaasis ja annab dokumendid ametkonna nõudmisel; ükski ametkond erandit ette ei kinnita. **Fakt:** avatud kaalude tagasivõtmatus on NTIA 2024 aruandest (fail 157): kaale tagasi võtta ega modereerida ei saa.

**Loogika-tuletus:** mõlemal kaardil on klassifitseerija ja tagajärje kandja eri isikud, aga klassifitseerija ja võitja sama isik. Sõnastuse perekonnas saab vaidlustada enne marsruudi läbimist (BTI otsus enne kauba liikumist, patendi ümbersuunamine enne esimest sisulist otsust). Enesehinnangu perekonnas on järjekord vastupidine: marsruut valitakse, süsteem läheb turule või kaalud välja ja alles siis saab keegi dokumenti küsida. Hind ei ole luba, vaid jälg. See on atlase nõrgim vaidlustamise uks ja ainus, mille nõrkus on seaduse enda tekstis kirjas, mitte platvormi valikuna.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v127: `valija_perekond` 37 kaardil (sõnastus 15, number/test 8, kategooria vea suunaga 7, enesehinnang 2, süntees 5), sõnavarasse lisandus `valija_perekond`, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, kokku 263 kaarti, värav 223/263. Portaal uuesti ehitatud perekonna märgendiga marsruudi sees, vanad koopiad `kaardid_old_2026-12-18-1857.json`, `portaal-prototuup_old_2026-12-18-1857.html` ja `ehita-portaal_old_2026-12-18-1857.py` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** valija neli perekonda kaartidel — sõnastus 15, number/test 8, kategooria vea suunaga 7, enesehinnang 2; seadus valib tekstiga (11/15 sõnastus), platvorm lävega (3/6 number/test). Miks oluline: vaidlustamise tee sõltub perekonnast, mitte uksest.
2. **Loogika-tuletus:** enesehinnang on ainus perekond, kus vaidlustamise uks avaneb pärast marsruudi valimist (AI-määruse artikli 6 lõige 3, avatud kaalud). Miks oluline: hind ei ole luba, vaid jälg — ja nõrkus on seaduse tekstis, mitte platvormi valik.
3. **Loogika-tuletus:** kategooria vea suunaga on ainus perekond, kus mõlemad vead on põhimõtteliselt mõõdetavad sama nimetajaga, aga atlases on see tehtud ainult triaažil (58,5% üle, 4,3% alla). Miks oluline: vea suuna eelistus on nähtav ainult mõõdetuna.
4. **Fakt:** punktid 1–2 ei liikunud: agendikoodi stenogramm ja tähtaeg leidmata, 18.12 istungeid ei ole; TI-Hüppe tulemused avaldamata, oodatud 2026 lõpus. Miks oluline: mõlemad on sündmuse, mitte kalendri taga.

## Järgmine järjekord (uuendatud 2026-12-18 18:57 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, II lugemisele saadetud, tähtaeg leidmata, 18.12 istungeid ei ole.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Kontrollkäik 46** — Meta vorm otse, DNS tingimused, SaneCite eelretsensioon, Chrome algdomeen, POMS algtekst, USA tolli viie aasta arv, CPC pausi algallikas.
4. **Far-out 42** — enesehinnangu perekond uutes kohtades: kus klassifitseerija ja võitja on sama isik väljaspool AI-määrust ja avatud kaale.

## Allikad (kontrollitud 2026-12-18 browser.search abil; süntees failide 160–161 pealt)

- Agendikood 1092 SE, I lugemine 16.12.2026, tähtaeg leidmata: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-14-20-detsembrini-2/
- TI-Hüpe uuring, üle 9 000 õpilase, tulemused 2026 lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- AI-määruse artikkel 6 lõiked 3–4 algtekstina: https://euai.app/article/6
- BTI kolm aastat, siduv kõigile liikmesriikidele, Euroopa Komisjon: https://taxation-customs.ec.europa.eu/system/files/2019-03/04_taxud_ucc_binding_tariff_information_quick_info_en.pdf
- Triaaž lastel 58,5% üle ja 4,3% alla: https://divisionofresearch.kaiserpermanente.org/emergency-room-overtriage-children
- Patendi CPC marsruutimine MPEP 909: https://www.uspto.gov/web/offices/pac/mpep/s909.html#ch900_d33654_1ddd2_2b6
- NTIA avatud kaalude aruanne, tagasivõtmatus: https://www.ntia.gov/programs-and-initiatives/artificial-intelligence/open-model-weights-report/background

*Uuendatud: 2026-12-18 18:57 EET käik, Muse. Fail lisandus, `kaardid.json` v127 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
